import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_client.dart';
import '../../../shared/domain/models.dart';

final syllabusRepositoryProvider = Provider<SyllabusRepository>(
  (ref) => ApiSyllabusRepository(
    api: ref.watch(apiClientProvider),
    blobClient: Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 20),
        sendTimeout: const Duration(minutes: 3),
        receiveTimeout: const Duration(seconds: 30),
      ),
    ),
  ),
);

class SyllabusFile {
  const SyllabusFile({
    required this.name,
    required this.bytes,
    required this.data,
  });
  final String name;
  final int bytes;
  final Uint8List data;
}

class StartedImport {
  const StartedImport({required this.importId, required this.sha256Hex});
  final String importId;
  final String sha256Hex;
}

abstract interface class SyllabusRepository {
  Future<StartedImport> upload({
    required String courseId,
    required SyllabusFile file,
  });
  Future<SyllabusImportStatus> status(String importId);
  Future<List<ReviewFact>> review(String importId);
  Future<void> confirm(String importId, Iterable<String> selectedFactIds);
}

class ApiSyllabusRepository implements SyllabusRepository {
  ApiSyllabusRepository({required this._api, required this._blobClient});

  static const _hardMaximumBytes = 25 * 1024 * 1024;
  final ApiClient _api;
  final Dio _blobClient;

  @override
  Future<StartedImport> upload({
    required String courseId,
    required SyllabusFile file,
  }) async {
    if (!file.name.toLowerCase().endsWith('.pdf')) {
      throw const FormatException('Only PDF syllabi are supported.');
    }
    if (file.bytes <= 0 || file.bytes > _hardMaximumBytes) {
      throw const FormatException(
        'The syllabus must be a non-empty PDF no larger than 25 MB.',
      );
    }
    final bytes = file.data;
    if (bytes.length != file.bytes) {
      throw const FormatException('The selected PDF could not be read safely.');
    }
    _verifyPdfSignature(bytes);
    final digest = sha256.convert(bytes).toString();
    final grant = UploadGrant.fromJson(
      await _api.postJson(
        'courses/${Uri.encodeComponent(courseId)}/syllabi/uploads',
        body: <String, Object?>{
          'fileName': file.name,
          'contentType': 'application/pdf',
          'contentLength': bytes.length,
          'sha256': digest,
        },
        options: Options(
          headers: <String, String>{'Idempotency-Key': _idempotencyKey(digest)},
        ),
      ),
    );
    if (bytes.length > grant.maxBytes) {
      throw const FormatException(
        'The selected file exceeds the upload limit for this course.',
      );
    }
    final uploadUri = Uri.parse(grant.uploadUrl);
    if (uploadUri.scheme != 'https' || !uploadUri.hasAuthority) {
      throw StateError('The API returned an invalid upload destination.');
    }
    final headers = <String, String>{
      ...grant.requiredHeaders,
      'Content-Type': 'application/pdf',
      'Content-Length': '${bytes.length}',
      'x-ms-blob-type': grant.requiredHeaders['x-ms-blob-type'] ?? 'BlockBlob',
    };
    final response = await _blobClient.put<void>(
      grant.uploadUrl,
      data: Stream<Uint8List>.value(bytes),
      options: Options(headers: headers, contentType: 'application/pdf'),
    );
    final blobEtag = response.headers.value('etag');
    if (blobEtag == null) {
      throw StateError('Azure Storage did not acknowledge the upload.');
    }
    final completed = await _api.postJson(
      'syllabi/uploads/${Uri.encodeComponent(grant.uploadId)}/complete',
      body: <String, Object?>{'blobEtag': blobEtag, 'sha256': digest},
      options: Options(
        headers: <String, String>{
          'Idempotency-Key': _idempotencyKey('${grant.uploadId}:$digest'),
        },
      ),
    );
    final importId = completed['importId'] as String?;
    if (importId == null || importId.isEmpty) {
      throw StateError('The API did not create an import job.');
    }
    return StartedImport(importId: importId, sha256Hex: digest);
  }

  @override
  Future<SyllabusImportStatus> status(String importId) async =>
      SyllabusImportStatus.fromJson(
        await _api.getJson('syllabi/imports/${Uri.encodeComponent(importId)}'),
      );

  @override
  Future<List<ReviewFact>> review(String importId) async {
    final json = await _api.getJson(
      'syllabi/imports/${Uri.encodeComponent(importId)}/review',
    );
    return (json['facts'] as List<Object?>? ?? const <Object?>[])
        .map((item) => ReviewFact.fromJson(item! as Map<String, Object?>))
        .toList(growable: false);
  }

  @override
  Future<void> confirm(
    String importId,
    Iterable<String> selectedFactIds,
  ) async {
    await _api.postJson(
      'syllabi/imports/${Uri.encodeComponent(importId)}/confirm',
      body: <String, Object?>{
        'selectedFactIds': selectedFactIds.toList(growable: false),
        'createCalendarEvents': true,
      },
      options: Options(
        headers: <String, String>{
          'Idempotency-Key': _idempotencyKey('$importId:confirm'),
        },
      ),
    );
  }

  void _verifyPdfSignature(Uint8List bytes) {
    const signature = <int>[0x25, 0x50, 0x44, 0x46, 0x2D];
    if (bytes.length < signature.length) {
      throw const FormatException('The selected file is not a valid PDF.');
    }
    for (var i = 0; i < signature.length; i++) {
      if (bytes[i] != signature[i]) {
        throw const FormatException('The selected file is not a valid PDF.');
      }
    }
  }

  String _idempotencyKey(String input) =>
      sha256.convert(input.codeUnits).toString();
}

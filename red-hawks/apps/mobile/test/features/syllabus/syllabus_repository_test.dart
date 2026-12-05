import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:red_hawks_mobile/features/syllabus/data/syllabus_repository.dart';

import '../../support/stub_api_client.dart';

void main() {
  late ApiSyllabusRepository repository;

  setUp(() {
    repository = ApiSyllabusRepository(api: StubApiClient(), blobClient: Dio());
  });

  test('rejects non-PDF files before any network request', () {
    expect(
      () => repository.upload(
        courseId: 'course-1',
        file: SyllabusFile(
          name: 'syllabus.docx',
          bytes: 10,
          data: Uint8List(10),
        ),
      ),
      throwsA(isA<FormatException>()),
    );
  });

  test('rejects files over the client safety limit', () {
    expect(
      () => repository.upload(
        courseId: 'course-1',
        file: SyllabusFile(
          name: 'syllabus.pdf',
          bytes: 25 * 1024 * 1024 + 1,
          data: Uint8List(25 * 1024 * 1024 + 1),
        ),
      ),
      throwsA(isA<FormatException>()),
    );
  });
}

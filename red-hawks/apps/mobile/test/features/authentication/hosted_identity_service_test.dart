import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:red_hawks_mobile/features/authentication/data/hosted_identity_service.dart';

class _RecordingAdapter implements HttpClientAdapter {
  _RecordingAdapter(this.body);

  final Map<String, Object?> body;
  final requests = <RequestOptions>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    return ResponseBody.fromString(
      jsonEncode(body),
      200,
      headers: <String, List<String>>{
        Headers.contentTypeHeader: <String>[Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  group('IdentityCapabilities.fromDiscovery', () {
    test('offers registration only when prompt=create is advertised', () {
      expect(
        IdentityCapabilities.fromDiscovery(<String, Object?>{
          'authorization_endpoint': 'https://login.example.test/authorize',
          'prompt_values_supported': <String>['login', 'create'],
        }).hostedRegistration,
        isTrue,
      );
      expect(
        IdentityCapabilities.fromDiscovery(<String, Object?>{
          'authorization_endpoint': 'https://login.example.test/authorize',
          'prompt_values_supported': <String>['login', 'select_account'],
        }).hostedRegistration,
        isFalse,
      );
      expect(
        IdentityCapabilities.fromDiscovery(<String, Object?>{
          'authorization_endpoint': 'https://login.example.test/authorize',
        }).hostedRegistration,
        isFalse,
      );
    });

    test('fails closed for insecure or malformed metadata', () {
      expect(
        IdentityCapabilities.fromDiscovery(<String, Object?>{
          'authorization_endpoint': 'http://login.example.test/authorize',
          'prompt_values_supported': <String>['create'],
        }),
        const IdentityCapabilities.none(),
      );
      expect(
        IdentityCapabilities.fromDiscovery('not json'),
        const IdentityCapabilities.none(),
      );
      expect(
        IdentityCapabilities.fromDiscovery(null),
        const IdentityCapabilities.none(),
      );
      expect(
        IdentityCapabilities.fromDiscovery(
          '{"authorization_endpoint":"https://a.test/x",'
          '"prompt_values_supported":["create"]}',
        ).hostedRegistration,
        isTrue,
      );
    });

    test('never claims resend or email-change support from discovery', () {
      final capabilities = IdentityCapabilities.fromDiscovery(<String, Object?>{
        'authorization_endpoint': 'https://login.example.test/authorize',
        'prompt_values_supported': <String>['create'],
      });
      expect(capabilities.verificationResend, isFalse);
      expect(capabilities.pendingEmailChange, isFalse);
    });
  });

  group('EntraHostedIdentityService', () {
    test('reads the issuer discovery document without credentials', () async {
      final adapter = _RecordingAdapter(<String, Object?>{
        'authorization_endpoint': 'https://login.example.test/authorize',
        'prompt_values_supported': <String>['create'],
      });
      final dio = Dio()..httpClientAdapter = adapter;
      final service = EntraHostedIdentityService(
        issuer: 'https://login.example.test/tenant/v2.0/',
        dio: dio,
      );

      final capabilities = await service.capabilities();

      expect(capabilities.hostedRegistration, isTrue);
      expect(
        adapter.requests.single.uri.toString(),
        'https://login.example.test/tenant/v2.0/.well-known/openid-configuration',
      );
      expect(
        adapter.requests.single.headers.keys.map((k) => k.toLowerCase()),
        isNot(contains('authorization')),
      );
    });

    test('does not contact a non-HTTPS issuer', () async {
      final adapter = _RecordingAdapter(const <String, Object?>{});
      final service = EntraHostedIdentityService(
        issuer: 'http://login.example.test/tenant',
        dio: Dio()..httpClientAdapter = adapter,
      );

      expect(await service.capabilities(), const IdentityCapabilities.none());
      expect(adapter.requests, isEmpty);
    });

    test('reports resend and pending-email change as unsupported', () async {
      final service = EntraHostedIdentityService(
        issuer: 'https://login.example.test/tenant',
        dio: Dio(),
      );
      await expectLater(
        service.resendVerification('student@example.edu'),
        throwsA(isA<HostedActionUnsupportedException>()),
      );
      await expectLater(
        service.changePendingEmail('student@example.edu'),
        throwsA(isA<HostedActionUnsupportedException>()),
      );
    });
  });
}

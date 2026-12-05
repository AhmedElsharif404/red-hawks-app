import 'package:flutter_appauth/flutter_appauth.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:red_hawks_mobile/core/auth/token_manager.dart';
import 'package:red_hawks_mobile/features/authentication/data/authentication_repository.dart';

import '../../support/stub_api_client.dart';
import 'support/onboarding_harness.dart';

class _MockAppAuth extends Mock implements FlutterAppAuth {}

void main() {
  setUpAll(() {
    registerFallbackValue(
      AuthorizationTokenRequest('client', 'app:/redirect', issuer: 'https://x'),
    );
  });

  late _MockAppAuth appAuth;
  late MemoryTokenStore store;
  late EntraAuthenticationRepository repository;

  setUp(() {
    appAuth = _MockAppAuth();
    store = MemoryTokenStore();
    final tokenManager = TokenManager(
      config: testConfig,
      appAuth: appAuth,
      store: store,
    );
    addTearDown(tokenManager.dispose);
    repository = EntraAuthenticationRepository(
      config: testConfig,
      appAuth: appAuth,
      tokenManager: tokenManager,
      api: StubApiClient(
        getResponse: <String, Object?>{'user': testUser.toJson()},
      ),
    );
  });

  AuthorizationTokenRequest captured() =>
      verify(
            () => appAuth.authorizeAndExchangeCode(captureAny()),
          ).captured.single
          as AuthorizationTokenRequest;

  void succeed() =>
      when(() => appAuth.authorizeAndExchangeCode(any())).thenAnswer(
        (_) async => AuthorizationTokenResponse(
          'access',
          'refresh',
          DateTime.utc(2030),
          'id',
          'Bearer',
          null,
          null,
          null,
        ),
      );

  test(
    'keeps the existing redirect, scopes, and account picker for sign-in',
    () async {
      succeed();

      final session = await repository.signIn(preferGoogle: false);

      final request = captured();
      expect(request.redirectUrl, testConfig.redirectUri);
      expect(request.issuer, testConfig.entraIssuer);
      expect(request.scopes, testConfig.oidcScopes);
      expect(request.promptValues, <String>['select_account']);
      expect(request.loginHint, isNull);
      expect(session.user.id, testUser.id);
      expect(store.bundle?.accessToken, 'access');
    },
  );

  test('requests hosted registration with a trimmed login hint', () async {
    succeed();

    await repository.signIn(
      preferGoogle: false,
      prompt: HostedIdentityPrompt.create,
      loginHint: '  student@example.edu ',
    );

    final request = captured();
    expect(request.promptValues, <String>['create']);
    expect(request.loginHint, 'student@example.edu');
  });

  test('maps a closed browser to a cancellation, not a failure', () async {
    when(() => appAuth.authorizeAndExchangeCode(any())).thenThrow(
      FlutterAppAuthUserCancelledException(
        code: 'authorize_and_exchange_code_failed',
        platformErrorDetails: FlutterAppAuthPlatformErrorDetails(),
      ),
    );

    await expectLater(
      repository.signIn(preferGoogle: true),
      throwsA(isA<HostedFlowCancelledException>()),
    );
    expect(store.bundle, isNull);
  });
}

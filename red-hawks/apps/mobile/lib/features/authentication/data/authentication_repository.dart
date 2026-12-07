import 'package:flutter_appauth/flutter_appauth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/auth/token_manager.dart';
import '../../../core/auth/token_store.dart';
import '../../../core/config/app_config.dart';
import '../../../core/network/api_client.dart';
import '../../../shared/domain/models.dart';

final authenticationRepositoryProvider = Provider<AuthenticationRepository>(
  (ref) => EntraAuthenticationRepository(
    config: ref.watch(appConfigProvider),
    appAuth: ref.watch(appAuthProvider),
    tokenManager: ref.watch(tokenManagerProvider),
    api: ref.watch(apiClientProvider),
  ),
);

enum HostedIdentityPrompt {
  selectAccount('select_account'),
  create('create');

  const HostedIdentityPrompt(this.parameter);
  final String parameter;
}

class HostedFlowCancelledException implements Exception {
  const HostedFlowCancelledException();
}

abstract interface class AuthenticationRepository {
  Future<AuthSession?> restore();
  Future<AuthSession> signIn({
    required bool preferGoogle,
    HostedIdentityPrompt prompt = HostedIdentityPrompt.selectAccount,
    String? loginHint,
  });
  Future<void> signOut();
}

class EntraAuthenticationRepository implements AuthenticationRepository {
  EntraAuthenticationRepository({
    required this._config,
    required this._appAuth,
    required this._tokenManager,
    required this._api,
  });

  final AppConfig _config;
  final FlutterAppAuth _appAuth;
  final TokenManager _tokenManager;
  final ApiClient _api;

  @override
  Future<AuthSession?> restore() async {
    final bundle = await _tokenManager.currentBundle();
    if (bundle == null) return null;
    final token = await _tokenManager.accessToken();
    if (token == null) return null;
    return _loadSession();
  }

  @override
  Future<AuthSession> signIn({
    required bool preferGoogle,
    HostedIdentityPrompt prompt = HostedIdentityPrompt.selectAccount,
    String? loginHint,
  }) async {
    final parameters = <String, String>{};
    if (preferGoogle) {
      final hint = _config.googleDomainHint?.trim();
      if (hint != null && hint.isNotEmpty) parameters['domain_hint'] = hint;
    }
    final trimmedHint = loginHint?.trim();
    final AuthorizationTokenResponse response;
    try {
      response = await _appAuth.authorizeAndExchangeCode(
        AuthorizationTokenRequest(
          _config.entraClientId,
          _config.redirectUri,
          issuer: _config.entraIssuer,
          scopes: _config.oidcScopes,
          loginHint: trimmedHint == null || trimmedHint.isEmpty
              ? null
              : trimmedHint,
          promptValues: <String>[prompt.parameter],
          additionalParameters: parameters,
        ),
      );
    } on FlutterAppAuthUserCancelledException {
      throw const HostedFlowCancelledException();
    }
    final accessToken = response.accessToken;
    final expiry = response.accessTokenExpirationDateTime;
    if (accessToken == null || expiry == null) {
      throw StateError(
        'The identity provider did not return a usable session.',
      );
    }
    await _tokenManager.save(
      TokenBundle(
        accessToken: accessToken,
        accessTokenExpiresAt: expiry.toUtc(),
        refreshToken: response.refreshToken,
        idToken: response.idToken,
      ),
    );
    return _loadSession();
  }

  Future<AuthSession> _loadSession() async {
    final data = await _api.getJson('bootstrap');
    final bootstrap = BootstrapData.fromJson(data);
    final bundle = await _tokenManager.currentBundle();
    if (bundle == null) throw StateError('The authenticated session expired.');
    return AuthSession(
      user: bootstrap.user,
      accessTokenExpiresAt: bundle.accessTokenExpiresAt,
    );
  }

  @override
  Future<void> signOut() async {
    final bundle = await _tokenManager.currentBundle();
    try {
      await _appAuth.endSession(
        EndSessionRequest(
          idTokenHint: bundle?.idToken,
          postLogoutRedirectUrl: _config.postLogoutRedirectUri,
          issuer: _config.entraIssuer,
        ),
      );
    } finally {
      await _tokenManager.clear();
    }
  }
}

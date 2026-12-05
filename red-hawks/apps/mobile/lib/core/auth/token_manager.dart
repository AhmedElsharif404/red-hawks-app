import 'dart:async';

import 'package:flutter_appauth/flutter_appauth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../config/app_config.dart';
import 'token_store.dart';

final appAuthProvider = Provider<FlutterAppAuth>(
  (ref) => const FlutterAppAuth(),
);

final tokenManagerProvider = Provider<TokenManager>((ref) {
  final manager = TokenManager(
    config: ref.watch(appConfigProvider),
    appAuth: ref.watch(appAuthProvider),
    store: ref.watch(tokenStoreProvider),
  );
  ref.onDispose(manager.dispose);
  return manager;
});

class TokenManager {
  TokenManager({
    required this._config,
    required this._appAuth,
    required this._store,
  });

  final AppConfig _config;
  final FlutterAppAuth _appAuth;
  final TokenStore _store;
  TokenBundle? _memory;
  Future<TokenBundle?>? _refreshInFlight;
  final _sessionChanges = StreamController<bool>.broadcast();

  Stream<bool> get sessionChanges => _sessionChanges.stream;

  Future<TokenBundle?> currentBundle() async {
    _memory ??= await _store.read();
    return _memory;
  }

  Future<String?> accessToken({bool forceRefresh = false}) async {
    final bundle = await currentBundle();
    if (bundle == null) return null;
    final stillValid = bundle.accessTokenExpiresAt.isAfter(
      DateTime.now().toUtc().add(const Duration(minutes: 1)),
    );
    if (!forceRefresh && stillValid) return bundle.accessToken;
    return (await refresh())?.accessToken;
  }

  Future<TokenBundle?> refresh() {
    final existing = _refreshInFlight;
    if (existing != null) return existing;
    final refresh = _performRefresh();
    _refreshInFlight = refresh;
    return refresh.whenComplete(() => _refreshInFlight = null);
  }

  Future<TokenBundle?> _performRefresh() async {
    final current = await currentBundle();
    if (current?.refreshToken == null) {
      await clear();
      return null;
    }
    try {
      final response = await _appAuth.token(
        TokenRequest(
          _config.entraClientId,
          _config.redirectUri,
          issuer: _config.entraIssuer,
          refreshToken: current!.refreshToken,
          scopes: _config.oidcScopes,
        ),
      );
      final accessToken = response.accessToken;
      final expiry = response.accessTokenExpirationDateTime;
      if (accessToken == null || expiry == null) {
        await clear();
        return null;
      }
      final updated = TokenBundle(
        accessToken: accessToken,
        accessTokenExpiresAt: expiry.toUtc(),
        refreshToken: response.refreshToken ?? current.refreshToken,
        idToken: response.idToken ?? current.idToken,
      );
      await save(updated);
      return updated;
    } on Object {
      await clear();
      return null;
    }
  }

  Future<void> save(TokenBundle bundle) async {
    _memory = bundle;
    await _store.write(bundle);
    _sessionChanges.add(true);
  }

  Future<void> clear() async {
    _memory = null;
    await _store.clear();
    _sessionChanges.add(false);
  }

  void dispose() => _sessionChanges.close();
}

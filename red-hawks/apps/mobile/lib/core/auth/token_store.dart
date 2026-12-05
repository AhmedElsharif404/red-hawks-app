import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

final secureStorageProvider = Provider<FlutterSecureStorage>(
  (ref) => const FlutterSecureStorage(),
);

final tokenStoreProvider = Provider<TokenStore>(
  (ref) => SecureTokenStore(ref.watch(secureStorageProvider)),
);

class TokenBundle {
  const TokenBundle({
    required this.accessToken,
    required this.accessTokenExpiresAt,
    this.refreshToken,
    this.idToken,
  });

  factory TokenBundle.fromJson(Map<String, Object?> json) => TokenBundle(
    accessToken: json['accessToken']! as String,
    accessTokenExpiresAt: DateTime.parse(
      json['accessTokenExpiresAt']! as String,
    ).toUtc(),
    refreshToken: json['refreshToken'] as String?,
    idToken: json['idToken'] as String?,
  );

  final String accessToken;
  final DateTime accessTokenExpiresAt;
  final String? refreshToken;
  final String? idToken;

  Map<String, Object?> toJson() => <String, Object?>{
    'accessToken': accessToken,
    'accessTokenExpiresAt': accessTokenExpiresAt.toUtc().toIso8601String(),
    'refreshToken': refreshToken,
    'idToken': idToken,
  };
}

abstract interface class TokenStore {
  Future<TokenBundle?> read();
  Future<void> write(TokenBundle bundle);
  Future<void> clear();
}

class SecureTokenStore implements TokenStore {
  SecureTokenStore(this._storage);

  static const _key = 'auth.token_bundle.v1';
  final FlutterSecureStorage _storage;

  @override
  Future<TokenBundle?> read() async {
    final encoded = await _storage.read(key: _key);
    if (encoded == null) return null;
    try {
      final json = jsonDecode(encoded) as Map<String, Object?>;
      return TokenBundle.fromJson(json);
    } on Object {
      await clear();
      return null;
    }
  }

  @override
  Future<void> write(TokenBundle bundle) =>
      _storage.write(key: _key, value: jsonEncode(bundle.toJson()));

  @override
  Future<void> clear() => _storage.delete(key: _key);
}

import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/config/app_config.dart';

@immutable
class IdentityCapabilities {
  const IdentityCapabilities({
    required this.hostedRegistration,
    this.verificationResend = false,
    this.pendingEmailChange = false,
  });

  const IdentityCapabilities.none()
    : hostedRegistration = false,
      verificationResend = false,
      pendingEmailChange = false;

  /// Offers registration only when OIDC discovery advertises `prompt=create`.
  factory IdentityCapabilities.fromDiscovery(Object? document) {
    final metadata = document is String ? _decode(document) : document;
    if (metadata is! Map) return const IdentityCapabilities.none();
    final prompts = metadata['prompt_values_supported'];
    final authorizationEndpoint = metadata['authorization_endpoint'];
    return IdentityCapabilities(
      hostedRegistration:
          prompts is List &&
          prompts.contains('create') &&
          authorizationEndpoint is String &&
          Uri.tryParse(authorizationEndpoint)?.isScheme('https') == true,
    );
  }

  final bool hostedRegistration;
  final bool verificationResend;
  final bool pendingEmailChange;

  static Object? _decode(String value) {
    try {
      return jsonDecode(value);
    } on FormatException {
      return null;
    }
  }

  @override
  bool operator ==(Object other) =>
      other is IdentityCapabilities &&
      other.hostedRegistration == hostedRegistration &&
      other.verificationResend == verificationResend &&
      other.pendingEmailChange == pendingEmailChange;

  @override
  int get hashCode =>
      Object.hash(hostedRegistration, verificationResend, pendingEmailChange);
}

class HostedActionUnsupportedException implements Exception {
  const HostedActionUnsupportedException();
}

abstract interface class HostedIdentityService {
  Future<IdentityCapabilities> capabilities();

  /// Completes only after the provider confirms a new message was sent.
  Future<void> resendVerification(String email);

  /// Completes only after the provider confirms the pending address changed.
  Future<void> changePendingEmail(String email);
}

final hostedIdentityServiceProvider = Provider<HostedIdentityService>((ref) {
  final dio = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      responseType: ResponseType.json,
      followRedirects: false,
    ),
  );
  ref.onDispose(dio.close);
  return EntraHostedIdentityService(
    issuer: ref.watch(appConfigProvider).entraIssuer,
    dio: dio,
  );
});

final identityCapabilitiesProvider = FutureProvider<IdentityCapabilities>(
  (ref) => ref.watch(hostedIdentityServiceProvider).capabilities(),
);

/// OIDC has no resend or email-change call, so both report unsupported.
class EntraHostedIdentityService implements HostedIdentityService {
  EntraHostedIdentityService({required this._issuer, required this._dio});

  final String _issuer;
  final Dio _dio;

  @override
  Future<IdentityCapabilities> capabilities() async {
    final issuer = Uri.tryParse(_issuer);
    if (issuer == null || !issuer.isScheme('https') || !issuer.hasAuthority) {
      return const IdentityCapabilities.none();
    }
    final basePath = issuer.path.replaceFirst(RegExp(r'/+$'), '');
    final discovery = issuer.replace(
      path: '$basePath/.well-known/openid-configuration',
      query: null,
      fragment: null,
    );
    final response = await _dio.getUri<Object?>(discovery);
    return IdentityCapabilities.fromDiscovery(response.data);
  }

  @override
  Future<void> resendVerification(String email) =>
      Future<void>.error(const HostedActionUnsupportedException());

  @override
  Future<void> changePendingEmail(String email) =>
      Future<void>.error(const HostedActionUnsupportedException());
}

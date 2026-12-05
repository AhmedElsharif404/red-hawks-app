import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

enum AppEnvironment { development, test, staging, production }

final appConfigProvider = Provider<AppConfig>(
  (ref) => throw StateError('AppConfig must be overridden during bootstrap.'),
);

@immutable
class AppConfig {
  const AppConfig({
    required this.environment,
    required this.apiBaseUri,
    required this.entraIssuer,
    required this.entraClientId,
    required this.redirectUri,
    required this.postLogoutRedirectUri,
    required this.apiScope,
    required this.firebaseProjectId,
    required this.firebaseMessagingSenderId,
    required this.firebaseStorageBucket,
    required this.firebaseAndroidAppId,
    required this.firebaseIosAppId,
    required this.firebaseAndroidApiKey,
    required this.firebaseIosApiKey,
    required this.firebaseIosBundleId,
    this.googleDomainHint,
  });

  factory AppConfig.fromEnvironment() {
    const environmentValue = String.fromEnvironment(
      'RED_HAWKS_ENV',
      defaultValue: 'development',
    );
    final environment = AppEnvironment.values.firstWhere(
      (value) => value.name == environmentValue,
      orElse: () => throw StateError(
        'RED_HAWKS_ENV must be development, test, staging, or production.',
      ),
    );

    final config = AppConfig(
      environment: environment,
      apiBaseUri: Uri.parse(
        const String.fromEnvironment(
          'RED_HAWKS_API_BASE_URL',
          defaultValue: 'https://api.redhawks.lagcc.cuny.edu/api/v1',
        ),
      ),
      entraIssuer: const String.fromEnvironment('RED_HAWKS_ENTRA_ISSUER'),
      entraClientId: const String.fromEnvironment('RED_HAWKS_ENTRA_CLIENT_ID'),
      redirectUri: const String.fromEnvironment('RED_HAWKS_REDIRECT_URI'),
      postLogoutRedirectUri: const String.fromEnvironment(
        'RED_HAWKS_POST_LOGOUT_REDIRECT_URI',
      ),
      apiScope: const String.fromEnvironment('RED_HAWKS_API_SCOPE'),
      googleDomainHint: const String.fromEnvironment(
        'RED_HAWKS_GOOGLE_DOMAIN_HINT',
      ),
      firebaseProjectId: const String.fromEnvironment('FIREBASE_PROJECT_ID'),
      firebaseMessagingSenderId: const String.fromEnvironment(
        'FIREBASE_MESSAGING_SENDER_ID',
      ),
      firebaseStorageBucket: const String.fromEnvironment(
        'FIREBASE_STORAGE_BUCKET',
      ),
      firebaseAndroidAppId: const String.fromEnvironment(
        'FIREBASE_APP_ID_ANDROID',
      ),
      firebaseIosAppId: const String.fromEnvironment('FIREBASE_APP_ID_IOS'),
      firebaseAndroidApiKey: const String.fromEnvironment(
        'FIREBASE_API_KEY_ANDROID',
      ),
      firebaseIosApiKey: const String.fromEnvironment('FIREBASE_API_KEY_IOS'),
      firebaseIosBundleId: const String.fromEnvironment(
        'FIREBASE_IOS_BUNDLE_ID',
      ),
    );
    config.validate();
    return config;
  }

  final AppEnvironment environment;
  final Uri apiBaseUri;
  final String entraIssuer;
  final String entraClientId;
  final String redirectUri;
  final String postLogoutRedirectUri;
  final String apiScope;
  final String? googleDomainHint;
  final String firebaseProjectId;
  final String firebaseMessagingSenderId;
  final String firebaseStorageBucket;
  final String firebaseAndroidAppId;
  final String firebaseIosAppId;
  final String firebaseAndroidApiKey;
  final String firebaseIosApiKey;
  final String firebaseIosBundleId;

  bool get isProduction => environment == AppEnvironment.production;

  List<String> get oidcScopes => <String>[
    'openid',
    'profile',
    'offline_access',
    apiScope,
  ];

  FirebaseOptions get firebaseOptions {
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return FirebaseOptions(
          apiKey: firebaseAndroidApiKey,
          appId: firebaseAndroidAppId,
          messagingSenderId: firebaseMessagingSenderId,
          projectId: firebaseProjectId,
          storageBucket: firebaseStorageBucket,
        );
      case TargetPlatform.iOS:
        return FirebaseOptions(
          apiKey: firebaseIosApiKey,
          appId: firebaseIosAppId,
          messagingSenderId: firebaseMessagingSenderId,
          projectId: firebaseProjectId,
          storageBucket: firebaseStorageBucket,
          iosBundleId: firebaseIosBundleId,
        );
      default:
        throw UnsupportedError('Red Hawks supports Android and iOS only.');
    }
  }

  void validate() {
    final requiredValues = <String, String>{
      'RED_HAWKS_ENTRA_ISSUER': entraIssuer,
      'RED_HAWKS_ENTRA_CLIENT_ID': entraClientId,
      'RED_HAWKS_REDIRECT_URI': redirectUri,
      'RED_HAWKS_POST_LOGOUT_REDIRECT_URI': postLogoutRedirectUri,
      'RED_HAWKS_API_SCOPE': apiScope,
      'FIREBASE_PROJECT_ID': firebaseProjectId,
      'FIREBASE_MESSAGING_SENDER_ID': firebaseMessagingSenderId,
      'FIREBASE_STORAGE_BUCKET': firebaseStorageBucket,
      'FIREBASE_APP_ID_ANDROID': firebaseAndroidAppId,
      'FIREBASE_APP_ID_IOS': firebaseIosAppId,
      'FIREBASE_API_KEY_ANDROID': firebaseAndroidApiKey,
      'FIREBASE_API_KEY_IOS': firebaseIosApiKey,
      'FIREBASE_IOS_BUNDLE_ID': firebaseIosBundleId,
    };

    final missing = requiredValues.entries
        .where((entry) => entry.value.trim().isEmpty)
        .map((entry) => entry.key)
        .toList(growable: false);
    if (missing.isNotEmpty) {
      throw StateError(
        'Missing required build configuration: ${missing.join(', ')}',
      );
    }
    if (apiBaseUri.scheme != 'https' || !apiBaseUri.hasAuthority) {
      throw StateError('RED_HAWKS_API_BASE_URL must be an absolute HTTPS URL.');
    }
    if (!Uri.parse(entraIssuer).isScheme('https')) {
      throw StateError('RED_HAWKS_ENTRA_ISSUER must use HTTPS.');
    }
    if (isProduction && apiBaseUri.host.contains('localhost')) {
      throw StateError('A production build cannot target localhost.');
    }
  }
}

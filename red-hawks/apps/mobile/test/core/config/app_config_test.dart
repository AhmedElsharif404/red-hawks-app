import 'package:flutter_test/flutter_test.dart';
import 'package:red_hawks_mobile/core/config/app_config.dart';

void main() {
  AppConfig validConfig({
    AppEnvironment environment = AppEnvironment.staging,
    String apiUrl = 'https://staging-api.redhawks.example.edu/api/v1',
  }) => AppConfig(
    environment: environment,
    apiBaseUri: Uri.parse(apiUrl),
    entraIssuer: 'https://login.microsoftonline.com/tenant/v2.0',
    entraClientId: 'mobile-client',
    redirectUri: 'edu.cuny.lagcc.redhawks:/oauthredirect',
    postLogoutRedirectUri: 'edu.cuny.lagcc.redhawks:/logout',
    apiScope: 'api://red-hawks/access_as_user',
    firebaseProjectId: 'red-hawks-staging',
    firebaseMessagingSenderId: '123456789',
    firebaseStorageBucket: 'red-hawks-staging.appspot.com',
    firebaseAndroidAppId: '1:123:android:abc',
    firebaseIosAppId: '1:123:ios:def',
    firebaseAndroidApiKey: 'android-api-key',
    firebaseIosApiKey: 'ios-api-key',
    firebaseIosBundleId: 'edu.cuny.lagcc.redhawks',
  );

  test('accepts an absolute HTTPS API base URL', () {
    expect(validConfig().validate, returnsNormally);
  });

  test('rejects cleartext API traffic', () {
    expect(
      () => validConfig(apiUrl: 'http://api.example.edu').validate(),
      throwsA(isA<StateError>()),
    );
  });

  test('rejects localhost in production', () {
    expect(
      () => validConfig(
        environment: AppEnvironment.production,
        apiUrl: 'https://localhost:7443/api/v1',
      ).validate(),
      throwsA(isA<StateError>()),
    );
  });
}

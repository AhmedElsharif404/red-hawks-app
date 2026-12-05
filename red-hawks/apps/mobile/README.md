# Red Hawks Mobile

Production Flutter client using feature-first Clean Architecture, Riverpod, GoRouter, Freezed, Dio, Microsoft Entra ID, and Firebase Cloud Messaging.

The checked-in project contains the Dart application, generated Freezed/JSON sources, Android/iOS/web hosts, unit tests, and a device integration test. Production remains the default runtime and never uses sample data. A separately compiled, visibly labelled demo mode is available for local product review when external credentials are unavailable.

## Local web demo

The demo build is isolated behind a compile-time flag, skips external identity/Firebase initialization, and uses non-sensitive preview fixtures. It cannot be enabled accidentally by a production environment value.

```powershell
flutter pub get
flutter run -d chrome --dart-define=RED_HAWKS_DEMO_MODE=true

# Release compilation gate
flutter build web --release --dart-define=RED_HAWKS_DEMO_MODE=true
```

Every demo surface must remain visibly identified as sample/demo content. Simulated syllabus answers must never be presented as live Azure OpenAI output.

## Required build configuration

Pass environment-specific values through CI-protected `--dart-define` values or a generated `--dart-define-from-file` that is never committed:

- `RED_HAWKS_ENV`: `development`, `test`, `staging`, or `production`
- `RED_HAWKS_API_BASE_URL`: for example `https://api.redhawks.lagcc.cuny.edu/api/v1`
- `RED_HAWKS_ENTRA_ISSUER`
- `RED_HAWKS_ENTRA_CLIENT_ID`
- `RED_HAWKS_REDIRECT_URI`
- `RED_HAWKS_POST_LOGOUT_REDIRECT_URI`
- `RED_HAWKS_API_SCOPE`
- `RED_HAWKS_GOOGLE_DOMAIN_HINT` when the Entra user flow supports direct Google federation hinting
- Firebase values: `FIREBASE_PROJECT_ID`, `FIREBASE_APP_ID_ANDROID`, `FIREBASE_APP_ID_IOS`, `FIREBASE_API_KEY_ANDROID`, `FIREBASE_API_KEY_IOS`, `FIREBASE_MESSAGING_SENDER_ID`, `FIREBASE_STORAGE_BUCKET`, and `FIREBASE_IOS_BUNDLE_ID`

The app refuses to start a production build with missing or non-HTTPS endpoints.

## Generate and verify

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
dart format --set-exit-if-changed lib test integration_test
flutter analyze --fatal-infos --fatal-warnings
flutter test --coverage
flutter test integration_test # requires an Android/iOS device or emulator
```

Generated Freezed/JSON files are reproducible build outputs and are intentionally not hand-edited.

## Native setup

- Android minimum SDK is 23. Release builds require `ANDROID_KEYSTORE_PATH`, `ANDROID_KEYSTORE_PASSWORD`, `ANDROID_KEY_ALIAS`, and `ANDROID_KEY_PASSWORD`; the project never falls back to debug signing.
- iOS enables Keychain Sharing as required by the approved auth configuration, Push Notifications, Background Modes (`remote-notification`), and the AppAuth redirect URL scheme.
- APNs authentication key is uploaded to Firebase. Signing certificates/profiles remain in protected CI stores.
- Universal/app links allow only the approved Red Hawks domains and are routed through the API authorization checks before content is shown.

The proposed bundle/application ID is `edu.cuny.lagcc.redhawks`. The university must approve and register that identifier, the redirect URIs, associated domains, Entra app registration, and Firebase apps before signing a release.

## Verified baseline

- Flutter 3.50.2 / Dart 3.14.2
- Freezed and JSON sources generated successfully
- `flutter analyze --fatal-infos --fatal-warnings`: no issues
- 10 unit tests: all passing
- Demo web release build: passing
- Android/iOS XML and plist files: well formed

An Android SDK and macOS/Xcode signing host are required for APK/AAB and IPA builds. Device integration tests intentionally are not treated as passing until CI runs them on supported Android/iOS infrastructure.

## Data safety

Only tokens and the installation identifier use OS secure storage. FERPA content is not persisted to general preferences or logs. Push payloads contain an opaque notification ID; content is fetched after authentication.


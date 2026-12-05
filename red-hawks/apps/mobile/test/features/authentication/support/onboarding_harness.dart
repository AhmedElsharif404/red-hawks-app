import 'dart:async';

import 'package:cupertino_ui/cupertino_ui.dart'
    show GlobalCupertinoLocalizations;
import 'package:flutter_appauth/flutter_appauth.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:red_hawks_mobile/core/auth/token_manager.dart';
import 'package:red_hawks_mobile/core/auth/token_store.dart';
import 'package:red_hawks_mobile/core/config/app_config.dart';
import 'package:red_hawks_mobile/core/storage/preferences.dart';
import 'package:red_hawks_mobile/core/theme/app_theme.dart';
import 'package:red_hawks_mobile/core/theme/theme_controller.dart';
import 'package:red_hawks_mobile/features/authentication/application/authentication_controller.dart';
import 'package:red_hawks_mobile/features/authentication/application/onboarding_flow_controller.dart';
import 'package:red_hawks_mobile/features/authentication/data/authentication_repository.dart';
import 'package:red_hawks_mobile/features/authentication/data/hosted_identity_service.dart';
import 'package:red_hawks_mobile/features/authentication/presentation/onboarding_routes.dart';
import 'package:red_hawks_mobile/features/authentication/presentation/splash_screen.dart';
import 'package:red_hawks_mobile/features/settings/data/settings_repository.dart';
import 'package:red_hawks_mobile/shared/domain/models.dart';
import 'package:shared_preferences/shared_preferences.dart';

const testUser = AppUser(
  id: 'user-1',
  tenantId: 'tenant-1',
  displayName: 'Test Student',
  email: 'student@example.edu',
  preferredLocale: 'en',
  timeZone: 'America/New_York',
);

final testSession = AuthSession(
  user: testUser,
  accessTokenExpiresAt: DateTime.utc(2030),
);

final testConfig = AppConfig(
  environment: AppEnvironment.test,
  apiBaseUri: Uri.parse('https://api.example.test/api/v1'),
  entraIssuer: 'https://login.example.test/tenant/v2.0',
  entraClientId: 'test-client',
  redirectUri: 'edu.example.test:/oauth2redirect',
  postLogoutRedirectUri: 'edu.example.test:/logout',
  apiScope: 'api://test/access',
  firebaseProjectId: 'test',
  firebaseMessagingSenderId: 'test',
  firebaseStorageBucket: 'test',
  firebaseAndroidAppId: 'test',
  firebaseIosAppId: 'test',
  firebaseAndroidApiKey: 'test',
  firebaseIosApiKey: 'test',
  firebaseIosBundleId: 'test',
);

class SignInCall {
  const SignInCall(this.preferGoogle, this.prompt, this.loginHint);

  final bool preferGoogle;
  final HostedIdentityPrompt prompt;
  final String? loginHint;
}

class FakeAuthenticationRepository implements AuthenticationRepository {
  AuthSession? restored;
  final calls = <SignInCall>[];
  Completer<AuthSession>? hold;
  Object? error;
  int signOutCalls = 0;

  @override
  Future<AuthSession?> restore() async => restored;

  @override
  Future<AuthSession> signIn({
    required bool preferGoogle,
    HostedIdentityPrompt prompt = HostedIdentityPrompt.selectAccount,
    String? loginHint,
  }) async {
    calls.add(SignInCall(preferGoogle, prompt, loginHint));
    final pending = hold;
    if (pending != null) return pending.future;
    final failure = error;
    if (failure != null) return Future<AuthSession>.error(failure);
    return testSession;
  }

  @override
  Future<void> signOut() async => signOutCalls++;
}

class FakeHostedIdentityService implements HostedIdentityService {
  IdentityCapabilities capabilitiesValue = const IdentityCapabilities(
    hostedRegistration: true,
  );
  Object? capabilitiesError;
  bool failResend = false;
  bool failChange = false;
  final resent = <String>[];
  final changed = <String>[];

  @override
  Future<IdentityCapabilities> capabilities() async {
    final error = capabilitiesError;
    if (error != null) return Future<IdentityCapabilities>.error(error);
    return capabilitiesValue;
  }

  @override
  Future<void> resendVerification(String email) async {
    if (failResend) throw StateError('provider rejected resend');
    resent.add(email);
  }

  @override
  Future<void> changePendingEmail(String email) async {
    if (failChange) throw StateError('provider rejected change');
    changed.add(email);
  }
}

class FakeSettingsRepository implements SettingsRepository {
  UserPreferences current = const UserPreferences(
    preferredLocale: 'en',
    timeZone: 'America/New_York',
    notifications: NotificationPreferences(),
    etag: '"1"',
  );
  final saved = <UserPreferences>[];
  Object? saveError;
  int loads = 0;

  @override
  Future<UserPreferences> load() async {
    loads++;
    return current;
  }

  @override
  Future<UserPreferences> save(UserPreferences value) async {
    final error = saveError;
    if (error != null) return Future<UserPreferences>.error(error);
    saved.add(value);
    current = value;
    return value;
  }

  @override
  Future<void> requestAccountDeletion() async {}
}

class MemoryTokenStore implements TokenStore {
  TokenBundle? bundle;

  @override
  Future<TokenBundle?> read() async => bundle;

  @override
  Future<void> write(TokenBundle value) async => bundle = value;

  @override
  Future<void> clear() async => bundle = null;
}

class TestClock {
  DateTime now = DateTime.utc(2026, 12, 5, 15);

  DateTime call() => now;
}

class OnboardingHarness {
  OnboardingHarness({
    required this.container,
    required this.router,
    required this.auth,
    required this.identity,
    required this.settings,
    required this.preferences,
    required this.clock,
  });

  final ProviderContainer container;
  final GoRouter router;
  final FakeAuthenticationRepository auth;
  final FakeHostedIdentityService identity;
  final FakeSettingsRepository settings;
  final SharedPreferences preferences;
  final TestClock clock;

  /// Location of the top page, including pages opened with `push`.
  String get location {
    final config = router.routerDelegate.currentConfiguration;
    final top = config.isEmpty ? null : config.last;
    final uri = top is ImperativeRouteMatch ? top.matches.uri : config.uri;
    return uri.toString();
  }

  OnboardingFlowState get flow => container.read(onboardingFlowProvider);
  OnboardingFlowController get flowController =>
      container.read(onboardingFlowProvider.notifier);
  AuthenticationController get authController =>
      container.read(authenticationControllerProvider.notifier);
}

ProviderContainer createTestContainer({
  required SharedPreferences preferences,
  required FakeAuthenticationRepository auth,
  FakeHostedIdentityService? identity,
  FakeSettingsRepository? settings,
  TestClock? clock,
}) {
  final container = ProviderContainer(
    overrides: [
      sharedPreferencesProvider.overrideWithValue(preferences),
      appConfigProvider.overrideWithValue(testConfig),
      tokenStoreProvider.overrideWithValue(MemoryTokenStore()),
      appAuthProvider.overrideWithValue(const FlutterAppAuth()),
      authenticationRepositoryProvider.overrideWithValue(auth),
      hostedIdentityServiceProvider.overrideWithValue(
        identity ?? FakeHostedIdentityService(),
      ),
      settingsRepositoryProvider.overrideWithValue(
        settings ?? FakeSettingsRepository(),
      ),
      onboardingClockProvider.overrideWithValue((clock ?? TestClock()).call),
    ],
  );
  addTearDown(container.dispose);
  return container;
}

/// Pumps onboarding routes behind the app's redirect policy with stand-in pages.
Future<OnboardingHarness> pumpOnboarding(
  WidgetTester tester, {
  String initialLocation = OnboardingPaths.welcome,
  AuthSession? restoredSession,
  String? localeCode,
  double textScale = 1,
  ThemeMode themeMode = ThemeMode.light,
  void Function(OnboardingHarness harness)? arrange,
  FakeHostedIdentityService? identity,
}) async {
  SharedPreferences.setMockInitialValues(<String, Object>{
    'appearance.locale': ?localeCode,
  });
  final preferences = await SharedPreferences.getInstance();
  final auth = FakeAuthenticationRepository()..restored = restoredSession;
  final hosted = identity ?? FakeHostedIdentityService();
  final settings = FakeSettingsRepository();
  final clock = TestClock();
  final container = createTestContainer(
    preferences: preferences,
    auth: auth,
    identity: hosted,
    settings: settings,
    clock: clock,
  );

  final refresh = ValueNotifier<int>(0);
  addTearDown(refresh.dispose);
  container
    ..listen(authenticationControllerProvider, (_, _) => refresh.value++)
    ..listen(onboardingRedirectTrigger, (_, _) => refresh.value++);

  final router = GoRouter(
    initialLocation: initialLocation,
    refreshListenable: refresh,
    redirect: (context, state) => onboardingRedirect(
      auth: container.read(authenticationControllerProvider),
      flow: container.read(onboardingFlowProvider),
      location: state.uri,
    ),
    routes: <RouteBase>[
      ...onboardingRoutes(),
      GoRoute(
        path: OnboardingPaths.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: OnboardingPaths.home,
        builder: (context, state) =>
            const Scaffold(body: Text('Home destination')),
      ),
      GoRoute(
        path: '/courses/:courseId',
        builder: (context, state) =>
            Scaffold(body: Text('Course ${state.pathParameters['courseId']}')),
      ),
    ],
  );
  addTearDown(router.dispose);

  final harness = OnboardingHarness(
    container: container,
    router: router,
    auth: auth,
    identity: hosted,
    settings: settings,
    preferences: preferences,
    clock: clock,
  );
  arrange?.call(harness);

  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: Consumer(
        builder: (context, ref, _) => MaterialApp.router(
          debugShowCheckedModeBanner: false,
          theme: RedHawksTheme.light(),
          darkTheme: RedHawksTheme.dark(),
          themeMode: themeMode,
          locale: ref.watch(localeProvider),
          supportedLocales: const <Locale>[
            Locale('en'),
            Locale('es'),
            Locale('ar'),
          ],
          localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          routerConfig: router,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: TextScaler.linear(textScale)),
            child: child!,
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return harness;
}

void usePhoneSurface(WidgetTester tester, {Size size = const Size(390, 844)}) {
  tester.view
    ..physicalSize = size * 3
    ..devicePixelRatio = 3;
  addTearDown(tester.view.reset);
}

/// Scrolls [key] into view, taps it and settles unless [settle] is false.
Future<void> tapKey(WidgetTester tester, Key key, {bool settle = true}) async {
  final finder = find.byKey(key);
  await tester.ensureVisible(finder);
  await tester.pump();
  await tester.tap(finder);
  if (settle) {
    await tester.pumpAndSettle();
  } else {
    await tester.pump();
  }
}

Uri currentUri(OnboardingHarness harness) => Uri.parse(harness.location);

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:red_hawks_mobile/features/authentication/application/onboarding_flow_controller.dart';
import 'package:red_hawks_mobile/features/authentication/application/onboarding_preferences_controller.dart';
import 'package:red_hawks_mobile/features/authentication/data/hosted_identity_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/onboarding_harness.dart';

void main() {
  late FakeHostedIdentityService identity;
  late FakeSettingsRepository settings;
  late TestClock clock;
  late SharedPreferences preferences;
  late ProviderContainer container;

  setUp(() async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    preferences = await SharedPreferences.getInstance();
    identity = FakeHostedIdentityService()
      ..capabilitiesValue = const IdentityCapabilities(
        hostedRegistration: true,
        verificationResend: true,
        pendingEmailChange: true,
      );
    settings = FakeSettingsRepository();
    clock = TestClock();
    container = createTestContainer(
      preferences: preferences,
      auth: FakeAuthenticationRepository(),
      identity: identity,
      settings: settings,
      clock: clock,
    );
  });

  OnboardingFlowController flow() =>
      container.read(onboardingFlowProvider.notifier);
  OnboardingFlowState state() => container.read(onboardingFlowProvider);

  group('verification resend', () {
    test('needs a pending email', () async {
      expect(
        await flow().resendVerification(),
        VerificationActionResult.missingEmail,
      );
    });

    test(
      'records a provider-confirmed resend and enforces the cooldown',
      () async {
        flow().rememberEmail(' student@example.edu ');

        expect(
          await flow().resendVerification(),
          VerificationActionResult.confirmed,
        );
        expect(identity.resent, <String>['student@example.edu']);
        expect(state().resendConfirmedAt, clock.now);
        expect(state().resendSecondsRemaining(clock.now), 60);

        clock.now = clock.now.add(const Duration(seconds: 59, milliseconds: 1));
        expect(state().resendSecondsRemaining(clock.now), 1);
        expect(
          await flow().resendVerification(),
          VerificationActionResult.coolingDown,
        );
        expect(identity.resent, hasLength(1));

        clock.now = clock.now.add(const Duration(seconds: 1));
        expect(
          await flow().resendVerification(),
          VerificationActionResult.confirmed,
        );
        expect(identity.resent, hasLength(2));
      },
    );

    test('does not claim a resend the provider cannot perform', () async {
      identity.capabilitiesValue = const IdentityCapabilities(
        hostedRegistration: true,
      );
      flow().rememberEmail('student@example.edu');

      expect(
        await flow().resendVerification(),
        VerificationActionResult.unavailable,
      );
      expect(state().resendConfirmedAt, isNull);
    });

    test('reports provider failure without a confirmation', () async {
      identity.failResend = true;
      flow().rememberEmail('student@example.edu');

      expect(
        await flow().resendVerification(),
        VerificationActionResult.failed,
      );
      expect(state().resendConfirmedAt, isNull);
      expect(state().actionInFlight, isFalse);
    });
  });

  group('pending email change', () {
    test('updates the address only after the provider confirms', () async {
      flow().rememberEmail('old@example.edu');

      expect(
        await flow().changePendingEmail('new@example.edu'),
        VerificationActionResult.confirmed,
      );
      expect(identity.changed, <String>['new@example.edu']);
      expect(state().pendingEmail, 'new@example.edu');

      identity.failChange = true;
      expect(
        await flow().changePendingEmail('other@example.edu'),
        VerificationActionResult.failed,
      );
      expect(state().pendingEmail, 'new@example.edu');
    });

    test('a different address resets resend timing', () async {
      flow().rememberEmail('old@example.edu');
      await flow().resendVerification();
      expect(state().resendAvailableAt, isNotNull);

      flow().rememberEmail('new@example.edu');

      expect(state().resendAvailableAt, isNull);
      expect(state().resendConfirmedAt, isNull);
    });
  });

  group('optional preferences', () {
    OnboardingPreferencesController prefs() =>
        container.read(onboardingPreferencesControllerProvider.notifier);

    setUp(() {
      container.listen(onboardingPreferencesControllerProvider, (_, _) {});
      flow().markAccountReady();
    });

    test('default to off', () {
      final value = container.read(onboardingPreferencesControllerProvider);
      expect(value.studyReminders, isFalse);
      expect(value.personalizedTips, isFalse);
    });

    test('write server choices and keep device choices local', () async {
      prefs()
        ..setStudyReminders(true)
        ..setPersonalizedTips(true);

      expect(await prefs().save(), isTrue);

      final saved = settings.saved.single;
      expect(saved.notifications.studyRemindersEnabled, isTrue);
      expect(saved.preferredLocale, 'en');
      expect(saved.etag, '"1"');
      expect(
        preferences.getBool(
          OnboardingPreferencesController.personalizedTipsKey,
        ),
        isTrue,
      );
      expect(state().preferencesPending, isFalse);
    });

    test(
      'server failure keeps onboarding pending and device choices saved',
      () async {
        settings.saveError = StateError('offline');
        prefs().setPersonalizedTips(true);

        expect(await prefs().save(), isFalse);

        expect(
          container.read(onboardingPreferencesControllerProvider).status,
          PreferencesSaveStatus.serverFailed,
        );
        expect(
          preferences.getBool(
            OnboardingPreferencesController.personalizedTipsKey,
          ),
          isTrue,
        );
        expect(state().preferencesPending, isTrue);
      },
    );

    test('skip finishes onboarding without a server write', () {
      prefs().skip();

      expect(settings.loads, 0);
      expect(state().preferencesPending, isFalse);
    });
  });
}

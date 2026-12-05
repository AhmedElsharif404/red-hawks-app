import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:red_hawks_mobile/features/authentication/application/onboarding_preferences_controller.dart';
import 'package:red_hawks_mobile/features/authentication/data/authentication_repository.dart';
import 'package:red_hawks_mobile/features/authentication/presentation/l10n/onboarding_strings.dart';
import 'package:red_hawks_mobile/features/authentication/presentation/onboarding_keys.dart';

import '../support/onboarding_harness.dart';

const _en = OnboardingStrings('en');

Future<OnboardingHarness> _pumpPreferences(
  WidgetTester tester, {
  void Function(OnboardingHarness harness)? arrange,
}) {
  usePhoneSurface(tester);
  return pumpOnboarding(
    tester,
    initialLocation: '/onboarding/preferences',
    restoredSession: testSession,
    arrange: (h) {
      h.flowController.markAccountReady();
      arrange?.call(h);
    },
  );
}

bool _switchValue(WidgetTester tester, Key key) =>
    tester.widget<SwitchListTile>(find.byKey(key)).value;

void main() {
  group('0.5 Optional Preferences', () {
    testWidgets('switches default off and Skip writes nothing', (tester) async {
      final harness = await _pumpPreferences(tester);
      expect(harness.location, '/onboarding/preferences');
      expect(find.byKey(OnboardingKeys.back), findsNothing);
      expect(
        _switchValue(tester, OnboardingKeys.preferencesStudyReminders),
        isFalse,
      );
      expect(
        _switchValue(tester, OnboardingKeys.preferencesPersonalizedTips),
        isFalse,
      );

      await tapKey(tester, OnboardingKeys.preferencesSkip);

      expect(harness.location, '/home');
      expect(harness.settings.loads, 0);
      expect(harness.flow.preferencesPending, isFalse);
    });

    testWidgets('Continue writes account choices and keeps tips local', (
      tester,
    ) async {
      final harness = await _pumpPreferences(tester);

      await tapKey(tester, OnboardingKeys.preferencesStudyReminders);
      await tapKey(tester, OnboardingKeys.preferencesPersonalizedTips);
      await tapKey(tester, OnboardingKeys.preferencesContinue);

      final saved = harness.settings.saved.single;
      expect(saved.notifications.studyRemindersEnabled, isTrue);
      expect(saved.preferredLocale, 'en');
      expect(
        harness.preferences.getBool(
          OnboardingPreferencesController.personalizedTipsKey,
        ),
        isTrue,
      );
      expect(harness.location, '/home');
    });

    testWidgets('a failed server write is reported and Skip still works', (
      tester,
    ) async {
      final harness = await _pumpPreferences(
        tester,
        arrange: (h) => h.settings.saveError = StateError('offline'),
      );

      await tapKey(tester, OnboardingKeys.preferencesContinue);

      expect(find.text(_en.prefsServerFailed), findsOneWidget);
      expect(harness.location, '/onboarding/preferences');

      await tapKey(tester, OnboardingKeys.preferencesSkip);
      expect(harness.location, '/home');
    });

    testWidgets('system back skips instead of leaving the flow undone', (
      tester,
    ) async {
      final harness = await _pumpPreferences(tester);

      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();

      expect(harness.location, '/home');
      expect(harness.flow.preferencesPending, isFalse);
    });

    testWidgets('language row opens the chooser and returns translated', (
      tester,
    ) async {
      final harness = await _pumpPreferences(tester);

      await tapKey(tester, OnboardingKeys.preferencesLanguage);
      expect(currentUri(harness).path, '/language');

      await tapKey(tester, OnboardingKeys.languageOption('es'));
      await tapKey(tester, OnboardingKeys.languageApply);
      await tapKey(tester, OnboardingKeys.back);

      expect(currentUri(harness).path, '/onboarding/preferences');
      expect(find.text(const OnboardingStrings('es').prefsTitle), findsOne);
    });

    testWidgets('a new account resumes its deep link after Skip', (
      tester,
    ) async {
      usePhoneSurface(tester);
      final harness = await pumpOnboarding(
        tester,
        initialLocation: '/create-account?from=%2Fcourses%2F7',
      );

      await tapKey(tester, OnboardingKeys.createSubmit);
      expect(harness.location, '/onboarding/preferences?from=%2Fcourses%2F7');

      await tapKey(tester, OnboardingKeys.preferencesSkip);
      expect(harness.location, '/courses/7');
      expect(find.text('Course 7'), findsOneWidget);
    });

    testWidgets('signed-out students cannot open preferences', (tester) async {
      usePhoneSurface(tester);
      final harness = await pumpOnboarding(
        tester,
        initialLocation: '/onboarding/preferences',
      );

      expect(harness.location, '/sign-in');
    });
  });

  group('0.6 Reset Password', () {
    testWidgets('opens hosted recovery with the typed address', (tester) async {
      usePhoneSurface(tester);
      final harness = await pumpOnboarding(
        tester,
        initialLocation: '/reset-password',
      );

      expect(find.byType(TextField), findsOneWidget);
      await tester.enterText(
        find.byKey(OnboardingKeys.resetEmail),
        'student@example.edu',
      );
      await tapKey(tester, OnboardingKeys.resetSubmit);

      final call = harness.auth.calls.single;
      expect(call.loginHint, 'student@example.edu');
      expect(call.prompt, HostedIdentityPrompt.selectAccount);
      expect(harness.location, '/home');
    });

    testWidgets('closing the hosted page shows generic feedback', (
      tester,
    ) async {
      usePhoneSurface(tester);
      final harness = await pumpOnboarding(
        tester,
        initialLocation: '/reset-password',
        arrange: (h) => h.auth.error = const HostedFlowCancelledException(),
      );

      await tapKey(tester, OnboardingKeys.resetSubmit);

      expect(find.text(_en.resetGenericFeedback), findsOneWidget);
      expect(harness.location, '/reset-password');
    });

    testWidgets('a provider failure is reported', (tester) async {
      usePhoneSurface(tester);
      await pumpOnboarding(
        tester,
        initialLocation: '/reset-password',
        arrange: (h) => h.auth.error = StateError('provider error'),
      );

      await tapKey(tester, OnboardingKeys.resetSubmit);

      expect(find.text(_en.resetFailed), findsOneWidget);
    });
  });
}

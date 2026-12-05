import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:red_hawks_mobile/features/authentication/presentation/choose_language_screen.dart';
import 'package:red_hawks_mobile/features/authentication/presentation/l10n/onboarding_strings.dart';
import 'package:red_hawks_mobile/features/authentication/presentation/onboarding_keys.dart';

import '../support/onboarding_harness.dart';

const _en = OnboardingStrings('en');
const _es = OnboardingStrings('es');

Future<void> _applyLanguage(WidgetTester tester, String code) async {
  await tapKey(tester, OnboardingKeys.languageOption(code));
  await tapKey(tester, OnboardingKeys.languageApply);
}

void main() {
  testWidgets('Welcome controls reach their destinations', (tester) async {
    usePhoneSurface(tester);
    final harness = await pumpOnboarding(tester);
    expect(harness.location, '/welcome');
    expect(find.text(_en.getStarted), findsOneWidget);

    await tapKey(tester, OnboardingKeys.welcomeGetStarted);
    expect(harness.location, '/create-account');

    harness.router.go('/welcome');
    await tester.pumpAndSettle();
    await tapKey(tester, OnboardingKeys.welcomeSignIn);
    expect(harness.location, '/sign-in');
  });

  testWidgets('language pill and link open the chooser and return', (
    tester,
  ) async {
    usePhoneSurface(tester);
    final harness = await pumpOnboarding(tester);

    for (final key in <Key>[
      OnboardingKeys.welcomeLanguagePill,
      OnboardingKeys.welcomeChooseLanguage,
    ]) {
      await tapKey(tester, key);
      expect(currentUri(harness).path, '/language');
      expect(currentUri(harness).queryParameters['from'], '/welcome');

      await tapKey(tester, OnboardingKeys.back);
      expect(harness.location, '/welcome');
    }
  });

  testWidgets('applied language persists and Welcome is translated', (
    tester,
  ) async {
    usePhoneSurface(tester);
    final harness = await pumpOnboarding(tester);

    await tapKey(tester, OnboardingKeys.welcomeChooseLanguage);
    await _applyLanguage(tester, 'es');

    expect(find.text(_es.languageApplied), findsOneWidget);
    expect(harness.preferences.getString('appearance.locale'), 'es');

    await tapKey(tester, OnboardingKeys.back);
    expect(harness.location, '/welcome');
    expect(find.text(_es.getStarted), findsOneWidget);
  });

  testWidgets('choosing a language without applying changes nothing', (
    tester,
  ) async {
    usePhoneSurface(tester);
    await pumpOnboarding(tester, initialLocation: '/language');

    await tapKey(tester, OnboardingKeys.languageOption('es'));
    await tapKey(tester, OnboardingKeys.back);

    expect(find.text(_en.getStarted), findsOneWidget);
  });

  testWidgets('Arabic switches the layout to right-to-left', (tester) async {
    usePhoneSurface(tester);
    await pumpOnboarding(tester, initialLocation: '/language');

    await _applyLanguage(tester, 'ar');

    final context = tester.element(find.byType(ChooseLanguageScreen));
    expect(Directionality.of(context), TextDirection.rtl);
    expect(find.text(const OnboardingStrings('ar').languageApplied), findsOne);
  });

  testWidgets('an unsafe entry point falls back to Welcome', (tester) async {
    usePhoneSurface(tester);
    final harness = await pumpOnboarding(
      tester,
      initialLocation: '/language?from=https%3A%2F%2Fevil.example',
    );

    await tapKey(tester, OnboardingKeys.back);

    expect(harness.location, '/welcome');
  });

  testWidgets('system back on the chooser returns to its entry point', (
    tester,
  ) async {
    usePhoneSurface(tester);
    final harness = await pumpOnboarding(
      tester,
      initialLocation: '/language?from=%2Fsign-in',
    );

    final handled = await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();

    expect(handled, isTrue);
    expect(harness.location, '/sign-in');
  });
}

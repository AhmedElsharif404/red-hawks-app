import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:red_hawks_mobile/core/network/api_exception.dart';
import 'package:red_hawks_mobile/features/authentication/data/authentication_repository.dart';
import 'package:red_hawks_mobile/features/authentication/presentation/l10n/onboarding_strings.dart';
import 'package:red_hawks_mobile/features/authentication/presentation/onboarding_keys.dart';
import 'package:red_hawks_mobile/shared/domain/models.dart';

import '../support/onboarding_harness.dart';

const _en = OnboardingStrings('en');

ButtonStyleButton _button(WidgetTester tester, Key key) =>
    tester.widget<ButtonStyleButton>(find.byKey(key));

void main() {
  testWidgets('college and Google each start one hosted sign-in', (
    tester,
  ) async {
    usePhoneSurface(tester);
    final harness = await pumpOnboarding(tester, initialLocation: '/sign-in');

    expect(find.byType(TextField), findsNothing);
    await tapKey(tester, OnboardingKeys.signInGoogle);

    expect(harness.auth.calls.single.preferGoogle, isTrue);
    expect(
      harness.auth.calls.single.prompt,
      HostedIdentityPrompt.selectAccount,
    );
    expect(harness.location, '/home');
  });

  testWidgets('pending sign-in disables both providers and ignores repeats', (
    tester,
  ) async {
    usePhoneSurface(tester);
    final harness = await pumpOnboarding(
      tester,
      initialLocation: '/sign-in',
      arrange: (h) => h.auth.hold = Completer<AuthSession>(),
    );

    final college = find.byKey(OnboardingKeys.signInCollege);
    await tester.tap(college);
    await tester.tap(college, warnIfMissed: false);
    await tester.pump();

    expect(harness.auth.calls, hasLength(1));
    expect(_button(tester, OnboardingKeys.signInCollege).onPressed, isNull);
    expect(_button(tester, OnboardingKeys.signInGoogle).onPressed, isNull);
    expect(find.text(_en.securePageBusy), findsOneWidget);

    await tester.tap(
      find.byKey(OnboardingKeys.signInGoogle),
      warnIfMissed: false,
    );
    await tester.pump();
    expect(harness.auth.calls, hasLength(1));

    harness.auth.hold!.complete(testSession);
    await tester.pumpAndSettle();
    expect(harness.location, '/home');
  });

  testWidgets('cancel keeps the student on sign-in with buttons enabled', (
    tester,
  ) async {
    usePhoneSurface(tester);
    final harness = await pumpOnboarding(
      tester,
      initialLocation: '/sign-in',
      arrange: (h) => h.auth.error = const HostedFlowCancelledException(),
    );

    await tapKey(tester, OnboardingKeys.signInCollege);

    expect(find.text(_en.signInCancelled), findsOneWidget);
    expect(harness.location, '/sign-in');
    expect(_button(tester, OnboardingKeys.signInCollege).onPressed, isNotNull);
  });

  testWidgets('failure offers a retry of the same provider', (tester) async {
    usePhoneSurface(tester);
    final harness = await pumpOnboarding(
      tester,
      initialLocation: '/sign-in',
      arrange: (h) => h.auth.error = StateError('provider error'),
    );

    await tapKey(tester, OnboardingKeys.signInGoogle);
    expect(find.text(_en.signInFailed), findsOneWidget);

    harness.auth.error = null;
    await tapKey(tester, OnboardingKeys.statusAction);

    expect(harness.auth.calls.map((c) => c.preferGoogle), <bool>[true, true]);
    expect(harness.location, '/home');
  });

  testWidgets('bootstrap API failure reports the service as unavailable', (
    tester,
  ) async {
    usePhoneSurface(tester);
    final harness = await pumpOnboarding(
      tester,
      initialLocation: '/sign-in',
      arrange: (h) => h.auth.error = const ApiException(
        code: 'UNAVAILABLE',
        message: 'unavailable',
        statusCode: 503,
      ),
    );

    await tapKey(tester, OnboardingKeys.signInCollege);

    expect(find.text(_en.serviceUnavailable), findsOneWidget);
    expect(harness.location, '/sign-in');
  });

  testWidgets('a protected deep link survives sign-in', (tester) async {
    usePhoneSurface(tester);
    final harness = await pumpOnboarding(
      tester,
      initialLocation: '/courses/42',
    );
    expect(harness.location, '/sign-in?from=%2Fcourses%2F42');

    await tapKey(tester, OnboardingKeys.signInCollege);

    expect(harness.location, '/courses/42');
    expect(find.text('Course 42'), findsOneWidget);
  });

  testWidgets('an external return location falls back to Home', (tester) async {
    usePhoneSurface(tester);
    final harness = await pumpOnboarding(
      tester,
      initialLocation: '/sign-in?from=https%3A%2F%2Fevil.example%2Fhome',
    );

    await tapKey(tester, OnboardingKeys.signInCollege);

    expect(harness.location, '/home');
  });

  testWidgets('forgot password opens recovery and back returns', (
    tester,
  ) async {
    usePhoneSurface(tester);
    final harness = await pumpOnboarding(tester, initialLocation: '/sign-in');

    await tapKey(tester, OnboardingKeys.signInForgotPassword);
    expect(harness.location, '/reset-password');

    await tapKey(tester, OnboardingKeys.resetReturnToSignIn);
    expect(harness.location, '/sign-in');
  });

  testWidgets('Create Account link and back reach their screens', (
    tester,
  ) async {
    usePhoneSurface(tester);
    final harness = await pumpOnboarding(tester, initialLocation: '/sign-in');

    await tapKey(tester, OnboardingKeys.signInCreateAccount);
    expect(currentUri(harness).path, '/create-account');

    await tapKey(tester, OnboardingKeys.back);
    expect(harness.location, '/welcome');
  });
}

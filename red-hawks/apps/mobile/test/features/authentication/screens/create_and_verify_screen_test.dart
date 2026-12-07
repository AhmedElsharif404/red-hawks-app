import 'package:flutter_test/flutter_test.dart';
import 'package:red_hawks_mobile/features/authentication/data/authentication_repository.dart';
import 'package:red_hawks_mobile/features/authentication/data/hosted_identity_service.dart';
import 'package:red_hawks_mobile/features/authentication/presentation/l10n/onboarding_strings.dart';
import 'package:red_hawks_mobile/features/authentication/presentation/onboarding_keys.dart';

import '../support/onboarding_harness.dart';

const _en = OnboardingStrings('en');
const _email = 'student@example.edu';
const _allCapabilities = IdentityCapabilities(
  hostedRegistration: true,
  verificationResend: true,
  pendingEmailChange: true,
);

void _rememberEmail(OnboardingHarness harness) =>
    harness.flowController.rememberEmail(_email);

void main() {
  group('0.2 Create Account', () {
    testWidgets('uses hosted prompt=create and opens preferences', (
      tester,
    ) async {
      usePhoneSurface(tester);
      final harness = await pumpOnboarding(
        tester,
        initialLocation: '/create-account',
      );

      await tester.enterText(find.byKey(OnboardingKeys.createEmail), _email);
      await tapKey(tester, OnboardingKeys.createSubmit);

      final call = harness.auth.calls.single;
      expect(call.prompt, HostedIdentityPrompt.create);
      expect(call.preferGoogle, isFalse);
      expect(call.loginHint, _email);
      expect(harness.location, '/onboarding/preferences');
      expect(
        find.byKey(OnboardingKeys.preferencesVerifiedBanner),
        findsOneWidget,
      );
    });

    testWidgets('closing the hosted page waits on verification', (
      tester,
    ) async {
      usePhoneSurface(tester);
      final harness = await pumpOnboarding(
        tester,
        initialLocation: '/create-account',
        arrange: (h) => h.auth.error = const HostedFlowCancelledException(),
      );

      await tester.enterText(find.byKey(OnboardingKeys.createEmail), _email);
      await tapKey(tester, OnboardingKeys.createSubmit);

      expect(harness.location, '/verify-email');
      expect(find.textContaining(_email), findsOneWidget);
    });

    testWidgets('an invalid address blocks the hosted page', (tester) async {
      usePhoneSurface(tester);
      final harness = await pumpOnboarding(
        tester,
        initialLocation: '/create-account',
      );

      await tester.enterText(
        find.byKey(OnboardingKeys.createEmail),
        'not-an-email',
      );
      await tapKey(tester, OnboardingKeys.createSubmit);

      expect(find.text(_en.emailInvalid), findsOneWidget);
      expect(harness.auth.calls, isEmpty);
    });

    testWidgets('failure keeps the typed address for a retry', (tester) async {
      usePhoneSurface(tester);
      final harness = await pumpOnboarding(
        tester,
        initialLocation: '/create-account',
        arrange: (h) => h.auth.error = StateError('provider error'),
      );

      await tester.enterText(find.byKey(OnboardingKeys.createEmail), _email);
      await tapKey(tester, OnboardingKeys.createSubmit);

      expect(find.text(_en.createFailed), findsOneWidget);
      expect(find.text(_email), findsOneWidget);
      expect(harness.location, '/create-account');
    });

    testWidgets('unsupported registration shows a safe Sign In path', (
      tester,
    ) async {
      usePhoneSurface(tester);
      final harness = await pumpOnboarding(
        tester,
        initialLocation: '/create-account',
        arrange: (h) =>
            h.identity.capabilitiesValue = const IdentityCapabilities.none(),
      );

      expect(find.text(_en.createUnavailableTitle), findsOneWidget);
      expect(find.byKey(OnboardingKeys.createSubmit), findsNothing);

      await tapKey(tester, OnboardingKeys.createUnavailableSignIn);
      expect(currentUri(harness).path, '/sign-in');
    });

    testWidgets('a failed capability check can be retried', (tester) async {
      usePhoneSurface(tester);
      final harness = await pumpOnboarding(
        tester,
        initialLocation: '/create-account',
        arrange: (h) => h.identity.capabilitiesError = StateError('offline'),
      );

      expect(find.text(_en.capabilityCheckFailed), findsOneWidget);

      harness.identity.capabilitiesError = null;
      await tapKey(tester, OnboardingKeys.createRetryCapabilities);

      expect(find.byKey(OnboardingKeys.createSubmit), findsOneWidget);
    });

    testWidgets('Sign In link and back reach their screens', (tester) async {
      usePhoneSurface(tester);
      final harness = await pumpOnboarding(
        tester,
        initialLocation: '/create-account',
      );

      await tapKey(tester, OnboardingKeys.createSignIn);
      expect(currentUri(harness).path, '/sign-in');

      harness.router.go('/create-account');
      await tester.pumpAndSettle();
      await tapKey(tester, OnboardingKeys.back);
      expect(harness.location, '/welcome');
    });
  });

  group('0.3 Verify Email', () {
    testWidgets('closing the hosted page reports not yet verified', (
      tester,
    ) async {
      usePhoneSurface(tester);
      final harness = await pumpOnboarding(
        tester,
        initialLocation: '/verify-email',
        arrange: (h) {
          _rememberEmail(h);
          h.auth.error = const HostedFlowCancelledException();
        },
      );

      await tapKey(tester, OnboardingKeys.verifyContinue);

      expect(harness.auth.calls.single.loginHint, _email);
      expect(find.text(_en.verifyNotYet), findsOneWidget);
      expect(harness.location, '/verify-email');
    });

    testWidgets('a provider session opens optional preferences', (
      tester,
    ) async {
      usePhoneSurface(tester);
      final harness = await pumpOnboarding(
        tester,
        initialLocation: '/verify-email',
        arrange: _rememberEmail,
      );

      await tapKey(tester, OnboardingKeys.verifyContinue);

      expect(harness.location, '/onboarding/preferences');
    });

    testWidgets('unsupported resend offers the hosted sign-up page', (
      tester,
    ) async {
      usePhoneSurface(tester);
      final harness = await pumpOnboarding(
        tester,
        initialLocation: '/verify-email',
        arrange: _rememberEmail,
      );

      await tapKey(tester, OnboardingKeys.verifyResend);

      expect(find.text(_en.resendHostedInfo), findsOneWidget);
      expect(harness.identity.resent, isEmpty);
      expect(harness.flow.resendConfirmedAt, isNull);

      await tapKey(tester, OnboardingKeys.statusAction);
      expect(harness.auth.calls.single.prompt, HostedIdentityPrompt.create);
      expect(harness.location, '/onboarding/preferences');
    });

    testWidgets('a confirmed resend opens 0.3.1 with a cooldown', (
      tester,
    ) async {
      usePhoneSurface(tester);
      final harness = await pumpOnboarding(
        tester,
        initialLocation: '/verify-email',
        arrange: (h) {
          _rememberEmail(h);
          h.identity.capabilitiesValue = _allCapabilities;
        },
      );

      await tapKey(tester, OnboardingKeys.verifyResend);

      expect(harness.identity.resent, <String>[_email]);
      expect(harness.location, '/verify-email/resent');
      expect(find.text(_en.resendCooldown(60)), findsOneWidget);
      expect(find.textContaining(_email), findsOneWidget);

      harness.clock.now = harness.clock.now.add(const Duration(seconds: 60));
      await tester.pump(const Duration(seconds: 1));
      expect(find.text(_en.resendReady), findsOneWidget);

      await tapKey(tester, OnboardingKeys.resentBackToVerification);
      expect(harness.location, '/verify-email');
    });

    testWidgets('resend is disabled during the cooldown', (tester) async {
      usePhoneSurface(tester);
      final harness = await pumpOnboarding(
        tester,
        initialLocation: '/verify-email',
        arrange: (h) {
          _rememberEmail(h);
          h.identity.capabilitiesValue = _allCapabilities;
        },
      );
      await harness.flowController.resendVerification();
      await tester.pump();

      expect(find.byKey(OnboardingKeys.verifyCooldown), findsOneWidget);
      await tester.tap(
        find.byKey(OnboardingKeys.verifyResend),
        warnIfMissed: false,
      );
      await tester.pump();
      expect(harness.identity.resent, hasLength(1));
    });

    testWidgets('a rejected resend is reported', (tester) async {
      usePhoneSurface(tester);
      await pumpOnboarding(
        tester,
        initialLocation: '/verify-email',
        arrange: (h) {
          _rememberEmail(h);
          h.identity
            ..capabilitiesValue = _allCapabilities
            ..failResend = true;
        },
      );

      await tapKey(tester, OnboardingKeys.verifyResend);

      expect(find.text(_en.resendFailed), findsOneWidget);
    });

    testWidgets('0.3.1 opened directly claims no resend', (tester) async {
      usePhoneSurface(tester);
      final harness = await pumpOnboarding(
        tester,
        initialLocation: '/verify-email/resent',
      );

      expect(find.text(_en.resentNotConfirmed), findsOneWidget);
      expect(find.byKey(OnboardingKeys.resentCooldown), findsNothing);

      await tapKey(tester, OnboardingKeys.resentSignIn);
      expect(harness.location, '/sign-in');
    });
  });

  group('0.4 Change Email', () {
    testWidgets('restarts hosted sign-up with the corrected address', (
      tester,
    ) async {
      usePhoneSurface(tester);
      final harness = await pumpOnboarding(
        tester,
        initialLocation: '/verify-email',
        arrange: _rememberEmail,
      );

      await tapKey(tester, OnboardingKeys.verifyChangeEmail);
      expect(harness.location, '/verify-email/change');
      expect(find.text(_en.continueWithNewEmail), findsOneWidget);

      await tester.enterText(
        find.byKey(OnboardingKeys.changeEmailField),
        'new@example.edu',
      );
      await tapKey(tester, OnboardingKeys.changeEmailSubmit);

      expect(harness.auth.calls.single.prompt, HostedIdentityPrompt.create);
      expect(harness.auth.calls.single.loginHint, 'new@example.edu');
      expect(harness.flow.pendingEmail, 'new@example.edu');
      expect(harness.location, '/onboarding/preferences');
    });

    testWidgets('cancelled hosted page returns to 0.3 with the new address', (
      tester,
    ) async {
      usePhoneSurface(tester);
      final harness = await pumpOnboarding(
        tester,
        initialLocation: '/verify-email',
        arrange: (h) {
          _rememberEmail(h);
          h.auth.error = const HostedFlowCancelledException();
        },
      );

      await tapKey(tester, OnboardingKeys.verifyChangeEmail);
      await tester.enterText(
        find.byKey(OnboardingKeys.changeEmailField),
        'new@example.edu',
      );
      await tapKey(tester, OnboardingKeys.changeEmailSubmit);

      expect(harness.location, '/verify-email');
      expect(find.textContaining('new@example.edu'), findsOneWidget);
    });

    testWidgets('uses a provider email change when one is offered', (
      tester,
    ) async {
      usePhoneSurface(tester);
      final harness = await pumpOnboarding(
        tester,
        initialLocation: '/verify-email',
        arrange: (h) {
          _rememberEmail(h);
          h.identity.capabilitiesValue = _allCapabilities;
        },
      );

      await tapKey(tester, OnboardingKeys.verifyChangeEmail);
      expect(find.text(_en.sendVerificationLink), findsOneWidget);
      await tester.enterText(
        find.byKey(OnboardingKeys.changeEmailField),
        'new@example.edu',
      );
      await tapKey(tester, OnboardingKeys.changeEmailSubmit);

      expect(harness.identity.changed, <String>['new@example.edu']);
      expect(harness.auth.calls, isEmpty);
      expect(find.text(_en.changeSent), findsOneWidget);
      expect(harness.location, '/verify-email');
    });

    testWidgets('requires a valid address and Cancel goes back', (
      tester,
    ) async {
      usePhoneSurface(tester);
      final harness = await pumpOnboarding(
        tester,
        initialLocation: '/verify-email',
        arrange: _rememberEmail,
      );
      await tapKey(tester, OnboardingKeys.verifyChangeEmail);

      await tapKey(tester, OnboardingKeys.changeEmailSubmit);
      expect(find.text(_en.emailRequired), findsOneWidget);
      expect(harness.auth.calls, isEmpty);

      await tapKey(tester, OnboardingKeys.changeEmailCancel);
      expect(harness.location, '/verify-email');
    });
  });
}

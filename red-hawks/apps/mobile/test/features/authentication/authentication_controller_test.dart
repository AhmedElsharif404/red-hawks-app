import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:red_hawks_mobile/core/network/api_exception.dart';
import 'package:red_hawks_mobile/features/authentication/application/authentication_controller.dart';
import 'package:red_hawks_mobile/features/authentication/application/hosted_auth.dart';
import 'package:red_hawks_mobile/features/authentication/application/onboarding_flow_controller.dart';
import 'package:red_hawks_mobile/features/authentication/data/authentication_repository.dart';
import 'package:red_hawks_mobile/features/authentication/data/hosted_identity_service.dart';
import 'package:red_hawks_mobile/shared/domain/models.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/onboarding_harness.dart';

void main() {
  late FakeAuthenticationRepository auth;
  late FakeHostedIdentityService identity;
  late ProviderContainer container;

  setUp(() async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    auth = FakeAuthenticationRepository();
    identity = FakeHostedIdentityService();
    container = createTestContainer(
      preferences: await SharedPreferences.getInstance(),
      auth: auth,
      identity: identity,
    );
    await container.read(authenticationControllerProvider.future);
  });

  AuthenticationController controller() =>
      container.read(authenticationControllerProvider.notifier);
  AuthSession? session() =>
      container.read(authenticationControllerProvider).value;

  test('runs one provider flow at a time and ignores repeated taps', () async {
    final pending = Completer<AuthSession>();
    auth.hold = pending;

    final first = controller().signIn(preferGoogle: false);
    expect(
      container.read(hostedAuthActivityProvider),
      HostedAuthActivity.college,
    );
    expect(
      await controller().signIn(preferGoogle: true),
      HostedAuthOutcome.alreadyInProgress,
    );
    expect(await controller().register(), HostedAuthOutcome.alreadyInProgress);
    expect(auth.calls, hasLength(1));
    expect(container.read(authenticationControllerProvider).isLoading, isFalse);

    pending.complete(testSession);
    expect(await first, HostedAuthOutcome.completed);
    expect(session(), testSession);
    expect(container.read(hostedAuthActivityProvider), isNull);
  });

  test('a cancelled provider page leaves the student signed out', () async {
    auth.error = const HostedFlowCancelledException();

    expect(
      await controller().signIn(preferGoogle: true),
      HostedAuthOutcome.cancelled,
    );
    expect(session(), isNull);
    expect(container.read(hostedAuthActivityProvider), isNull);
  });

  test('bootstrap failure keeps the existing signed-out behavior', () async {
    auth.error = const ApiException(code: 'NETWORK_UNAVAILABLE', message: 'x');

    expect(
      await controller().signIn(preferGoogle: false),
      HostedAuthOutcome.serviceUnavailable,
    );
    expect(session(), isNull);
  });

  test('unexpected provider errors are reported as failures', () async {
    auth.error = StateError('no usable session');

    expect(
      await controller().signIn(preferGoogle: false),
      HostedAuthOutcome.failed,
    );
    expect(session(), isNull);
  });

  test('registration is unavailable unless the provider offers it', () async {
    identity.capabilitiesValue = const IdentityCapabilities.none();

    expect(
      await controller().register(loginHint: 'student@example.edu'),
      HostedAuthOutcome.unavailable,
    );
    expect(auth.calls, isEmpty);
  });

  test('registration uses prompt=create and marks the account ready', () async {
    expect(
      await controller().register(loginHint: 'student@example.edu'),
      HostedAuthOutcome.completed,
    );

    expect(auth.calls.single.prompt, HostedIdentityPrompt.create);
    expect(auth.calls.single.loginHint, 'student@example.edu');
    final flow = container.read(onboardingFlowProvider);
    expect(flow.preferencesPending, isTrue);
    expect(flow.verifiedByProvider, isTrue);
    expect(session(), testSession);
  });

  test('plain sign-in does not start onboarding preferences', () async {
    await controller().signIn(preferGoogle: false);

    expect(container.read(onboardingFlowProvider).preferencesPending, isFalse);
  });

  test('recovery opens hosted sign-in with the login hint', () async {
    await controller().recoverAccount(loginHint: 'student@example.edu');

    expect(auth.calls.single.prompt, HostedIdentityPrompt.selectAccount);
    expect(auth.calls.single.loginHint, 'student@example.edu');
    expect(container.read(onboardingFlowProvider).preferencesPending, isFalse);
  });

  test('signing out clears in-memory onboarding progress', () async {
    container
        .read(onboardingFlowProvider.notifier)
        .rememberEmail('student@example.edu');
    await controller().register(loginHint: 'student@example.edu');
    expect(container.read(onboardingFlowProvider).pendingEmail, isNotNull);

    await controller().signOut();

    final flow = container.read(onboardingFlowProvider);
    expect(flow.pendingEmail, isNull);
    expect(flow.preferencesPending, isFalse);
    expect(auth.signOutCalls, 1);
  });
}

import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/auth/token_manager.dart';
import '../../../core/network/api_exception.dart';
import '../../../shared/domain/models.dart';
import '../data/authentication_repository.dart';
import '../data/hosted_identity_service.dart';
import 'hosted_auth.dart';
import 'onboarding_flow_controller.dart';

final authenticationControllerProvider =
    AsyncNotifierProvider<AuthenticationController, AuthSession?>(
      AuthenticationController.new,
    );

class _HostedActionUnavailable implements Exception {
  const _HostedActionUnavailable();
}

/// Hosted flows skip AsyncLoading so the router never bounces to splash.
class AuthenticationController extends AsyncNotifier<AuthSession?> {
  @override
  FutureOr<AuthSession?> build() {
    final manager = ref.watch(tokenManagerProvider);
    final subscription = manager.sessionChanges.listen((active) {
      if (active) return;
      state = const AsyncData<AuthSession?>(null);
      ref.read(onboardingFlowProvider.notifier).reset();
    });
    ref.onDispose(subscription.cancel);
    return ref.watch(authenticationRepositoryProvider).restore();
  }

  Future<HostedAuthOutcome> signIn({
    required bool preferGoogle,
    String? loginHint,
  }) => _runHosted(
    preferGoogle ? HostedAuthActivity.google : HostedAuthActivity.college,
    () => ref
        .read(authenticationRepositoryProvider)
        .signIn(preferGoogle: preferGoogle, loginHint: loginHint),
  );

  Future<HostedAuthOutcome> register({String? loginHint}) => _runHosted(
    HostedAuthActivity.registration,
    () async {
      final capabilities = await ref.read(identityCapabilitiesProvider.future);
      if (!capabilities.hostedRegistration) {
        throw const _HostedActionUnavailable();
      }
      return ref
          .read(authenticationRepositoryProvider)
          .signIn(
            preferGoogle: false,
            prompt: HostedIdentityPrompt.create,
            loginHint: loginHint,
          );
    },
    newAccount: true,
  );

  /// Completes only when the provider issues a session for a verified account.
  Future<HostedAuthOutcome> continueVerification({String? loginHint}) =>
      _runHosted(
        HostedAuthActivity.verification,
        () => ref
            .read(authenticationRepositoryProvider)
            .signIn(preferGoogle: false, loginHint: loginHint),
        newAccount: true,
      );

  /// Opens the hosted sign-in page, whose recovery option resets the password.
  Future<HostedAuthOutcome> recoverAccount({String? loginHint}) => _runHosted(
    HostedAuthActivity.recovery,
    () => ref
        .read(authenticationRepositoryProvider)
        .signIn(preferGoogle: false, loginHint: loginHint),
  );

  Future<void> signOut() async {
    state = const AsyncLoading<AuthSession?>();
    try {
      await ref.read(authenticationRepositoryProvider).signOut();
      state = const AsyncData<AuthSession?>(null);
      ref.read(onboardingFlowProvider.notifier).reset();
    } on Object catch (error, stackTrace) {
      state = AsyncError<AuthSession?>(error, stackTrace);
    }
  }

  Future<HostedAuthOutcome> _runHosted(
    HostedAuthActivity activity,
    Future<AuthSession> Function() launch, {
    bool newAccount = false,
  }) async {
    final activityController = ref.read(hostedAuthActivityProvider.notifier);
    if (!activityController.tryStart(activity)) {
      return HostedAuthOutcome.alreadyInProgress;
    }
    try {
      final session = await launch();
      if (newAccount) {
        ref.read(onboardingFlowProvider.notifier).markAccountReady();
      }
      state = AsyncData<AuthSession?>(session);
      return HostedAuthOutcome.completed;
    } on HostedFlowCancelledException {
      return HostedAuthOutcome.cancelled;
    } on _HostedActionUnavailable {
      return HostedAuthOutcome.unavailable;
    } on ApiException {
      return HostedAuthOutcome.serviceUnavailable;
    } on Object {
      return HostedAuthOutcome.failed;
    } finally {
      activityController.finish();
    }
  }
}

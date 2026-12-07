import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/hosted_identity_service.dart';

final onboardingClockProvider = Provider<DateTime Function()>(
  (ref) => DateTime.now,
);

final onboardingFlowProvider =
    NotifierProvider<OnboardingFlowController, OnboardingFlowState>(
      OnboardingFlowController.new,
    );

enum VerificationActionResult {
  confirmed,
  unavailable,
  failed,
  coolingDown,
  missingEmail,
  alreadyInProgress,
}

/// Non-secret onboarding progress: a typed address, timestamps and flags only.
@immutable
class OnboardingFlowState {
  const OnboardingFlowState({
    this.pendingEmail,
    this.preferencesPending = false,
    this.verifiedByProvider = false,
    this.actionInFlight = false,
    this.resendConfirmedAt,
    this.resendAvailableAt,
  });

  final String? pendingEmail;
  final bool preferencesPending;
  final bool verifiedByProvider;
  final bool actionInFlight;
  final DateTime? resendConfirmedAt;
  final DateTime? resendAvailableAt;

  bool canResendAt(DateTime now) =>
      resendAvailableAt == null || !now.isBefore(resendAvailableAt!);

  int resendSecondsRemaining(DateTime now) {
    final availableAt = resendAvailableAt;
    if (availableAt == null || !now.isBefore(availableAt)) return 0;
    final millis = availableAt.difference(now).inMilliseconds;
    return (millis / 1000).ceil();
  }

  OnboardingFlowState copyWith({
    String? pendingEmail,
    bool clearPendingEmail = false,
    bool? preferencesPending,
    bool? verifiedByProvider,
    bool? actionInFlight,
    DateTime? resendConfirmedAt,
    DateTime? resendAvailableAt,
    bool clearResend = false,
  }) => OnboardingFlowState(
    pendingEmail: clearPendingEmail ? null : pendingEmail ?? this.pendingEmail,
    preferencesPending: preferencesPending ?? this.preferencesPending,
    verifiedByProvider: verifiedByProvider ?? this.verifiedByProvider,
    actionInFlight: actionInFlight ?? this.actionInFlight,
    resendConfirmedAt: clearResend
        ? null
        : resendConfirmedAt ?? this.resendConfirmedAt,
    resendAvailableAt: clearResend
        ? null
        : resendAvailableAt ?? this.resendAvailableAt,
  );
}

class OnboardingFlowController extends Notifier<OnboardingFlowState> {
  static const resendCooldown = Duration(seconds: 60);

  @override
  OnboardingFlowState build() => const OnboardingFlowState();

  void reset() => state = const OnboardingFlowState();

  DateTime _now() => ref.read(onboardingClockProvider)();

  void rememberEmail(String? email) {
    final trimmed = email?.trim();
    if (trimmed == null || trimmed.isEmpty) {
      state = state.copyWith(clearPendingEmail: true);
    } else if (trimmed != state.pendingEmail) {
      state = state.copyWith(pendingEmail: trimmed, clearResend: true);
    }
  }

  /// Called only after the provider returned a session for a new account.
  void markAccountReady() => state = state.copyWith(
    preferencesPending: true,
    verifiedByProvider: true,
  );

  void completePreferences() =>
      state = state.copyWith(preferencesPending: false);

  Future<VerificationActionResult> resendVerification() =>
      _runVerificationAction((service, email) async {
        if (!state.canResendAt(_now())) {
          return VerificationActionResult.coolingDown;
        }
        final capabilities = await ref.read(
          identityCapabilitiesProvider.future,
        );
        if (!capabilities.verificationResend) {
          return VerificationActionResult.unavailable;
        }
        await service.resendVerification(email);
        final confirmedAt = _now();
        state = state.copyWith(
          resendConfirmedAt: confirmedAt,
          resendAvailableAt: confirmedAt.add(resendCooldown),
        );
        return VerificationActionResult.confirmed;
      });

  Future<VerificationActionResult> changePendingEmail(String newEmail) {
    final trimmed = newEmail.trim();
    return _runVerificationAction(email: trimmed, (service, email) async {
      final capabilities = await ref.read(identityCapabilitiesProvider.future);
      if (!capabilities.pendingEmailChange) {
        return VerificationActionResult.unavailable;
      }
      await service.changePendingEmail(email);
      state = state.copyWith(pendingEmail: email, clearResend: true);
      return VerificationActionResult.confirmed;
    });
  }

  Future<VerificationActionResult> _runVerificationAction(
    Future<VerificationActionResult> Function(
      HostedIdentityService service,
      String email,
    )
    action, {
    String? email,
  }) async {
    if (state.actionInFlight) return VerificationActionResult.alreadyInProgress;
    final target = email ?? state.pendingEmail;
    if (target == null || target.isEmpty) {
      return VerificationActionResult.missingEmail;
    }
    state = state.copyWith(actionInFlight: true);
    try {
      return await action(ref.read(hostedIdentityServiceProvider), target);
    } on Object {
      return VerificationActionResult.failed;
    } finally {
      if (ref.mounted) state = state.copyWith(actionInFlight: false);
    }
  }
}

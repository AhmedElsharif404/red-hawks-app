import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../application/authentication_controller.dart';
import '../application/hosted_auth.dart';
import '../application/onboarding_flow_controller.dart';
import 'l10n/onboarding_strings.dart';
import 'onboarding_keys.dart';
import 'onboarding_paths.dart';
import 'widgets/onboarding_layout.dart';
import 'widgets/resend_cooldown.dart';

/// Screen 0.3: advances only when the provider issues a verified session.
class VerifyEmailScreen extends ConsumerStatefulWidget {
  const VerifyEmailScreen({super.key});

  @override
  ConsumerState<VerifyEmailScreen> createState() => _VerifyEmailScreenState();
}

class _VerifyEmailScreenState extends ConsumerState<VerifyEmailScreen> {
  _VerifyStatus? _status;

  bool get _busy =>
      ref.read(hostedAuthActivityProvider) != null ||
      ref.read(onboardingFlowProvider).actionInFlight;

  Future<void> _continue() async {
    if (_busy) return;
    setState(() => _status = null);
    final email = ref.read(onboardingFlowProvider).pendingEmail;
    final outcome = await ref
        .read(authenticationControllerProvider.notifier)
        .continueVerification(loginHint: email);
    _handleHostedOutcome(outcome);
  }

  Future<void> _openHostedSignUp() async {
    if (_busy) return;
    setState(() => _status = null);
    final email = ref.read(onboardingFlowProvider).pendingEmail;
    final outcome = await ref
        .read(authenticationControllerProvider.notifier)
        .register(loginHint: email);
    _handleHostedOutcome(outcome);
  }

  void _handleHostedOutcome(HostedAuthOutcome outcome) {
    if (!mounted) return;
    switch (outcome) {
      case HostedAuthOutcome.completed:
        context.go(OnboardingPaths.preferences);
      case HostedAuthOutcome.cancelled:
        setState(() => _status = _VerifyStatus.notYet);
      case HostedAuthOutcome.serviceUnavailable:
        setState(() => _status = _VerifyStatus.serviceUnavailable);
      case HostedAuthOutcome.unavailable:
        setState(() => _status = _VerifyStatus.signUpUnavailable);
      case HostedAuthOutcome.failed:
        setState(() => _status = _VerifyStatus.failed);
      case HostedAuthOutcome.alreadyInProgress:
        break;
    }
  }

  Future<void> _resend() async {
    if (_busy) return;
    setState(() => _status = null);
    final result = await ref
        .read(onboardingFlowProvider.notifier)
        .resendVerification();
    if (!mounted) return;
    switch (result) {
      case VerificationActionResult.confirmed:
        await context.push(OnboardingPaths.verificationResent);
      case VerificationActionResult.unavailable:
        setState(() => _status = _VerifyStatus.resendHosted);
      case VerificationActionResult.failed:
        setState(() => _status = _VerifyStatus.resendFailed);
      case VerificationActionResult.missingEmail:
        await context.push(OnboardingPaths.changeEmail);
      case VerificationActionResult.coolingDown ||
          VerificationActionResult.alreadyInProgress:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final strings = OnboardingStrings.of(context);
    final flow = ref.watch(onboardingFlowProvider);
    final busy =
        ref.watch(hostedAuthActivityProvider) != null || flow.actionInFlight;
    final status = _status;
    return OnboardingScaffold(
      onBack: () => goBackOr(context, OnboardingPaths.createAccount),
      children: <Widget>[
        const SizedBox(height: 8),
        const MailStatusIcon(),
        const SizedBox(height: 16),
        OnboardingHeader(title: strings.verifyTitle, showLogo: false),
        const SizedBox(height: 12),
        Text(
          strings.verifyBody(flow.pendingEmail),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 24),
        FilledButton(
          key: OnboardingKeys.verifyContinue,
          onPressed: busy ? null : _continue,
          child: busy
              ? OnboardingProgressLabel(label: strings.securePageBusy)
              : Text(strings.continueAfterVerification),
        ),
        const SizedBox(height: 12),
        ResendCooldown(
          builder: (context, seconds) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              OnboardingTintButton(
                key: OnboardingKeys.verifyResend,
                label: strings.resendEmail,
                onPressed: busy || seconds > 0 ? null : _resend,
              ),
              if (seconds > 0)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    strings.resendCooldown(seconds),
                    key: OnboardingKeys.verifyCooldown,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
            ],
          ),
        ),
        OnboardingLink(
          key: OnboardingKeys.verifyChangeEmail,
          label: strings.changeEmailLink,
          onPressed: busy
              ? null
              : () => context.push(OnboardingPaths.changeEmail),
        ),
        if (status != null) ...<Widget>[
          const SizedBox(height: 8),
          switch (status) {
            _VerifyStatus.notYet => OnboardingStatusMessage(
              message: strings.verifyNotYet,
            ),
            _VerifyStatus.failed => OnboardingStatusMessage(
              message: strings.verifyFailed,
              tone: OnboardingTone.error,
              actionLabel: strings.tryAgain,
              onAction: busy ? null : _continue,
            ),
            _VerifyStatus.serviceUnavailable => OnboardingStatusMessage(
              message: strings.serviceUnavailable,
              tone: OnboardingTone.error,
              actionLabel: strings.tryAgain,
              onAction: busy ? null : _continue,
            ),
            _VerifyStatus.resendHosted => OnboardingStatusMessage(
              message: strings.resendHostedInfo,
              actionLabel: strings.openSecureSignUp,
              onAction: busy ? null : _openHostedSignUp,
            ),
            _VerifyStatus.signUpUnavailable => OnboardingStatusMessage(
              title: strings.createUnavailableTitle,
              message: strings.createUnavailableBody,
              actionLabel: strings.signInShort,
              onAction: () => context.go(OnboardingPaths.signIn),
            ),
            _VerifyStatus.resendFailed => OnboardingStatusMessage(
              message: strings.resendFailed,
              tone: OnboardingTone.error,
              actionLabel: strings.tryAgain,
              onAction: busy ? null : _resend,
            ),
          },
        ],
      ],
    );
  }
}

enum _VerifyStatus {
  notYet,
  failed,
  serviceUnavailable,
  resendHosted,
  signUpUnavailable,
  resendFailed,
}

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../application/authentication_controller.dart';
import '../application/hosted_auth.dart';
import '../application/onboarding_flow_controller.dart';
import '../data/hosted_identity_service.dart';
import 'l10n/onboarding_strings.dart';
import 'onboarding_keys.dart';
import 'onboarding_paths.dart';
import 'widgets/onboarding_layout.dart';

/// Screen 0.4: provider email change if offered, else hosted sign-up again.
class ChangeEmailScreen extends ConsumerStatefulWidget {
  const ChangeEmailScreen({super.key});

  @override
  ConsumerState<ChangeEmailScreen> createState() => _ChangeEmailScreenState();
}

class _ChangeEmailScreenState extends ConsumerState<ChangeEmailScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  (String, OnboardingTone)? _status;

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  bool get _directChange =>
      ref.read(identityCapabilitiesProvider).value?.pendingEmailChange ?? false;

  void _back() => goBackOr(context, OnboardingPaths.verifyEmail);

  Future<void> _submit() async {
    if (ref.read(hostedAuthActivityProvider) != null ||
        ref.read(onboardingFlowProvider).actionInFlight) {
      return;
    }
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() => _status = null);
    final email = _email.text.trim();
    if (_directChange) {
      final result = await ref
          .read(onboardingFlowProvider.notifier)
          .changePendingEmail(email);
      if (!mounted) return;
      final strings = OnboardingStrings.of(context);
      switch (result) {
        case VerificationActionResult.confirmed:
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(strings.changeSent)));
          _back();
        case VerificationActionResult.alreadyInProgress:
          break;
        case _:
          setState(
            () => _status = (strings.changeFailed, OnboardingTone.error),
          );
      }
      return;
    }

    ref.read(onboardingFlowProvider.notifier).rememberEmail(email);
    final outcome = await ref
        .read(authenticationControllerProvider.notifier)
        .register(loginHint: email);
    if (!mounted) return;
    final strings = OnboardingStrings.of(context);
    switch (outcome) {
      case HostedAuthOutcome.completed:
        context.go(OnboardingPaths.preferences);
      case HostedAuthOutcome.cancelled:
        _back();
      case HostedAuthOutcome.unavailable:
        setState(
          () => _status = (strings.createUnavailableBody, OnboardingTone.info),
        );
      case HostedAuthOutcome.serviceUnavailable:
        setState(
          () => _status = (strings.serviceUnavailable, OnboardingTone.error),
        );
      case HostedAuthOutcome.failed:
        setState(() => _status = (strings.changeFailed, OnboardingTone.error));
      case HostedAuthOutcome.alreadyInProgress:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final strings = OnboardingStrings.of(context);
    final direct =
        ref.watch(identityCapabilitiesProvider).value?.pendingEmailChange ??
        false;
    final busy =
        ref.watch(hostedAuthActivityProvider) != null ||
        ref.watch(onboardingFlowProvider.select((s) => s.actionInFlight));
    final status = _status;
    return OnboardingScaffold(
      onBack: _back,
      showWave: false,
      children: <Widget>[
        const SizedBox(height: 8),
        const MailStatusIcon(showCheck: false),
        const SizedBox(height: 16),
        OnboardingHeader(
          title: strings.changeTitle,
          subtitle: strings.changeSubtitle,
          showLogo: false,
        ),
        const SizedBox(height: 20),
        Form(
          key: _formKey,
          child: OnboardingEmailField(
            key: OnboardingKeys.changeEmailField,
            controller: _email,
            label: strings.newEmailLabel,
            helperText: direct ? null : strings.changeHostedNote,
            required: true,
            enabled: !busy,
            onSubmitted: _submit,
          ),
        ),
        const SizedBox(height: 16),
        FilledButton(
          key: OnboardingKeys.changeEmailSubmit,
          onPressed: busy ? null : _submit,
          child: busy
              ? OnboardingProgressLabel(label: strings.securePageBusy)
              : Text(
                  direct
                      ? strings.sendVerificationLink
                      : strings.continueWithNewEmail,
                ),
        ),
        OnboardingLink(
          key: OnboardingKeys.changeEmailCancel,
          label: strings.cancel,
          onPressed: busy ? null : _back,
        ),
        if (status != null) ...<Widget>[
          const SizedBox(height: 8),
          OnboardingStatusMessage(message: status.$1, tone: status.$2),
        ],
      ],
    );
  }
}

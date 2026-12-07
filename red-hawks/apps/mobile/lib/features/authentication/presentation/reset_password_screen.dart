import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../application/authentication_controller.dart';
import '../application/hosted_auth.dart';
import 'l10n/onboarding_strings.dart';
import 'onboarding_keys.dart';
import 'onboarding_paths.dart';
import 'widgets/onboarding_layout.dart';

/// Screen 0.6: hosted recovery with generic feedback that reveals no account.
class ResetPasswordScreen extends ConsumerStatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  ConsumerState<ResetPasswordScreen> createState() =>
      _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends ConsumerState<ResetPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  (String, OnboardingTone)? _status;

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  void _back() => goBackOr(context, OnboardingPaths.signIn);

  Future<void> _submit() async {
    if (ref.read(hostedAuthActivityProvider) != null) return;
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() => _status = null);
    final email = _email.text.trim();
    final outcome = await ref
        .read(authenticationControllerProvider.notifier)
        .recoverAccount(loginHint: email.isEmpty ? null : email);
    if (!mounted) return;
    final strings = OnboardingStrings.of(context);
    switch (outcome) {
      case HostedAuthOutcome.completed:
        context.go(OnboardingPaths.home);
      case HostedAuthOutcome.cancelled:
        setState(
          () => _status = (strings.resetGenericFeedback, OnboardingTone.info),
        );
      case HostedAuthOutcome.serviceUnavailable:
        setState(
          () => _status = (strings.serviceUnavailable, OnboardingTone.error),
        );
      case HostedAuthOutcome.failed || HostedAuthOutcome.unavailable:
        setState(() => _status = (strings.resetFailed, OnboardingTone.error));
      case HostedAuthOutcome.alreadyInProgress:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final strings = OnboardingStrings.of(context);
    final busy = ref.watch(hostedAuthActivityProvider) != null;
    final status = _status;
    return OnboardingScaffold(
      onBack: _back,
      children: <Widget>[
        OnboardingHeader(
          title: strings.resetTitle,
          subtitle: strings.resetSubtitle,
        ),
        const SizedBox(height: 16),
        ExcludeSemantics(
          child: Icon(
            Icons.lock_outline_rounded,
            size: 64,
            color: onboardingAccent(context),
          ),
        ),
        const SizedBox(height: 12),
        Text(strings.resetBody, textAlign: TextAlign.center),
        const SizedBox(height: 20),
        Form(
          key: _formKey,
          child: OnboardingEmailField(
            key: OnboardingKeys.resetEmail,
            controller: _email,
            label: strings.emailLabel,
            helperText: strings.emailOptionalHelper,
            enabled: !busy,
            onSubmitted: _submit,
          ),
        ),
        const SizedBox(height: 16),
        FilledButton(
          key: OnboardingKeys.resetSubmit,
          onPressed: busy ? null : _submit,
          child: busy
              ? OnboardingProgressLabel(label: strings.securePageBusy)
              : Text(strings.resetButton, textAlign: TextAlign.center),
        ),
        OnboardingLink(
          key: OnboardingKeys.resetReturnToSignIn,
          label: strings.returnToSignIn,
          onPressed: busy ? null : _back,
        ),
        if (status != null) ...<Widget>[
          const SizedBox(height: 8),
          OnboardingStatusMessage(message: status.$1, tone: status.$2),
        ],
        const SizedBox(height: 12),
        Text(
          strings.resetHelpDesk,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../application/authentication_controller.dart';
import '../application/hosted_auth.dart';
import 'l10n/onboarding_strings.dart';
import 'onboarding_keys.dart';
import 'onboarding_paths.dart';
import 'widgets/onboarding_layout.dart';

/// Screen 0.1: credentials are entered only on the hosted Entra page.
class SignInScreen extends ConsumerStatefulWidget {
  const SignInScreen({this.returnTo, super.key});

  /// Sanitized in-app destination to resume after sign-in.
  final String? returnTo;

  @override
  ConsumerState<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends ConsumerState<SignInScreen> {
  (String, OnboardingTone)? _status;
  bool _lastGoogle = false;

  Future<void> _signIn({required bool google}) async {
    setState(() {
      _status = null;
      _lastGoogle = google;
    });
    final outcome = await ref
        .read(authenticationControllerProvider.notifier)
        .signIn(preferGoogle: google);
    if (!mounted) return;
    final strings = OnboardingStrings.of(context);
    switch (outcome) {
      case HostedAuthOutcome.completed:
        context.go(widget.returnTo ?? OnboardingPaths.home);
      case HostedAuthOutcome.cancelled:
        setState(
          () => _status = (strings.signInCancelled, OnboardingTone.info),
        );
      case HostedAuthOutcome.serviceUnavailable:
        setState(
          () => _status = (strings.serviceUnavailable, OnboardingTone.error),
        );
      case HostedAuthOutcome.failed || HostedAuthOutcome.unavailable:
        setState(() => _status = (strings.signInFailed, OnboardingTone.error));
      case HostedAuthOutcome.alreadyInProgress:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final strings = OnboardingStrings.of(context);
    final activity = ref.watch(hostedAuthActivityProvider);
    final busy = activity != null;
    final status = _status;
    return OnboardingScaffold(
      onBack: () => goBackOr(context, OnboardingPaths.welcome),
      children: <Widget>[
        OnboardingHeader(
          title: strings.signInTitle,
          subtitle: strings.signInSubtitle,
        ),
        const SizedBox(height: 28),
        FilledButton.icon(
          key: OnboardingKeys.signInCollege,
          onPressed: busy ? null : () => _signIn(google: false),
          icon: activity == HostedAuthActivity.college
              ? const _ButtonSpinner()
              : const Icon(Icons.school_outlined),
          label: Text(strings.continueWithCollege, textAlign: TextAlign.center),
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          key: OnboardingKeys.signInGoogle,
          onPressed: busy ? null : () => _signIn(google: true),
          icon: activity == HostedAuthActivity.google
              ? const _ButtonSpinner()
              : const Icon(Icons.account_circle_outlined),
          label: Text(strings.continueWithGoogle, textAlign: TextAlign.center),
        ),
        Align(
          alignment: AlignmentDirectional.centerEnd,
          child: OnboardingLink(
            key: OnboardingKeys.signInForgotPassword,
            label: strings.forgotPassword,
            onPressed: busy
                ? null
                : () => context.push(OnboardingPaths.resetPassword),
          ),
        ),
        if (busy) ...<Widget>[
          const SizedBox(height: 4),
          Semantics(
            liveRegion: true,
            child: Text(strings.securePageBusy, textAlign: TextAlign.center),
          ),
          const SizedBox(height: 8),
          const LinearProgressIndicator(),
        ],
        if (status != null) ...<Widget>[
          const SizedBox(height: 12),
          OnboardingStatusMessage(
            message: status.$1,
            tone: status.$2,
            actionLabel: status.$2 == OnboardingTone.error
                ? strings.tryAgain
                : null,
            onAction: busy ? null : () => _signIn(google: _lastGoogle),
          ),
        ],
        const SizedBox(height: 12),
        OnboardingInlineLink(
          prompt: strings.newToRedHawks,
          label: strings.createAccountLink,
          linkKey: OnboardingKeys.signInCreateAccount,
          onPressed: busy
              ? null
              : () => context.go(
                  OnboardingPaths.withReturn(
                    OnboardingPaths.createAccount,
                    widget.returnTo,
                  ),
                ),
        ),
        const SizedBox(height: 16),
        Text(
          '${strings.signInHostedNote} ${strings.passwordNeverSeen}',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodySmall,
        ),
        const SizedBox(height: 8),
        Text(
          strings.policyNote,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}

class _ButtonSpinner extends StatelessWidget {
  const _ButtonSpinner();

  @override
  Widget build(BuildContext context) => const SizedBox.square(
    dimension: 18,
    child: CircularProgressIndicator(strokeWidth: 2.4),
  );
}

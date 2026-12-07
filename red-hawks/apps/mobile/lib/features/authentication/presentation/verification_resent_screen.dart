import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../application/onboarding_flow_controller.dart';
import 'l10n/onboarding_strings.dart';
import 'onboarding_keys.dart';
import 'onboarding_paths.dart';
import 'widgets/onboarding_layout.dart';
import 'widgets/resend_cooldown.dart';

/// Screen 0.3.1: shows a resend only after the provider confirmed it.
class VerificationResentScreen extends ConsumerWidget {
  const VerificationResentScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = OnboardingStrings.of(context);
    final flow = ref.watch(onboardingFlowProvider);
    final confirmed = flow.resendConfirmedAt != null;
    void back() => goBackOr(context, OnboardingPaths.verifyEmail);
    return OnboardingScaffold(
      onBack: back,
      children: <Widget>[
        const SizedBox(height: 8),
        MailStatusIcon(showCheck: confirmed),
        const SizedBox(height: 16),
        OnboardingHeader(title: strings.resentTitle, showLogo: false),
        const SizedBox(height: 12),
        if (confirmed)
          Text(
            strings.resentBody(flow.pendingEmail),
            textAlign: TextAlign.center,
          )
        else
          OnboardingStatusMessage(message: strings.resentNotConfirmed),
        const SizedBox(height: 24),
        FilledButton(
          key: OnboardingKeys.resentBackToVerification,
          onPressed: back,
          child: Text(strings.backToVerification),
        ),
        const SizedBox(height: 12),
        OnboardingTintButton(
          key: OnboardingKeys.resentSignIn,
          label: strings.signInShort,
          onPressed: () => context.go(OnboardingPaths.signIn),
        ),
        const SizedBox(height: 12),
        if (confirmed)
          ResendCooldown(
            builder: (context, seconds) => Semantics(
              liveRegion: seconds == 0,
              child: Text(
                seconds > 0
                    ? strings.resendCooldown(seconds)
                    : strings.resendReady,
                key: OnboardingKeys.resentCooldown,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
          ),
      ],
    );
  }
}

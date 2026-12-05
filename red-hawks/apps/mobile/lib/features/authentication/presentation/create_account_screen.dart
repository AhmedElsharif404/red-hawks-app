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

/// Reference screen 0.2: hands registration to the hosted identity provider.
class CreateAccountScreen extends ConsumerStatefulWidget {
  const CreateAccountScreen({this.returnTo, super.key});

  final String? returnTo;

  @override
  ConsumerState<CreateAccountScreen> createState() =>
      _CreateAccountScreenState();
}

class _CreateAccountScreenState extends ConsumerState<CreateAccountScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _email;
  (String, OnboardingTone)? _status;

  @override
  void initState() {
    super.initState();
    _email = TextEditingController(
      text: ref.read(onboardingFlowProvider).pendingEmail,
    );
  }

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  Future<void> _create() async {
    if (ref.read(hostedAuthActivityProvider) != null) return;
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() => _status = null);
    final email = _email.text.trim();
    ref.read(onboardingFlowProvider.notifier).rememberEmail(email);
    final outcome = await ref
        .read(authenticationControllerProvider.notifier)
        .register(loginHint: email.isEmpty ? null : email);
    if (!mounted) return;
    final strings = OnboardingStrings.of(context);
    switch (outcome) {
      case HostedAuthOutcome.completed:
        context.go(
          OnboardingPaths.withReturn(
            OnboardingPaths.preferences,
            widget.returnTo,
          ),
        );
      case HostedAuthOutcome.cancelled:
        context.go(OnboardingPaths.verifyEmail);
      case HostedAuthOutcome.unavailable:
        ref.invalidate(identityCapabilitiesProvider);
      case HostedAuthOutcome.serviceUnavailable:
        setState(
          () => _status = (strings.serviceUnavailable, OnboardingTone.error),
        );
      case HostedAuthOutcome.failed:
        setState(() => _status = (strings.createFailed, OnboardingTone.error));
      case HostedAuthOutcome.alreadyInProgress:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final strings = OnboardingStrings.of(context);
    final capabilities = ref.watch(identityCapabilitiesProvider);
    final busy = ref.watch(hostedAuthActivityProvider) != null;
    final status = _status;

    final Widget body = switch (capabilities) {
      AsyncData(:final value) when value.hostedRegistration => Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Text(strings.createExplain, textAlign: TextAlign.center),
            const SizedBox(height: 20),
            OnboardingEmailField(
              key: OnboardingKeys.createEmail,
              controller: _email,
              label: strings.emailLabel,
              helperText: strings.emailOptionalHelper,
              enabled: !busy,
              onSubmitted: _create,
            ),
            const SizedBox(height: 20),
            FilledButton(
              key: OnboardingKeys.createSubmit,
              onPressed: busy ? null : _create,
              child: busy
                  ? OnboardingProgressLabel(label: strings.securePageBusy)
                  : Text(strings.createButton),
            ),
            if (status != null) ...<Widget>[
              const SizedBox(height: 12),
              OnboardingStatusMessage(
                message: status.$1,
                tone: status.$2,
                actionLabel: strings.tryAgain,
                onAction: busy ? null : _create,
              ),
            ],
            const SizedBox(height: 12),
            Text(
              strings.passwordNeverSeen,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
      AsyncData() => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          OnboardingStatusMessage(
            title: strings.createUnavailableTitle,
            message: strings.createUnavailableBody,
          ),
          const SizedBox(height: 16),
          FilledButton(
            key: OnboardingKeys.createUnavailableSignIn,
            onPressed: () => context.go(
              OnboardingPaths.withReturn(
                OnboardingPaths.signIn,
                widget.returnTo,
              ),
            ),
            child: Text(strings.signInShort),
          ),
        ],
      ),
      AsyncError() => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          OnboardingStatusMessage(
            message: strings.capabilityCheckFailed,
            tone: OnboardingTone.error,
          ),
          const SizedBox(height: 16),
          FilledButton(
            key: OnboardingKeys.createRetryCapabilities,
            onPressed: () => ref.invalidate(identityCapabilitiesProvider),
            child: Text(strings.tryAgain),
          ),
        ],
      ),
      _ => Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Center(
          child: Semantics(
            liveRegion: true,
            child: OnboardingProgressLabel(label: strings.checkingAvailability),
          ),
        ),
      ),
    };

    return OnboardingScaffold(
      onBack: () => goBackOr(context, OnboardingPaths.welcome),
      children: <Widget>[
        OnboardingHeader(
          title: strings.createTitle,
          subtitle: strings.signInSubtitle,
        ),
        const SizedBox(height: 24),
        body,
        const SizedBox(height: 12),
        OnboardingInlineLink(
          prompt: strings.alreadyHaveAccount,
          label: strings.signInShort,
          linkKey: OnboardingKeys.createSignIn,
          onPressed: busy
              ? null
              : () => context.go(
                  OnboardingPaths.withReturn(
                    OnboardingPaths.signIn,
                    widget.returnTo,
                  ),
                ),
        ),
      ],
    );
  }
}

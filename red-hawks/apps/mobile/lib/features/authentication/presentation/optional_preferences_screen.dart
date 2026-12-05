import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_theme.dart';
import '../application/onboarding_flow_controller.dart';
import '../application/onboarding_preferences_controller.dart';
import 'l10n/onboarding_strings.dart';
import 'onboarding_keys.dart';
import 'onboarding_paths.dart';
import 'widgets/onboarding_layout.dart';

/// Screen 0.5: switches default off and say where each choice is stored.
class OptionalPreferencesScreen extends ConsumerWidget {
  const OptionalPreferencesScreen({this.returnTo, super.key});

  final String? returnTo;

  String get _next => returnTo ?? OnboardingPaths.home;

  Future<void> _continue(BuildContext context, WidgetRef ref) async {
    final saved = await ref
        .read(onboardingPreferencesControllerProvider.notifier)
        .save();
    if (!saved || !context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(OnboardingStrings.of(context).prefsSaved)),
    );
    context.go(_next);
  }

  void _skip(BuildContext context, WidgetRef ref) {
    ref.read(onboardingPreferencesControllerProvider.notifier).skip();
    context.go(_next);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = OnboardingStrings.of(context);
    final state = ref.watch(onboardingPreferencesControllerProvider);
    final verified = ref.watch(
      onboardingFlowProvider.select((s) => s.verifiedByProvider),
    );
    final controller = ref.read(
      onboardingPreferencesControllerProvider.notifier,
    );
    final saving = state.saving;
    final languageName = OnboardingStrings.nativeName(
      Localizations.localeOf(context).languageCode,
    );
    final scheme = Theme.of(context).colorScheme;

    return OnboardingScaffold(
      onBack: saving ? () {} : () => _skip(context, ref),
      showBackButton: false,
      children: <Widget>[
        OnboardingHeader(
          title: strings.prefsTitle,
          subtitle: strings.prefsSubtitle,
        ),
        const SizedBox(height: 20),
        if (verified) ...<Widget>[
          DecoratedBox(
            key: OnboardingKeys.preferencesVerifiedBanner,
            decoration: BoxDecoration(
              color: scheme.brightness == Brightness.light
                  ? const Color(0xFFE6F4EA)
                  : RedHawksColors.success.withValues(alpha: 0.28),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              child: Row(
                children: <Widget>[
                  const Icon(
                    Icons.check_circle_rounded,
                    color: RedHawksColors.success,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      strings.emailVerified,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
        ],
        Card(
          child: Column(
            children: <Widget>[
              SwitchListTile(
                key: OnboardingKeys.preferencesStudyReminders,
                value: state.studyReminders,
                onChanged: saving ? null : controller.setStudyReminders,
                title: Text(
                  strings.studyReminders,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                subtitle: Text(strings.savedToAccount),
              ),
              const Divider(height: 1),
              SwitchListTile(
                key: OnboardingKeys.preferencesPersonalizedTips,
                value: state.personalizedTips,
                onChanged: saving ? null : controller.setPersonalizedTips,
                title: Text(
                  strings.personalizedTips,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                subtitle: Text(strings.savedOnDevice),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: ListTile(
            key: OnboardingKeys.preferencesLanguage,
            enabled: !saving,
            minTileHeight: 56,
            title: Text(
              strings.preferredLanguage,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Text(languageName),
                const SizedBox(width: 4),
                const Icon(Icons.expand_more_rounded),
              ],
            ),
            onTap: () => context.push(
              OnboardingPaths.withReturn(
                OnboardingPaths.chooseLanguage,
                OnboardingPaths.withReturn(
                  OnboardingPaths.preferences,
                  returnTo,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),
        FilledButton(
          key: OnboardingKeys.preferencesContinue,
          onPressed: saving ? null : () => _continue(context, ref),
          child: saving
              ? OnboardingProgressLabel(label: strings.prefsSaving)
              : Text(strings.continueLabel),
        ),
        if (state.status == PreferencesSaveStatus.serverFailed) ...<Widget>[
          const SizedBox(height: 12),
          OnboardingStatusMessage(
            message: strings.prefsServerFailed,
            tone: OnboardingTone.error,
            actionLabel: strings.tryAgain,
            onAction: () => _continue(context, ref),
          ),
        ],
        const SizedBox(height: 8),
        OnboardingLink(
          key: OnboardingKeys.preferencesSkip,
          label: strings.skipForNow,
          onPressed: saving ? null : () => _skip(context, ref),
        ),
      ],
    );
  }
}

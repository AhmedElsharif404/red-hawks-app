import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_theme.dart';
import '../../../shared/presentation/red_hawks_brand.dart';
import 'l10n/onboarding_strings.dart';
import 'onboarding_keys.dart';
import 'onboarding_paths.dart';
import 'widgets/onboarding_layout.dart';

/// Reference screen 0.
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  void _openLanguage(BuildContext context) => context.push(
    OnboardingPaths.withReturn(
      OnboardingPaths.chooseLanguage,
      OnboardingPaths.welcome,
    ),
  );

  @override
  Widget build(BuildContext context) {
    final strings = OnboardingStrings.of(context);
    final languageName = OnboardingStrings.nativeName(
      Localizations.localeOf(context).languageCode,
    );
    return OnboardingScaffold(
      children: <Widget>[
        const SizedBox(height: 24),
        Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 24),
            child: Transform.scale(scale: 1.35, child: const RedHawksBrand()),
          ),
        ),
        const SizedBox(height: 16),
        _Tagline(strings: strings),
        const SizedBox(height: 20),
        Center(
          child: Semantics(
            button: true,
            label: strings.languageButtonLabel(languageName),
            excludeSemantics: true,
            child: OutlinedButton.icon(
              key: OnboardingKeys.welcomeLanguagePill,
              onPressed: () => _openLanguage(context),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(48, 48),
                shape: const StadiumBorder(),
                side: BorderSide(
                  color: Theme.of(context).colorScheme.outlineVariant,
                ),
                foregroundColor: Theme.of(context).colorScheme.onSurface,
              ),
              icon: const Icon(Icons.language_rounded),
              label: Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Flexible(child: Text(languageName)),
                  const SizedBox(width: 4),
                  const Icon(Icons.expand_more_rounded),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),
        FilledButton(
          key: OnboardingKeys.welcomeGetStarted,
          onPressed: () => context.go(OnboardingPaths.createAccount),
          child: Text(strings.getStarted),
        ),
        const SizedBox(height: 8),
        OnboardingLink(
          key: OnboardingKeys.welcomeSignIn,
          label: strings.signInLink,
          onPressed: () => context.go(OnboardingPaths.signIn),
        ),
        OnboardingLink(
          key: OnboardingKeys.welcomeChooseLanguage,
          label: strings.chooseLanguageLink,
          trailingChevron: true,
          onPressed: () => _openLanguage(context),
        ),
      ],
    );
  }
}

class _Tagline extends StatelessWidget {
  const _Tagline({required this.strings});

  final OnboardingStrings strings;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final light = scheme.brightness == Brightness.light;
    final style = Theme.of(
      context,
    ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700, height: 1.3);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: light ? RedHawksColors.rose : scheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
        child: Column(
          children: <Widget>[
            ExcludeSemantics(
              child: Container(
                width: 40,
                height: 3,
                color: onboardingAccent(context),
              ),
            ),
            const SizedBox(height: 12),
            Text.rich(
              TextSpan(
                children: <InlineSpan>[
                  TextSpan(text: '${strings.welcomeTaglineLead}\n'),
                  TextSpan(
                    text: strings.welcomeTaglineEmphasis,
                    style: TextStyle(
                      color: onboardingAccent(context),
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
              textAlign: TextAlign.center,
              style: style,
            ),
          ],
        ),
      ),
    );
  }
}

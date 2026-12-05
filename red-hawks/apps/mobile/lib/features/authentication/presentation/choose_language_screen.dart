import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/theme_controller.dart';
import 'l10n/onboarding_strings.dart';
import 'onboarding_keys.dart';
import 'onboarding_paths.dart';
import 'widgets/onboarding_layout.dart';

/// Reference screen 0.7. Applies in place; back returns to the entry point.
class ChooseLanguageScreen extends ConsumerStatefulWidget {
  const ChooseLanguageScreen({this.entryPoint, super.key});

  /// Sanitized location that opened this screen, used when nothing to pop.
  final String? entryPoint;

  @override
  ConsumerState<ChooseLanguageScreen> createState() =>
      _ChooseLanguageScreenState();
}

class _ChooseLanguageScreenState extends ConsumerState<ChooseLanguageScreen> {
  String? _selected;
  bool _applied = false;

  void _back() =>
      goBackOr(context, widget.entryPoint ?? OnboardingPaths.welcome);

  Future<void> _apply(String code) async {
    await ref.read(localeProvider.notifier).setLocale(Locale(code));
    if (mounted) setState(() => _applied = true);
  }

  @override
  Widget build(BuildContext context) {
    final strings = OnboardingStrings.of(context);
    final active = Localizations.localeOf(context).languageCode;
    final selected = _selected ?? active;
    final accent = onboardingAccent(context);
    final textTheme = Theme.of(context).textTheme;

    String? subtitleFor(String code) {
      final parts = <String>[
        if (code == active) strings.selected,
        if (code == 'ar') strings.arabicDescription,
      ];
      return parts.isEmpty ? null : parts.join(' · ');
    }

    return OnboardingScaffold(
      onBack: _back,
      showBackButton: false,
      showWave: false,
      children: <Widget>[
        Row(
          children: <Widget>[
            IconButton(
              key: OnboardingKeys.back,
              tooltip: strings.back,
              color: accent,
              iconSize: 30,
              icon: const Icon(Icons.chevron_left),
              onPressed: _back,
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Semantics(
                    header: true,
                    child: Text(
                      strings.languageTitle,
                      style: textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  Text(strings.languageSubtitle, style: textTheme.bodyMedium),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Card(
          child: RadioGroup<String>(
            groupValue: selected,
            onChanged: (code) {
              if (code != null) {
                setState(() {
                  _selected = code;
                  _applied = false;
                });
              }
            },
            child: Column(
              children: <Widget>[
                for (final (index, code)
                    in OnboardingStrings.supportedLanguageCodes.indexed) ...[
                  if (index > 0) const Divider(height: 1),
                  RadioListTile<String>(
                    key: OnboardingKeys.languageOption(code),
                    value: code,
                    controlAffinity: ListTileControlAffinity.leading,
                    title: Text(
                      OnboardingStrings.nativeName(code),
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: switch (subtitleFor(code)) {
                      final text? => Text(text),
                      null => null,
                    },
                    secondary: code == active
                        ? ExcludeSemantics(
                            child: Icon(Icons.check_rounded, color: accent),
                          )
                        : null,
                  ),
                ],
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        FilledButton(
          key: OnboardingKeys.languageApply,
          onPressed: () => _apply(selected),
          child: Text(strings.applyLanguage),
        ),
        const SizedBox(height: 12),
        Text(strings.languageFootnote, style: textTheme.bodySmall),
        if (_applied) ...<Widget>[
          const SizedBox(height: 12),
          OnboardingStatusMessage(
            message: strings.languageApplied,
            tone: OnboardingTone.success,
          ),
        ],
      ],
    );
  }
}

import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/theme/design_tokens.dart';
import '../../l10n/app_localizations_context.dart';
import '../../l10n/locale_controller.dart';

class RedHawksLanguageSelector extends ConsumerWidget {
  const RedHawksLanguageSelector({
    this.onChanged,
    this.enabled = true,
    super.key,
  });

  final ValueChanged<AppLanguage>? onChanged;
  final bool enabled;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = AppLanguage.fromLocale(ref.watch(localeProvider));
    final l10n = context.l10n;
    return RadioGroup<AppLanguage>(
      groupValue: selected,
      onChanged: (language) {
        if (!enabled || language == null) return;
        unawaited(ref.read(localeProvider.notifier).setLanguage(language));
        onChanged?.call(language);
      },
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            for (final language in AppLanguage.values) ...<Widget>[
              Semantics(
                selected: language == selected,
                label: language.nativeName,
                child: RadioListTile<AppLanguage>(
                  value: language,
                  enabled: enabled,
                  title: Text(
                    language.nativeName,
                    textDirection: language.textDirection,
                  ),
                  subtitle: language == AppLanguage.arabic
                      ? Text(l10n.languageRightToLeft)
                      : null,
                  contentPadding: const EdgeInsetsDirectional.only(
                    start: RedHawksSpacing.sm,
                    end: RedHawksSpacing.md,
                  ),
                ),
              ),
              if (language != AppLanguage.values.last) const Divider(),
            ],
          ],
        ),
      ),
    );
  }
}

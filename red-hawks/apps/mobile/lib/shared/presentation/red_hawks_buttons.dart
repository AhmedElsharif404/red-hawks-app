import 'package:material_ui/material_ui.dart';

import '../../core/theme/design_tokens.dart';
import '../../l10n/app_localizations_context.dart';

class RedHawksPrimaryButton extends StatelessWidget {
  const RedHawksPrimaryButton({
    required this.label,
    required this.onPressed,
    this.icon,
    this.semanticLabel,
    this.loading = false,
    this.expand = true,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final String? semanticLabel;
  final bool loading;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final effectiveOnPressed = loading ? null : onPressed;
    final effectiveLabel = loading ? context.l10n.commonLoading : label;
    final content = loading
        ? const SizedBox.square(
            dimension: 20,
            child: CircularProgressIndicator(strokeWidth: 2),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              if (icon != null) ...<Widget>[
                Icon(icon, size: 20),
                const SizedBox(width: RedHawksSpacing.xs),
              ],
              Flexible(child: Text(label, textAlign: TextAlign.center)),
            ],
          );
    return Semantics(
      button: true,
      enabled: effectiveOnPressed != null,
      label: semanticLabel ?? effectiveLabel,
      excludeSemantics: true,
      child: SizedBox(
        width: expand ? double.infinity : null,
        height: RedHawksSizes.buttonHeight,
        child: FilledButton(onPressed: effectiveOnPressed, child: content),
      ),
    );
  }
}

class RedHawksSecondaryButton extends StatelessWidget {
  const RedHawksSecondaryButton({
    required this.label,
    required this.onPressed,
    this.icon,
    this.semanticLabel,
    this.expand = true,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final String? semanticLabel;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final content = Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        if (icon != null) ...<Widget>[
          Icon(icon, size: 20),
          const SizedBox(width: RedHawksSpacing.xs),
        ],
        Flexible(child: Text(label, textAlign: TextAlign.center)),
      ],
    );
    return Semantics(
      button: true,
      enabled: onPressed != null,
      label: semanticLabel ?? label,
      excludeSemantics: true,
      child: SizedBox(
        width: expand ? double.infinity : null,
        height: RedHawksSizes.buttonHeight,
        child: OutlinedButton(onPressed: onPressed, child: content),
      ),
    );
  }
}

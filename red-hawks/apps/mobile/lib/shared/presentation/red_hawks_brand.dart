import 'package:material_ui/material_ui.dart';

import '../../core/theme/design_tokens.dart';
import '../../l10n/app_localizations_context.dart';

/// Accessible typographic fallback for the Red Hawks masthead.
///
/// The approved origami hawk artwork is intentionally not embedded until the
/// institution supplies an authorized source asset and usage provenance.
class RedHawksBrand extends StatelessWidget {
  const RedHawksBrand({super.key, this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Semantics(
      label: l10n.brandSemanticLabel,
      header: true,
      child: ExcludeSemantics(
        child: compact
            ? Text(
                l10n.brandProductName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.titleLarge?.copyWith(
                  color: scheme.primary,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.3,
                ),
              )
            : Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    l10n.brandCollegeName.toUpperCase(),
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: scheme.onSurface,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.5,
                    ),
                  ),
                  Text(
                    l10n.brandProductName.toUpperCase(),
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: RedHawksColors.crimson,
                      fontWeight: FontWeight.w900,
                      fontStyle: FontStyle.italic,
                      height: 0.95,
                      letterSpacing: -0.8,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

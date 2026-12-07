import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/design_tokens.dart';
import '../../../l10n/app_localizations_context.dart';
import '../../../shared/presentation/red_hawks_status_view.dart';

/// Connect tab (4 → 4.2): unavailable until Study Buddy APIs and consent exist.
class ConnectScreen extends StatelessWidget {
  const ConnectScreen({super.key});

  static const campusSupportPath = '/more/campus-resources';

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: RedHawksSpacing.page,
          children: <Widget>[
            const SizedBox(height: RedHawksSpacing.md),
            Semantics(
              header: true,
              child: Text(
                l10n.screenStudyBuddyTitle,
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const SizedBox(height: RedHawksSpacing.lg),
            DecoratedBox(
              decoration: BoxDecoration(
                color: theme.colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(RedHawksRadii.large),
              ),
              child: RedHawksStatusView(
                key: const Key('connect.unavailable'),
                icon: Icons.people_outline_rounded,
                title: l10n.connectUnavailableTitle,
                message: l10n.connectUnavailableMessage,
                actionLabel: l10n.connectUnavailableAction,
                onAction: () => context.go(campusSupportPath),
              ),
            ),
            const SizedBox(height: RedHawksSpacing.md),
            Text(
              l10n.studyBuddyPrivacyNotice,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}

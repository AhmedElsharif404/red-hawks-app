import 'package:material_ui/material_ui.dart';

import '../../core/theme/design_tokens.dart';
import '../../l10n/app_localizations_context.dart';
import 'red_hawks_buttons.dart';

class RedHawksStatusView extends StatelessWidget {
  const RedHawksStatusView({
    required this.icon,
    required this.title,
    required this.message,
    this.actionLabel,
    this.onAction,
    this.busy = false,
    super.key,
  });

  final IconData icon;
  final String title;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;
  final bool busy;

  @override
  Widget build(BuildContext context) => Semantics(
    liveRegion: true,
    container: true,
    child: Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: RedHawksSizes.contentMaxWidth,
        ),
        child: Padding(
          padding: const EdgeInsets.all(RedHawksSpacing.xl),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              if (busy)
                const CircularProgressIndicator()
              else
                Icon(
                  icon,
                  size: 48,
                  color: Theme.of(context).colorScheme.primary,
                ),
              const SizedBox(height: RedHawksSpacing.md),
              Text(
                title,
                style: Theme.of(context).textTheme.titleLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: RedHawksSpacing.xs),
              Text(message, textAlign: TextAlign.center),
              if (actionLabel != null && onAction != null) ...<Widget>[
                const SizedBox(height: RedHawksSpacing.lg),
                RedHawksPrimaryButton(label: actionLabel!, onPressed: onAction),
              ],
            ],
          ),
        ),
      ),
    ),
  );
}

class RedHawksErrorView extends StatelessWidget {
  const RedHawksErrorView({this.onRetry, this.title, this.message, super.key});

  final VoidCallback? onRetry;
  final String? title;
  final String? message;

  @override
  Widget build(BuildContext context) => RedHawksStatusView(
    icon: Icons.cloud_off_rounded,
    title: title ?? context.l10n.commonGenericErrorTitle,
    message: message ?? context.l10n.commonGenericErrorMessage,
    actionLabel: onRetry == null ? null : context.l10n.commonTryAgain,
    onAction: onRetry,
  );
}

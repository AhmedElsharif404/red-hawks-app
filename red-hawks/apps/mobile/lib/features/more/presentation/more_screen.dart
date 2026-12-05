import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/l10n/shell_strings.dart';
import '../../../core/theme/design_tokens.dart';
import '../../../l10n/app_localizations_context.dart';
import '../../../shared/presentation/red_hawks_brand.dart';
import '../../authentication/application/authentication_controller.dart';
import '../../notifications/application/notification_controller.dart';
import 'unavailable_feature_screen.dart';

abstract final class MoreKeys {
  static const notifications = Key('more.notifications');
  static const profile = Key('more.profile');
  static const progress = Key('more.progress');
  static const campusResources = Key('more.campusResources');
  static const tutoring = Key('more.tutoring');
  static const campusSupport = Key('more.campusSupport');
  static const accessibility = Key('more.accessibility');
  static const notificationSettings = Key('more.notificationSettings');
  static const privacy = Key('more.privacy');
  static const help = Key('more.help');
  static const signOut = Key('more.signOut');
  static const signOutConfirm = Key('more.signOut.confirm');
  static const signOutCancel = Key('more.signOut.cancel');
}

/// More tab (reference 5). Settings rows reuse the combined `/settings` screen.
class MoreScreen extends ConsumerWidget {
  const MoreScreen({super.key});

  static const settingsPath = '/settings';

  Future<void> _confirmSignOut(BuildContext context, WidgetRef ref) async {
    final l10n = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.screenSignOutConfirmationTitle),
        content: Text(l10n.signOutConfirmationBody),
        actions: <Widget>[
          TextButton(
            key: MoreKeys.signOutCancel,
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.commonCancel),
          ),
          FilledButton(
            key: MoreKeys.signOutConfirm,
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.signOutConfirmAction),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    await ref.read(authenticationControllerProvider.notifier).signOut();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final strings = ShellStrings.of(context);
    final theme = Theme.of(context);
    final user = ref.watch(authenticationControllerProvider).value?.user;
    final unread = ref.watch(unreadNotificationCountProvider).value ?? 0;
    final name = user?.displayName.trim() ?? '';

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: RedHawksSpacing.page,
          children: <Widget>[
            Row(
              children: <Widget>[
                const Expanded(
                  child: Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: RedHawksBrand(),
                    ),
                  ),
                ),
                Badge(
                  isLabelVisible: unread > 0,
                  label: Text('$unread'),
                  child: IconButton(
                    key: MoreKeys.notifications,
                    tooltip: l10n.navOpenNotifications,
                    onPressed: () => context.push('/notifications'),
                    icon: const Icon(Icons.notifications_outlined),
                  ),
                ),
              ],
            ),
            Semantics(
              header: true,
              child: Text(
                l10n.screenMoreTitle,
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const SizedBox(height: RedHawksSpacing.sm),
            _MoreGroup(
              children: <Widget>[
                _MoreTile(
                  key: MoreKeys.profile,
                  leading: CircleAvatar(
                    backgroundColor: RedHawksColors.rose,
                    foregroundColor: RedHawksColors.crimson,
                    child: name.isEmpty
                        ? const Icon(Icons.person_outline_rounded)
                        : Text(name.characters.first.toUpperCase()),
                  ),
                  title: name.isEmpty ? l10n.screenProfileLanguageTitle : name,
                  subtitle: strings.profileSubtitle,
                  onTap: () => context.push(settingsPath),
                ),
              ],
            ),
            _MoreGroup(
              children: <Widget>[
                _MoreTile(
                  key: MoreKeys.progress,
                  leading: const _TileIcon(Icons.bar_chart_rounded),
                  title: l10n.screenProgressTitle,
                  subtitle: strings.progressSubtitle,
                  onTap: () => context.push(UnavailableFeature.progress.path),
                ),
              ],
            ),
            _FeaturedTile(
              key: MoreKeys.campusResources,
              label: l10n.screenCampusResourcesTitle,
              onTap: () =>
                  context.push(UnavailableFeature.campusResources.path),
            ),
            _MoreGroup(
              children: <Widget>[
                _MoreTile(
                  key: MoreKeys.tutoring,
                  title: l10n.screenTutoringTitle,
                  subtitle: strings.tutoringSubtitle,
                  onTap: () => context.push(UnavailableFeature.tutoring.path),
                ),
                _MoreTile(
                  key: MoreKeys.campusSupport,
                  title: strings.campusSupport,
                  subtitle: strings.campusSupportSubtitle,
                  onTap: () =>
                      context.push(UnavailableFeature.campusResources.path),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(
                top: RedHawksSpacing.xs,
                bottom: RedHawksSpacing.xs,
              ),
              child: Semantics(
                header: true,
                child: Text(
                  strings.settingsSection,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),
            _MoreGroup(
              children: <Widget>[
                _MoreTile(
                  key: MoreKeys.accessibility,
                  title: l10n.screenAccessibilityTitle,
                  semanticsHint: strings.opensCombinedSettings,
                  onTap: () => context.push(settingsPath),
                ),
                _MoreTile(
                  key: MoreKeys.notificationSettings,
                  title: l10n.screenNotificationSettingsTitle,
                  semanticsHint: strings.opensCombinedSettings,
                  onTap: () => context.push(settingsPath),
                ),
                _MoreTile(
                  key: MoreKeys.privacy,
                  title: l10n.screenPrivacyDataTitle,
                  semanticsHint: strings.opensCombinedSettings,
                  onTap: () => context.push(settingsPath),
                ),
                _MoreTile(
                  key: MoreKeys.help,
                  title: l10n.screenHelpSupportTitle,
                  onTap: () => context.push(UnavailableFeature.help.path),
                ),
              ],
            ),
            const SizedBox(height: RedHawksSpacing.sm),
            OutlinedButton(
              key: MoreKeys.signOut,
              onPressed: () => _confirmSignOut(context, ref),
              child: Text(l10n.commonSignOut),
            ),
          ],
        ),
      ),
    );
  }
}

class _MoreGroup extends StatelessWidget {
  const _MoreGroup({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: RedHawksSpacing.sm),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: scheme.surface,
          border: Border.all(color: scheme.outlineVariant),
          borderRadius: BorderRadius.circular(RedHawksRadii.medium),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(RedHawksRadii.medium),
          child: Column(
            children: <Widget>[
              for (final (index, child) in children.indexed) ...<Widget>[
                if (index > 0) const Divider(height: 1),
                child,
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _MoreTile extends StatelessWidget {
  const _MoreTile({
    required this.title,
    required this.onTap,
    this.subtitle,
    this.leading,
    this.semanticsHint,
    super.key,
  });

  final String title;
  final String? subtitle;
  final Widget? leading;
  final String? semanticsHint;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    hint: semanticsHint,
    child: ListTile(
      minTileHeight: RedHawksSizes.minimumTouchTarget,
      leading: leading,
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
      subtitle: subtitle == null ? null : Text(subtitle!),
      trailing: const Icon(Icons.chevron_right_rounded),
      onTap: onTap,
    ),
  );
}

class _TileIcon extends StatelessWidget {
  const _TileIcon(this.icon);

  final IconData icon;

  @override
  Widget build(BuildContext context) => CircleAvatar(
    backgroundColor: RedHawksColors.rose,
    foregroundColor: RedHawksColors.crimson,
    child: Icon(icon, size: 20),
  );
}

class _FeaturedTile extends StatelessWidget {
  const _FeaturedTile({required this.label, required this.onTap, super.key});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: RedHawksSpacing.sm),
    child: Material(
      color: RedHawksColors.crimson,
      borderRadius: BorderRadius.circular(RedHawksRadii.medium),
      child: ListTile(
        minTileHeight: RedHawksSizes.minimumTouchTarget,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(RedHawksRadii.medium),
        ),
        textColor: RedHawksColors.paper,
        iconColor: RedHawksColors.paper,
        title: Text(label, style: const TextStyle(fontWeight: FontWeight.w800)),
        trailing: const Icon(Icons.chevron_right_rounded),
        onTap: onTap,
      ),
    ),
  );
}

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/theme_controller.dart';
import '../../../shared/domain/models.dart';
import '../../../shared/presentation/async_value_view.dart';
import '../../authentication/application/authentication_controller.dart';
import '../../notifications/data/notification_repository.dart';
import '../data/settings_repository.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(authenticationControllerProvider).value;
    final preferences = ref.watch(userPreferencesProvider);
    final themeMode = ref.watch(themeModeProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: <Widget>[
          if (session != null)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: CircleAvatar(
                child: Text(
                  session.user.displayName.substring(0, 1).toUpperCase(),
                ),
              ),
              title: Text(session.user.displayName),
              subtitle: Text(session.user.email),
            ),
          const Divider(),
          Text('Appearance', style: Theme.of(context).textTheme.titleMedium),
          RadioGroup<ThemeMode>(
            groupValue: themeMode,
            onChanged: (mode) async {
              if (mode != null) {
                await ref.read(themeModeProvider.notifier).setMode(mode);
              }
            },
            child: const Column(
              children: <Widget>[
                RadioListTile<ThemeMode>(
                  value: ThemeMode.system,
                  title: Text('Use device setting'),
                ),
                RadioListTile<ThemeMode>(
                  value: ThemeMode.light,
                  title: Text('Light'),
                ),
                RadioListTile<ThemeMode>(
                  value: ThemeMode.dark,
                  title: Text('Dark'),
                ),
              ],
            ),
          ),
          const Divider(),
          Text('Language', style: Theme.of(context).textTheme.titleMedium),
          DropdownButtonFormField<String>(
            initialValue: ref.watch(localeProvider).languageCode,
            items: const <DropdownMenuItem<String>>[
              DropdownMenuItem(value: 'en', child: Text('English')),
              DropdownMenuItem(value: 'es', child: Text('Español')),
              DropdownMenuItem(value: 'ar', child: Text('العربية')),
            ],
            onChanged: (value) async {
              if (value != null) {
                await ref
                    .read(localeProvider.notifier)
                    .setLocale(Locale(value));
              }
            },
          ),
          const SizedBox(height: 24),
          Text(
            'Privacy & notifications',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          AsyncValueView<UserPreferences>(
            value: preferences,
            onRetry: () => ref.invalidate(userPreferencesProvider),
            data: (value) => _PreferenceControls(value: value),
          ),
          const Divider(height: 32),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.logout_rounded),
            title: const Text('Sign out'),
            onTap: () =>
                ref.read(authenticationControllerProvider.notifier).signOut(),
          ),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(
              Icons.delete_forever_outlined,
              color: Theme.of(context).colorScheme.error,
            ),
            title: Text(
              'Request account deletion',
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
            subtitle: const Text(
              'Starts a verified privacy request; university retention rules still apply.',
            ),
            onTap: () => _requestDeletion(context, ref),
          ),
        ],
      ),
    );
  }

  Future<void> _requestDeletion(BuildContext context, WidgetRef ref) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Request account deletion?'),
        content: const Text(
          'The university will verify this request and explain records that must be retained.',
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Submit request'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    try {
      await ref.read(settingsRepositoryProvider).requestAccountDeletion();
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Your request was submitted.')),
        );
      }
    } on Object {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('The request could not be submitted.')),
        );
      }
    }
  }
}

class _PreferenceControls extends ConsumerWidget {
  const _PreferenceControls({required this.value});
  final UserPreferences value;

  Future<void> _save(WidgetRef ref, UserPreferences updated) async {
    await ref.read(settingsRepositoryProvider).save(updated);
    ref.invalidate(userPreferencesProvider);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) => Column(
    children: <Widget>[
      SwitchListTile(
        contentPadding: EdgeInsets.zero,
        value: value.notifications.pushEnabled,
        title: const Text('Push notifications'),
        subtitle: const Text(
          'Lock-screen messages contain only generic reminders.',
        ),
        onChanged: (enabled) async {
          var allowed = enabled;
          if (enabled) {
            allowed = await ref
                .read(notificationRepositoryProvider)
                .enablePush(value.preferredLocale);
          } else {
            await ref.read(notificationRepositoryProvider).unregisterDevice();
          }
          await _save(
            ref,
            value.copyWith(
              notifications: value.notifications.copyWith(pushEnabled: allowed),
            ),
          );
        },
      ),
      SwitchListTile(
        contentPadding: EdgeInsets.zero,
        value: value.analyticsConsent,
        title: const Text('Optional product analytics'),
        subtitle: const Text(
          'Never includes grades, chat content, or document text.',
        ),
        onChanged: (enabled) =>
            _save(ref, value.copyWith(analyticsConsent: enabled)),
      ),
      SwitchListTile(
        contentPadding: EdgeInsets.zero,
        value: value.studyBuddyDiscoverability,
        title: const Text('Study buddy discoverability'),
        subtitle: const Text(
          'Off by default; opt in to be discoverable to classmates.',
        ),
        onChanged: (enabled) =>
            _save(ref, value.copyWith(studyBuddyDiscoverability: enabled)),
      ),
    ],
  );
}

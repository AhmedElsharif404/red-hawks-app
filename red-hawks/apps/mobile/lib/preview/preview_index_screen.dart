import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../core/theme/theme_controller.dart';
import '../features/authentication/data/authentication_repository.dart';
import 'preview_destinations.dart';
import 'preview_fixtures.dart';

/// Preview-only menu that opens each milestone screen with synthetic state.
class PreviewIndexScreen extends ConsumerStatefulWidget {
  const PreviewIndexScreen({super.key});

  static Key destinationKey(PreviewDestination d) => Key('preview.${d.id}');

  @override
  ConsumerState<PreviewIndexScreen> createState() => _PreviewIndexScreenState();
}

class _PreviewIndexScreenState extends ConsumerState<PreviewIndexScreen> {
  bool _opening = false;

  PreviewAuthenticationRepository get _auth =>
      ref.read(authenticationRepositoryProvider)
          as PreviewAuthenticationRepository;

  Future<void> _open(PreviewDestination destination) async {
    if (_opening) return;
    setState(() => _opening = true);
    await destination.prepare(ProviderScope.containerOf(context));
    if (!mounted) return;
    setState(() => _opening = false);
    context.go(destination.path);
  }

  @override
  Widget build(BuildContext context) {
    final locale = ref.watch(localeProvider);
    final themeMode = ref.watch(themeModeProvider);
    final theme = Theme.of(context);

    Widget section(PreviewGroup group, String title) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
          child: Text(title, style: theme.textTheme.titleMedium),
        ),
        for (final destination in PreviewDestination.values)
          if (destination.group == group)
            ListTile(
              key: PreviewIndexScreen.destinationKey(destination),
              enabled: !_opening,
              leading: SizedBox(
                width: 64,
                child: Text(destination.id, style: theme.textTheme.labelLarge),
              ),
              title: Text(destination.label),
              subtitle: Text(destination.path),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => _open(destination),
            ),
      ],
    );

    return Directionality(
      textDirection: TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(title: const Text('Red Hawks milestone preview')),
        body: ListView(
          padding: const EdgeInsets.only(bottom: 32),
          children: <Widget>[
            Card(
              margin: const EdgeInsets.all(16),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  'Simulated data only. No identity provider, API or Firebase '
                  'is contacted. Sign-in buttons finish after a short delay '
                  'with the outcome chosen below.',
                  style: theme.textTheme.bodyMedium,
                ),
              ),
            ),
            _Choice<AppLanguage>(
              label: 'Language',
              selected: AppLanguage.fromLocale(locale),
              values: AppLanguage.values,
              name: (language) => language.nativeName,
              onChanged: (language) =>
                  ref.read(localeProvider.notifier).setLanguage(language),
            ),
            _Choice<ThemeMode>(
              label: 'Theme',
              selected: themeMode,
              values: ThemeMode.values,
              name: (mode) => mode.name,
              onChanged: (mode) =>
                  ref.read(themeModeProvider.notifier).setMode(mode),
            ),
            _Choice<PreviewSignInOutcome>(
              label: 'Simulated sign-in outcome',
              selected: _auth.outcome,
              values: PreviewSignInOutcome.values,
              name: (outcome) => outcome.name,
              onChanged: (outcome) => setState(() => _auth.outcome = outcome),
            ),
            section(PreviewGroup.onboarding, 'Onboarding · PDF 0 – 0.7'),
            section(PreviewGroup.shell, 'Five-tab shell · PDF 1 – 5'),
            section(PreviewGroup.compatibility, 'Existing routes and links'),
          ],
        ),
      ),
    );
  }
}

class _Choice<T> extends StatelessWidget {
  const _Choice({
    required this.label,
    required this.selected,
    required this.values,
    required this.name,
    required this.onChanged,
  });

  final String label;
  final T selected;
  final List<T> values;
  final String Function(T value) name;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(label, style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: 6),
        SegmentedButton<T>(
          showSelectedIcon: false,
          segments: <ButtonSegment<T>>[
            for (final value in values)
              ButtonSegment<T>(value: value, label: Text(name(value))),
          ],
          selected: <T>{selected},
          onSelectionChanged: (selection) => onChanged(selection.first),
        ),
      ],
    ),
  );
}

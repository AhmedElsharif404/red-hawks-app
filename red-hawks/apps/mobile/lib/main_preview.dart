import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app/red_hawks_app.dart';
import 'core/theme/theme_controller.dart';
import 'preview/preview_destinations.dart';
import 'preview/preview_fixtures.dart';
import 'preview/preview_frame.dart';

/// Preview entry point: `flutter run -d chrome -t lib/main_preview.dart`.
///
/// Optional query: `?screen=0.3&locale=ar&theme=dark&signIn=cancel`.
/// Uses synthetic fixtures only; `lib/main.dart` never imports this file.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final query = Uri.base.queryParameters;
  final preferences = await SharedPreferences.getInstance();
  final destination = PreviewDestination.byId(query['screen']);
  final auth = PreviewAuthenticationRepository(
    outcome: PreviewSignInOutcome.parse(query['signIn']),
  );
  final container = ProviderContainer(
    overrides: previewOverrides(
      preferences: preferences,
      auth: auth,
      initialLocation: destination?.path ?? previewIndexPath,
    ),
  );

  final locale = query['locale'];
  if (locale != null) {
    await container
        .read(localeProvider.notifier)
        .setLanguage(AppLanguage.fromLanguageCode(locale));
  }
  final theme = ThemeMode.values.asNameMap()[query['theme']];
  if (theme != null) {
    await container.read(themeModeProvider.notifier).setMode(theme);
  }
  await destination?.prepare(container);

  runApp(
    UncontrolledProviderScope(
      container: container,
      child: PreviewFrame(auth: auth, child: const RedHawksApp()),
    ),
  );
}

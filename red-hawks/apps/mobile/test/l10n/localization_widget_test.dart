import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:red_hawks_mobile/core/storage/preferences.dart';
import 'package:red_hawks_mobile/core/theme/app_theme.dart';
import 'package:red_hawks_mobile/l10n/generated/app_localizations.dart';
import 'package:red_hawks_mobile/l10n/locale_controller.dart';
import 'package:red_hawks_mobile/shared/presentation/red_hawks_language_selector.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Arabic locale supplies RTL directionality', (tester) async {
    await tester.pumpWidget(
      _localizedApp(
        locale: const Locale('ar'),
        child: Builder(
          builder: (context) => Text(
            AppLocalizations.of(context).tabHome,
            key: const Key('localized-label'),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final element = tester.element(find.byKey(const Key('localized-label')));
    expect(Directionality.of(element), TextDirection.rtl);
    expect(find.text('الرئيسية'), findsOneWidget);
  });

  testWidgets('language selector persists and applies Arabic in place', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final preferences = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [sharedPreferencesProvider.overrideWithValue(preferences)],
        child: const _LocaleDrivenApp(),
      ),
    );
    await tester.tap(find.text('العربية'));
    await tester.pumpAndSettle();

    expect(
      preferences.getString(LocaleController.preferenceKey),
      AppLanguage.arabic.languageCode,
    );
    expect(
      Directionality.of(tester.element(find.byType(RedHawksLanguageSelector))),
      TextDirection.rtl,
    );
  });

  testWidgets('language selector supports 200 percent text scaling', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final preferences = await SharedPreferences.getInstance();
    await tester.binding.setSurfaceSize(const Size(360, 700));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      ProviderScope(
        overrides: [sharedPreferencesProvider.overrideWithValue(preferences)],
        child: _localizedApp(
          locale: const Locale('es'),
          child: const MediaQuery(
            data: MediaQueryData(textScaler: TextScaler.linear(2)),
            child: SingleChildScrollView(child: RedHawksLanguageSelector()),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.text('Español'), findsOneWidget);
  });
}

class _LocaleDrivenApp extends ConsumerWidget {
  const _LocaleDrivenApp();

  @override
  Widget build(BuildContext context, WidgetRef ref) => _localizedApp(
    locale: ref.watch(localeProvider),
    child: const RedHawksLanguageSelector(),
  );
}

Widget _localizedApp({required Locale locale, required Widget child}) =>
    MaterialApp(
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      theme: RedHawksTheme.light(),
      home: Scaffold(body: child),
    );

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:red_hawks_mobile/core/storage/preferences.dart';
import 'package:red_hawks_mobile/l10n/locale_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('defaults unknown or missing language values to English', () async {
    SharedPreferences.setMockInitialValues(<String, Object>{
      LocaleController.preferenceKey: 'unsupported',
    });
    final preferences = await SharedPreferences.getInstance();
    final container = _container(preferences);
    addTearDown(container.dispose);

    expect(container.read(localeProvider), fallbackLocale);
    expect(
      resolveAppLocale(const <Locale>[Locale('fr')], supportedAppLocales),
      fallbackLocale,
    );
  });

  test('changes and persists the selected app language', () async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final preferences = await SharedPreferences.getInstance();
    final container = _container(preferences);
    addTearDown(container.dispose);

    await container
        .read(localeProvider.notifier)
        .setLanguage(AppLanguage.arabic);

    expect(container.read(localeProvider), const Locale('ar'));
    expect(
      preferences.getString(LocaleController.preferenceKey),
      AppLanguage.arabic.languageCode,
    );
  });
}

ProviderContainer _container(SharedPreferences preferences) =>
    ProviderContainer(
      overrides: [sharedPreferencesProvider.overrideWithValue(preferences)],
    );

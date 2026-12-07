import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../core/storage/preferences.dart';

enum AppLanguage {
  english('en', 'English', TextDirection.ltr),
  spanish('es', 'Español', TextDirection.ltr),
  arabic('ar', 'العربية', TextDirection.rtl);

  const AppLanguage(this.languageCode, this.nativeName, this.textDirection);

  final String languageCode;
  final String nativeName;
  final TextDirection textDirection;

  Locale get locale => Locale(languageCode);

  static AppLanguage fromLocale(Locale locale) => values.firstWhere(
    (language) => language.languageCode == locale.languageCode,
    orElse: () => AppLanguage.english,
  );

  static AppLanguage fromLanguageCode(String? languageCode) =>
      values.firstWhere(
        (language) => language.languageCode == languageCode,
        orElse: () => AppLanguage.english,
      );
}

const fallbackLocale = Locale('en');
const supportedAppLocales = <Locale>[Locale('en'), Locale('es'), Locale('ar')];

final localeProvider = NotifierProvider<LocaleController, Locale>(
  LocaleController.new,
);

class LocaleController extends Notifier<Locale> {
  static const preferenceKey = 'appearance.locale';

  @override
  Locale build() {
    final value = ref.watch(sharedPreferencesProvider).getString(preferenceKey);
    return AppLanguage.fromLanguageCode(value).locale;
  }

  Future<void> setLanguage(AppLanguage language) async {
    state = language.locale;
    await ref
        .read(sharedPreferencesProvider)
        .setString(preferenceKey, language.languageCode);
  }

  Future<void> setLocale(Locale locale) async {
    await setLanguage(AppLanguage.fromLocale(locale));
  }
}

Locale resolveAppLocale(
  List<Locale>? preferredLocales,
  Iterable<Locale> supportedLocales,
) {
  if (preferredLocales == null || preferredLocales.isEmpty) {
    return fallbackLocale;
  }
  for (final preferred in preferredLocales) {
    for (final supported in supportedLocales) {
      if (preferred.languageCode == supported.languageCode) {
        return supported;
      }
    }
  }
  return fallbackLocale;
}

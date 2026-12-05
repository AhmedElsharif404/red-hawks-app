import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('English, Spanish, and Arabic catalogs contain identical keys', () {
    final catalogs = <String, Map<String, Object?>>{
      for (final locale in <String>['en', 'es', 'ar'])
        locale:
            jsonDecode(File('lib/l10n/app_$locale.arb').readAsStringSync())
                as Map<String, Object?>,
    };
    final englishKeys = _messageKeys(catalogs['en']!);

    expect(englishKeys.length, 315);
    expect(_messageKeys(catalogs['es']!), englishKeys);
    expect(_messageKeys(catalogs['ar']!), englishKeys);
    expect(
      englishKeys,
      containsAll(<String>{
        'welcomeTitle',
        'signInCollegeProvider',
        'signInGoogleProvider',
        'stateImportProgress',
        'tabHome',
        'tabConnect',
        'connectUnavailableMessage',
      }),
    );
    for (final catalog in catalogs.values) {
      for (final key in englishKeys) {
        expect(catalog[key], isNotEmpty, reason: '$key must be translated');
      }
    }
  });
}

Set<String> _messageKeys(Map<String, Object?> catalog) =>
    catalog.keys.where((key) => !key.startsWith('@')).toSet();

import 'package:flutter_test/flutter_test.dart';
import 'package:red_hawks_mobile/core/theme/app_theme.dart';

void main() {
  test('provides distinct accessible light and dark schemes', () {
    final light = RedHawksTheme.light();
    final dark = RedHawksTheme.dark();

    expect(light.brightness, isNot(dark.brightness));
    expect(light.colorScheme.primary, RedHawksColors.crimson);
    expect(dark.colorScheme.primary, RedHawksColors.crimson);
    expect(light.useMaterial3, isTrue);
    expect(dark.useMaterial3, isTrue);
  });
}

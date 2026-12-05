import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:red_hawks_mobile/core/theme/app_theme.dart';

void main() {
  test('provides distinct accessible light and dark schemes', () {
    final light = RedHawksTheme.light();
    final dark = RedHawksTheme.dark();

    expect(light.brightness, isNot(dark.brightness));
    expect(light.colorScheme.primary, RedHawksColors.crimson);
    expect(dark.colorScheme.primary, isNot(RedHawksColors.crimson));
    expect(light.useMaterial3, isTrue);
    expect(dark.useMaterial3, isTrue);
    expect(light.scaffoldBackgroundColor, isNot(dark.scaffoldBackgroundColor));
    expect(light.textTheme.headlineSmall?.fontFamily, 'Inter');
    expect(dark.textTheme.bodyMedium?.color, dark.colorScheme.onSurface);
    expect(
      _contrastRatio(RedHawksColors.crimson, Colors.white),
      greaterThanOrEqualTo(4.5),
    );
    expect(
      _contrastRatio(dark.colorScheme.primary, dark.colorScheme.onPrimary),
      greaterThanOrEqualTo(4.5),
    );
  });

  test('uses the approved token sizes for controls and surfaces', () {
    final theme = RedHawksTheme.light();
    final minimumSize = theme.filledButtonTheme.style?.minimumSize?.resolve(
      <WidgetState>{},
    );
    final cardShape = theme.cardTheme.shape as RoundedRectangleBorder?;

    expect(minimumSize?.height, RedHawksSizes.buttonHeight);
    expect(theme.materialTapTargetSize, MaterialTapTargetSize.padded);
    expect(
      cardShape?.borderRadius,
      BorderRadius.circular(RedHawksRadii.medium),
    );
  });
}

double _contrastRatio(Color first, Color second) {
  final lighter = first.computeLuminance() > second.computeLuminance()
      ? first
      : second;
  final darker = identical(lighter, first) ? second : first;
  return (lighter.computeLuminance() + 0.05) /
      (darker.computeLuminance() + 0.05);
}

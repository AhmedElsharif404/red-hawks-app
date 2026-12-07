import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:red_hawks_mobile/core/theme/app_theme.dart';
import 'package:red_hawks_mobile/l10n/generated/app_localizations.dart';
import 'package:red_hawks_mobile/shared/presentation/red_hawks_brand.dart';
import 'package:red_hawks_mobile/shared/presentation/red_hawks_buttons.dart';

void main() {
  testWidgets('brand exposes one meaningful localized semantics label', (
    tester,
  ) async {
    await tester.pumpWidget(_app(child: const Center(child: RedHawksBrand())));

    expect(
      find.bySemanticsLabel('LaGuardia Red Hawks student success'),
      findsOneWidget,
    );
    expect(find.text('LAGUARDIA'), findsOneWidget);
    expect(find.text('RED HAWKS'), findsOneWidget);
  });

  testWidgets('shared primary control has an accessible 48 pixel target', (
    tester,
  ) async {
    var pressed = false;
    await tester.pumpWidget(
      _app(
        child: Center(
          child: RedHawksPrimaryButton(
            label: 'Continue',
            onPressed: () => pressed = true,
          ),
        ),
      ),
    );

    expect(find.bySemanticsLabel('Continue'), findsOneWidget);
    expect(
      tester.getSize(find.byType(FilledButton)).height,
      greaterThanOrEqualTo(RedHawksSizes.minimumTouchTarget),
    );

    await tester.tap(find.byType(FilledButton));
    expect(pressed, isTrue);
  });
}

Widget _app({required Widget child}) => MaterialApp(
  locale: const Locale('en'),
  supportedLocales: AppLocalizations.supportedLocales,
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  theme: RedHawksTheme.light(),
  home: Scaffold(body: child),
);

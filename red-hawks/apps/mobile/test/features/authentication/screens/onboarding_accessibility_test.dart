import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:red_hawks_mobile/shared/domain/models.dart';

import '../support/onboarding_harness.dart';

typedef _Screen = ({String location, AuthSession? session, bool pending});

const _screens = <String, _Screen>{
  '0 Welcome': (location: '/welcome', session: null, pending: false),
  '0.1 Sign In': (location: '/sign-in', session: null, pending: false),
  '0.2 Create Account': (
    location: '/create-account',
    session: null,
    pending: false,
  ),
  '0.3 Verify Email': (
    location: '/verify-email',
    session: null,
    pending: false,
  ),
  '0.3.1 Verification Resent': (
    location: '/verify-email/resent',
    session: null,
    pending: false,
  ),
  '0.4 Change Email': (
    location: '/verify-email/change',
    session: null,
    pending: false,
  ),
  '0.6 Reset Password': (
    location: '/reset-password',
    session: null,
    pending: false,
  ),
  '0.7 Choose Language': (location: '/language', session: null, pending: false),
};

Future<OnboardingHarness> _pump(
  WidgetTester tester,
  String location, {
  AuthSession? session,
  bool pending = false,
  String? localeCode,
  double textScale = 1,
  ThemeMode themeMode = ThemeMode.light,
}) {
  usePhoneSurface(tester);
  return pumpOnboarding(
    tester,
    initialLocation: location,
    restoredSession: session,
    localeCode: localeCode,
    textScale: textScale,
    themeMode: themeMode,
    arrange: (h) {
      h.flowController.rememberEmail('student@example.edu');
      if (pending) h.flowController.markAccountReady();
    },
  );
}

void main() {
  final screens = <String, _Screen>{
    ..._screens,
    '0.5 Optional Preferences': (
      location: '/onboarding/preferences',
      session: testSession,
      pending: true,
    ),
  };

  for (final MapEntry(key: name, value: screen) in screens.entries) {
    group(name, () {
      testWidgets('meets tap-target and label guidelines', (tester) async {
        final semantics = tester.ensureSemantics();
        final harness = await _pump(
          tester,
          screen.location,
          session: screen.session,
          pending: screen.pending,
        );
        expect(Uri.parse(harness.location).path, screen.location);

        await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
        await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        await expectLater(tester, meetsGuideline(textContrastGuideline));
        semantics.dispose();
      });

      testWidgets('lays out right-to-left in Arabic at 200% text', (
        tester,
      ) async {
        await _pump(
          tester,
          screen.location,
          session: screen.session,
          pending: screen.pending,
          localeCode: 'ar',
          textScale: 2,
        );

        expect(tester.takeException(), isNull);
        final scaffold = tester.element(find.byType(Scaffold).first);
        expect(Directionality.of(scaffold), TextDirection.rtl);
      });

      testWidgets('renders in dark mode at 200% text', (tester) async {
        await _pump(
          tester,
          screen.location,
          session: screen.session,
          pending: screen.pending,
          textScale: 2,
          themeMode: ThemeMode.dark,
        );

        expect(tester.takeException(), isNull);
      });
    });
  }
}

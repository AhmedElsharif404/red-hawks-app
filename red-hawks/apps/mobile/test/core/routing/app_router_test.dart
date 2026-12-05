import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:red_hawks_mobile/app/app_shell.dart';
import 'package:red_hawks_mobile/app/red_hawks_app.dart';
import 'package:red_hawks_mobile/core/routing/app_router.dart';
import 'package:red_hawks_mobile/features/authentication/application/authentication_controller.dart';
import 'package:red_hawks_mobile/features/authentication/presentation/onboarding_keys.dart';
import 'package:red_hawks_mobile/features/more/presentation/more_screen.dart';
import 'package:red_hawks_mobile/features/more/presentation/unavailable_feature_screen.dart';
import 'package:red_hawks_mobile/preview/preview_destinations.dart';
import 'package:red_hawks_mobile/preview/preview_fixtures.dart';
import 'package:red_hawks_mobile/preview/preview_index_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _App {
  _App(this.container, this.auth);

  final ProviderContainer container;
  final PreviewAuthenticationRepository auth;

  GoRouter get router => container.read(appRouterProvider);

  /// Location of the top page, including pages opened with `push`.
  String get location {
    final config = router.routerDelegate.currentConfiguration;
    final top = config.isEmpty ? null : config.last;
    final uri = top is ImperativeRouteMatch ? top.matches.uri : config.uri;
    return uri.toString();
  }

  bool get signedIn =>
      container.read(authenticationControllerProvider).value != null;
}

Future<_App> _pump(
  WidgetTester tester, {
  String initialLocation = '/splash',
  bool signedIn = false,
  String? locale,
}) async {
  tester.view
    ..physicalSize = const Size(390, 844) * 3
    ..devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  SharedPreferences.setMockInitialValues(<String, Object>{
    'appearance.theme_mode': 'light',
    'appearance.locale': ?locale,
  });
  final preferences = await SharedPreferences.getInstance();
  final auth = PreviewAuthenticationRepository(
    signedIn: signedIn,
    delay: Duration.zero,
  );
  final container = ProviderContainer(
    overrides: previewOverrides(
      preferences: preferences,
      auth: auth,
      initialLocation: initialLocation,
      api: PreviewApiClient(now: DateTime(2026, 12, 5, 9)),
    ),
  );
  addTearDown(container.dispose);
  await tester.pumpWidget(
    UncontrolledProviderScope(container: container, child: const RedHawksApp()),
  );
  await tester.pumpAndSettle();
  return _App(container, auth);
}

Future<void> _tap(WidgetTester tester, Finder finder) async {
  if (finder.evaluate().isEmpty) {
    await tester.scrollUntilVisible(
      finder,
      200,
      scrollable: find.byType(Scrollable).first,
    );
  }
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

Future<void> _go(WidgetTester tester, _App app, String location) async {
  app.router.go(location);
  await tester.pumpAndSettle();
}

Future<void> _back(WidgetTester tester, _App app) async {
  app.router.pop();
  await tester.pumpAndSettle();
}

int _selectedTab(WidgetTester tester) =>
    tester.widget<NavigationBar>(find.byType(NavigationBar)).selectedIndex;

void main() {
  group('signed-out routing', () {
    testWidgets('cold start opens Welcome', (tester) async {
      final app = await _pump(tester);
      expect(app.location, '/welcome');
      expect(find.byKey(OnboardingKeys.welcomeGetStarted), findsOneWidget);
    });

    testWidgets('/sign-in links still open Sign in', (tester) async {
      final app = await _pump(tester, initialLocation: '/sign-in');
      expect(app.location, '/sign-in');
      expect(find.byKey(OnboardingKeys.signInCollege), findsOneWidget);
    });

    testWidgets('private routes redirect to sign-in with a safe return', (
      tester,
    ) async {
      final app = await _pump(tester);
      for (final path in <String>[
        '/courses/csc-101',
        '/calendar',
        '/connect',
        '/more',
        '/ask?courseId=csc-101',
        '/settings',
        '/notifications',
        '/assignments',
      ]) {
        await _go(tester, app, path);
        expect(
          app.location,
          '/sign-in?from=${Uri.encodeQueryComponent(path)}',
          reason: path,
        );
      }
      await _go(tester, app, '/home');
      expect(app.location, '/welcome');
    });

    testWidgets('unsafe return targets are dropped', (tester) async {
      final app = await _pump(
        tester,
        initialLocation: '/sign-in?from=https%3A%2F%2Fevil.example',
      );
      await _tap(tester, find.byKey(OnboardingKeys.signInCollege));
      expect(app.location, '/home');
    });
  });

  group('deep-link restoration', () {
    testWidgets('course link resumes after sign-in and Back reaches Courses', (
      tester,
    ) async {
      final app = await _pump(tester, initialLocation: '/courses/csc-101');
      expect(app.location, '/sign-in?from=%2Fcourses%2Fcsc-101');
      await _tap(tester, find.byKey(OnboardingKeys.signInCollege));
      expect(app.location, '/courses/csc-101');
      expect(find.text('Principles of Computer Science'), findsOneWidget);
      expect(_selectedTab(tester), ShellTab.courses.index);
      await _back(tester, app);
      expect(app.location, '/courses');
    });

    testWidgets('signed-in visits to onboarding pages continue to the app', (
      tester,
    ) async {
      final app = await _pump(tester, signedIn: true);
      expect(app.location, '/home');
      await _go(tester, app, '/welcome');
      expect(app.location, '/home');
      await _go(tester, app, '/sign-in?from=%2Fcalendar');
      expect(app.location, '/calendar');
    });

    testWidgets('notification opens its course deep link', (tester) async {
      final app = await _pump(tester, signedIn: true);
      await _tap(tester, find.byTooltip('Notifications'));
      expect(app.location, '/notifications');
      await _tap(tester, find.text('MAT 201 Homework 6 is due soon'));
      expect(app.location, '/courses/mat-201');
      expect(find.text('Calculus I'), findsWidgets);
      await _back(tester, app);
      expect(app.location, '/notifications');
    });

    testWidgets('More bell opens notifications over the More tab', (
      tester,
    ) async {
      final app = await _pump(tester, signedIn: true);
      await _tap(tester, find.byKey(ShellTab.more.key));
      await _tap(tester, find.byKey(MoreKeys.notifications));
      expect(app.location, '/notifications');
      await _tap(tester, find.text('CSC 101 midterm time is still TBD'));
      expect(app.location, '/courses/csc-101');
      await _back(tester, app);
      await _back(tester, app);
      expect(app.location, '/more');
    });

    testWidgets('Home upcoming item opens its course', (tester) async {
      final app = await _pump(tester, signedIn: true);
      await _tap(tester, find.text('CSC 101 midterm'));
      expect(app.location, '/courses/csc-101');
      await _back(tester, app);
      expect(app.location, '/home');
    });
  });

  group('five-tab shell', () {
    testWidgets('shows Home, Courses, Calendar, Connect and More only', (
      tester,
    ) async {
      await _pump(tester, signedIn: true);
      final bar = tester.widget<NavigationBar>(find.byType(NavigationBar));
      expect(bar.destinations, hasLength(5));
      for (final tab in ShellTab.values) {
        expect(find.byKey(tab.key), findsOneWidget);
      }
      for (final label in <String>['Home', 'Courses', 'Calendar']) {
        expect(
          find.descendant(
            of: find.byType(NavigationBar),
            matching: find.text(label),
          ),
          findsOneWidget,
        );
      }
      expect(find.text('Connect'), findsOneWidget);
      expect(find.text('More'), findsOneWidget);
      expect(find.text('Ask AI'), findsNothing);
      expect(
        find.descendant(
          of: find.byType(NavigationBar),
          matching: find.text('Settings'),
        ),
        findsNothing,
      );
    });

    testWidgets('tab switching keeps each back stack; reselect pops to root', (
      tester,
    ) async {
      final app = await _pump(tester, signedIn: true);
      await _tap(tester, find.byKey(ShellTab.courses.key));
      expect(app.location, '/courses');
      await _tap(tester, find.text('Principles of Computer Science'));
      expect(app.location, '/courses/csc-101');

      await _tap(tester, find.byKey(ShellTab.calendar.key));
      expect(app.location, '/calendar');
      await _tap(tester, find.byKey(ShellTab.courses.key));
      expect(app.location, '/courses/csc-101');

      await _tap(tester, find.byKey(ShellTab.courses.key));
      expect(app.location, '/courses');
    });

    testWidgets('Arabic labels render right to left', (tester) async {
      await _pump(tester, signedIn: true, locale: 'ar');
      for (final label in <String>[
        'الرئيسية',
        'المقررات',
        'التقويم',
        'التواصل',
        'المزيد',
      ]) {
        expect(find.text(label), findsOneWidget);
      }
      expect(
        Directionality.of(tester.element(find.byType(NavigationBar))),
        TextDirection.rtl,
      );
    });

    testWidgets('wide layouts use a navigation rail', (tester) async {
      await _pump(tester, signedIn: true);
      tester.view.physicalSize = const Size(1024, 768) * 3;
      await tester.pumpAndSettle();
      expect(find.byType(NavigationRail), findsOneWidget);
      expect(find.byType(NavigationBar), findsNothing);
    });
  });

  group('compatibility routes', () {
    testWidgets('/ask keeps the shell and Ask Your Syllabus is pushed', (
      tester,
    ) async {
      final app = await _pump(tester, signedIn: true);
      await _go(tester, app, '/ask?courseId=csc-101');
      expect(find.text('Ask Your Syllabus'), findsOneWidget);
      expect(_selectedTab(tester), ShellTab.courses.index);

      await _go(tester, app, '/courses/csc-101');
      await _tap(tester, find.text('Ask syllabus'));
      expect(app.location, '/ask?courseId=csc-101');
      await _back(tester, app);
      expect(app.location, '/courses/csc-101');
    });

    testWidgets('/settings still works and opens from More', (tester) async {
      final app = await _pump(tester, signedIn: true);
      await _go(tester, app, '/settings');
      expect(find.widgetWithText(AppBar, 'Settings'), findsOneWidget);
      expect(_selectedTab(tester), ShellTab.more.index);

      await _go(tester, app, '/more');
      await _tap(tester, find.byKey(MoreKeys.profile));
      expect(app.location, '/settings');
      await _back(tester, app);
      expect(app.location, '/more');

      await _tap(tester, find.byKey(MoreKeys.accessibility));
      expect(app.location, '/settings');
    });
  });

  group('Connect and More', () {
    testWidgets('Connect shows an honest unavailable state', (tester) async {
      final app = await _pump(tester, signedIn: true);
      await _tap(tester, find.byKey(ShellTab.connect.key));
      expect(app.location, '/connect');
      expect(find.byKey(const Key('connect.unavailable')), findsOneWidget);
      await _tap(tester, find.text('Explore campus support'));
      expect(app.location, '/more/campus-resources');
      expect(_selectedTab(tester), ShellTab.more.index);
    });

    testWidgets('unbuilt More destinations say they are unavailable', (
      tester,
    ) async {
      final app = await _pump(tester, signedIn: true, initialLocation: '/more');
      await _go(tester, app, '/more');
      final tiles = <UnavailableFeature, Key>{
        UnavailableFeature.progress: MoreKeys.progress,
        UnavailableFeature.campusResources: MoreKeys.campusResources,
        UnavailableFeature.tutoring: MoreKeys.tutoring,
        UnavailableFeature.help: MoreKeys.help,
      };
      for (final MapEntry(key: feature, value: tile) in tiles.entries) {
        await _tap(tester, find.byKey(tile));
        expect(app.location, feature.path);
        expect(
          find.byKey(Key('more.unavailable.${feature.segment}')),
          findsOneWidget,
        );
        await _back(tester, app);
        expect(app.location, '/more');
      }
    });

    testWidgets('sign-out asks first, then protects private routes', (
      tester,
    ) async {
      final app = await _pump(tester, signedIn: true);
      await _go(tester, app, '/more');

      await _tap(tester, find.byKey(MoreKeys.signOut));
      await _tap(tester, find.byKey(MoreKeys.signOutCancel));
      expect(app.signedIn, isTrue);
      expect(app.location, '/more');

      await _tap(tester, find.byKey(MoreKeys.signOut));
      await _tap(tester, find.byKey(MoreKeys.signOutConfirm));
      expect(app.signedIn, isFalse);
      expect(app.auth.signedIn, isFalse);
      expect(app.location, startsWith('/sign-in'));

      await _go(tester, app, '/courses/csc-101');
      expect(app.location, '/sign-in?from=%2Fcourses%2Fcsc-101');
      await _go(tester, app, '/home');
      expect(app.location, '/welcome');
    });
  });

  group('onboarding through the app router', () {
    testWidgets('happy path: Welcome → create account → preferences → Home', (
      tester,
    ) async {
      final app = await _pump(tester);
      await _tap(tester, find.byKey(OnboardingKeys.welcomeGetStarted));
      expect(app.location, '/create-account');
      await _tap(tester, find.byKey(OnboardingKeys.createSubmit));
      expect(app.location, '/onboarding/preferences');
      await _tap(tester, find.byKey(OnboardingKeys.preferencesSkip));
      expect(app.location, '/home');
      expect(find.byType(AppShell), findsOneWidget);
    });

    testWidgets('cancelled sign-in stays signed out on Sign in', (
      tester,
    ) async {
      final app = await _pump(tester, initialLocation: '/sign-in');
      app.auth.outcome = PreviewSignInOutcome.cancel;
      await _tap(tester, find.byKey(OnboardingKeys.signInCollege));
      expect(app.signedIn, isFalse);
      expect(app.location, '/sign-in');
    });

    testWidgets('cancelled registration goes to email verification', (
      tester,
    ) async {
      final app = await _pump(tester, initialLocation: '/create-account');
      app.auth.outcome = PreviewSignInOutcome.cancel;
      await _tap(tester, find.byKey(OnboardingKeys.createSubmit));
      expect(app.signedIn, isFalse);
      expect(app.location, '/verify-email');
    });

    testWidgets('Back from Sign in returns to Welcome', (tester) async {
      final app = await _pump(tester);
      await _tap(tester, find.byKey(OnboardingKeys.welcomeSignIn));
      expect(app.location, startsWith('/sign-in'));
      await _tap(tester, find.byKey(OnboardingKeys.back));
      expect(app.location, '/welcome');
    });
  });

  group('preview entry point', () {
    testWidgets('index opens milestone screens with simulated state', (
      tester,
    ) async {
      final app = await _pump(tester, initialLocation: previewIndexPath);
      expect(find.byType(PreviewIndexScreen), findsOneWidget);
      expect(find.textContaining('Simulated data only'), findsOneWidget);

      await _tap(
        tester,
        find.byKey(
          PreviewIndexScreen.destinationKey(PreviewDestination.signIn),
        ),
      );
      expect(app.location, '/sign-in');

      await _go(tester, app, previewIndexPath);
      await _tap(
        tester,
        find.byKey(PreviewIndexScreen.destinationKey(PreviewDestination.more)),
      );
      expect(app.location, '/more');
      expect(app.signedIn, isTrue);
    });

    test('every PDF screen has a preview destination', () {
      expect(PreviewDestination.values.map((d) => d.id), <String>[
        '0',
        '0.1',
        '0.2',
        '0.3',
        '0.3.1',
        '0.4',
        '0.5',
        '0.6',
        '0.7',
        '1',
        '2',
        '3',
        '4',
        '5',
        'course',
        'ask',
        'settings',
        'notifications',
      ]);
    });

    test('production entry point never reaches preview code', () {
      final seen = <String>{};
      final pending = <String>['lib/main.dart'];
      final import = RegExp(
        r'''^(?:import|export)\s+'([^']+)';''',
        multiLine: true,
      );
      while (pending.isNotEmpty) {
        final path = pending.removeLast();
        if (!seen.add(path)) continue;
        final source = File(path).readAsStringSync();
        for (final match in import.allMatches(source)) {
          final target = match.group(1)!;
          final String resolved;
          if (target.startsWith('package:red_hawks_mobile/')) {
            resolved =
                'lib/${target.substring('package:red_hawks_mobile/'.length)}';
          } else if (target.contains(':')) {
            continue;
          } else {
            resolved = File(path).parent.uri.resolve(target).path;
          }
          pending.add(
            resolved.startsWith('/') ? resolved.substring(1) : resolved,
          );
        }
      }
      expect(seen, contains('lib/core/routing/app_router.dart'));
      expect(seen.where((path) => path.contains('preview')), isEmpty);
    });
  });
}

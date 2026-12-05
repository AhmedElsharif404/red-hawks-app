import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:red_hawks_mobile/features/authentication/application/onboarding_flow_controller.dart';
import 'package:red_hawks_mobile/features/authentication/presentation/onboarding_paths.dart';
import 'package:red_hawks_mobile/shared/domain/models.dart';

import 'support/onboarding_harness.dart';

const _signedOut = AsyncData<AuthSession?>(null);
final _signedIn = AsyncData<AuthSession?>(testSession);
const _flow = OnboardingFlowState();
const _pendingPreferences = OnboardingFlowState(preferencesPending: true);

String? _redirect(
  String location, {
  AsyncValue<AuthSession?> auth = _signedOut,
  OnboardingFlowState flow = _flow,
}) => onboardingRedirect(auth: auth, flow: flow, location: Uri.parse(location));

void main() {
  group('while the session is restoring', () {
    test('holds on splash and remembers the requested location', () {
      const loading = AsyncLoading<AuthSession?>();
      expect(_redirect('/splash', auth: loading), isNull);
      expect(
        _redirect('/courses/9', auth: loading),
        '/splash?from=%2Fcourses%2F9',
      );
      expect(
        _redirect('/create-account', auth: loading),
        '/splash?from=%2Fcreate-account',
      );
      expect(_redirect('/https:/evil', auth: loading), '/splash');
    });
  });

  group('signed out', () {
    test('allows every public onboarding screen and the language chooser', () {
      for (final path in <String>[
        ...OnboardingPaths.signedOutOnly,
        OnboardingPaths.chooseLanguage,
      ]) {
        expect(_redirect(path), isNull, reason: path);
      }
    });

    test('sends splash and Home to Welcome', () {
      expect(_redirect('/splash'), '/welcome');
      expect(_redirect('/splash?from=%2Fhome'), '/welcome');
      expect(_redirect('/home'), '/welcome');
    });

    test('resumes a restored onboarding location after splash', () {
      expect(_redirect('/splash?from=%2Fcreate-account'), '/create-account');
      expect(_redirect('/splash?from=%2Flanguage'), '/language');
    });

    test('protects app routes and preserves sanitized deep-link intent', () {
      expect(_redirect('/courses/42'), '/sign-in?from=%2Fcourses%2F42');
      expect(
        _redirect('/splash?from=%2Fcourses%2F42'),
        '/sign-in?from=%2Fcourses%2F42',
      );
      expect(_redirect('/courses/42?code=leak'), '/sign-in');
      expect(_redirect('/onboarding/preferences'), '/sign-in');
    });
  });

  group('signed in', () {
    test('leaves signed-out-only screens for the return path or Home', () {
      expect(_redirect('/sign-in', auth: _signedIn), '/home');
      expect(
        _redirect('/sign-in?from=%2Fcourses%2F42', auth: _signedIn),
        '/courses/42',
      );
      expect(
        _redirect('/sign-in?from=https%3A%2F%2Fevil.example', auth: _signedIn),
        '/home',
      );
      expect(
        _redirect('/splash?from=%2Fcourses%2F42', auth: _signedIn),
        '/courses/42',
      );
      expect(_redirect('/splash?from=%2Fsign-in', auth: _signedIn), '/home');
      expect(_redirect('/onboarding/preferences', auth: _signedIn), '/home');
    });

    test('allows app routes and the language chooser', () {
      expect(_redirect('/courses/42', auth: _signedIn), isNull);
      expect(_redirect('/language?from=%2Fhome', auth: _signedIn), isNull);
    });

    test('routes a new account through optional preferences first', () {
      expect(
        _redirect(
          '/create-account',
          auth: _signedIn,
          flow: _pendingPreferences,
        ),
        '/onboarding/preferences',
      );
      expect(
        _redirect(
          '/create-account?from=%2Fcourses%2F7',
          auth: _signedIn,
          flow: _pendingPreferences,
        ),
        '/onboarding/preferences?from=%2Fcourses%2F7',
      );
      expect(
        _redirect('/courses/7', auth: _signedIn, flow: _pendingPreferences),
        '/onboarding/preferences?from=%2Fcourses%2F7',
      );
      expect(
        _redirect(
          '/onboarding/preferences',
          auth: _signedIn,
          flow: _pendingPreferences,
        ),
        isNull,
      );
      expect(
        _redirect('/language', auth: _signedIn, flow: _pendingPreferences),
        isNull,
      );
    });
  });
}

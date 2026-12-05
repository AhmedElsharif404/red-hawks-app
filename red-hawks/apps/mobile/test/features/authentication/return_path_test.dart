import 'package:flutter_test/flutter_test.dart';
import 'package:red_hawks_mobile/features/authentication/application/return_path.dart';

void main() {
  group('ReturnPath.sanitize', () {
    test('keeps in-app destinations with harmless query parameters', () {
      expect(ReturnPath.sanitize('/courses/42'), '/courses/42');
      expect(
        ReturnPath.sanitize('/assignments?courseId=abc'),
        '/assignments?courseId=abc',
      );
      expect(ReturnPath.sanitize(' /home '), '/home');
    });

    test('rejects external, scheme-relative, and malformed locations', () {
      for (final value in <String?>[
        null,
        '',
        'courses/42',
        'https://evil.example/courses',
        '//evil.example/home',
        r'/\evil.example',
        'javascript:alert(1)',
        '/courses/../settings',
        '/courses/%2E%2E/settings',
        '/%2F%2Fevil.example',
        '/home#fragment',
        '/home\n',
        '/unknown-root',
        '/',
        '/${'a' * 600}',
      ]) {
        expect(ReturnPath.sanitize(value), isNull, reason: '$value');
      }
    });

    test('rejects credential-bearing or identity parameters', () {
      for (final key in <String>[
        'code',
        'state',
        'access_token',
        'ID_TOKEN',
        'refresh_token',
        'password',
        'login_hint',
        'email',
      ]) {
        expect(ReturnPath.sanitize('/home?$key=value'), isNull, reason: key);
      }
    });

    test('accepts onboarding entry points only when allowed', () {
      expect(ReturnPath.sanitize('/welcome'), isNull);
      expect(
        ReturnPath.sanitize('/welcome', allowOnboarding: true),
        '/welcome',
      );
      expect(
        ReturnPath.sanitize(
          '/onboarding/preferences?from=%2Fcourses%2F1',
          allowOnboarding: true,
        ),
        '/onboarding/preferences?from=%2Fcourses%2F1',
      );
    });
  });
}

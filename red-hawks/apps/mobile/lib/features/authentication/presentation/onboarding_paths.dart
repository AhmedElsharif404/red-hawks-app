import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../shared/domain/models.dart';
import '../application/onboarding_flow_controller.dart';
import '../application/return_path.dart';

abstract final class OnboardingPaths {
  static const splash = '/splash';
  static const home = '/home';

  static const welcome = '/welcome';
  static const signIn = '/sign-in';
  static const createAccount = '/create-account';
  static const verifyEmail = '/verify-email';
  static const verificationResent = '/verify-email/resent';
  static const changeEmail = '/verify-email/change';
  static const preferences = '/onboarding/preferences';
  static const resetPassword = '/reset-password';
  static const chooseLanguage = '/language';

  static const returnParameter = 'from';

  /// Reachable only while signed out; signed-in visits continue to the app.
  static const signedOutOnly = <String>{
    welcome,
    signIn,
    createAccount,
    verifyEmail,
    verificationResent,
    changeEmail,
    resetPassword,
  };

  static String withReturn(String path, String? returnTo) => returnTo == null
      ? path
      : Uri(
          path: path,
          queryParameters: <String, String>{returnParameter: returnTo},
        ).toString();

  static String? returnFrom(Uri location, {bool allowOnboarding = false}) =>
      ReturnPath.sanitize(
        location.queryParameters[returnParameter],
        allowOnboarding: allowOnboarding,
      );
}

/// Refresh the router on this, not the whole flow, or refreshes can undo pops.
final onboardingRedirectTrigger = onboardingFlowProvider.select(
  (flow) => flow.preferencesPending,
);

/// Onboarding redirect policy for the app router's `redirect` callback.
String? onboardingRedirect({
  required AsyncValue<AuthSession?> auth,
  required OnboardingFlowState flow,
  required Uri location,
}) {
  final path = location.path;
  final requested = location.toString();

  if (auth.isLoading) {
    if (path == OnboardingPaths.splash) return null;
    return OnboardingPaths.withReturn(
      OnboardingPaths.splash,
      ReturnPath.sanitize(requested, allowOnboarding: true),
    );
  }

  final fromSplash = path == OnboardingPaths.splash
      ? OnboardingPaths.returnFrom(location, allowOnboarding: true)
      : null;

  if (auth.value == null) {
    if (path == OnboardingPaths.splash) {
      if (fromSplash == null) return OnboardingPaths.welcome;
      final target = Uri.parse(fromSplash);
      if (OnboardingPaths.signedOutOnly.contains(target.path) ||
          target.path == OnboardingPaths.chooseLanguage) {
        return fromSplash;
      }
      return _signInFor(target);
    }
    if (OnboardingPaths.signedOutOnly.contains(path) ||
        path == OnboardingPaths.chooseLanguage) {
      return null;
    }
    if (path == OnboardingPaths.preferences) return OnboardingPaths.signIn;
    return _signInFor(location);
  }

  final returnTo = path == OnboardingPaths.splash
      ? ReturnPath.sanitize(fromSplash)
      : OnboardingPaths.returnFrom(location);

  if (flow.preferencesPending) {
    if (path == OnboardingPaths.preferences ||
        path == OnboardingPaths.chooseLanguage) {
      return null;
    }
    final continueTo =
        returnTo ??
        (OnboardingPaths.signedOutOnly.contains(path) ||
                path == OnboardingPaths.splash
            ? null
            : ReturnPath.sanitize(requested));
    return OnboardingPaths.withReturn(OnboardingPaths.preferences, continueTo);
  }

  if (path == OnboardingPaths.splash ||
      path == OnboardingPaths.preferences ||
      OnboardingPaths.signedOutOnly.contains(path)) {
    return returnTo ?? OnboardingPaths.home;
  }
  return null;
}

String _signInFor(Uri target) {
  if (target.path == '/' || target.path == OnboardingPaths.home) {
    return OnboardingPaths.welcome;
  }
  return OnboardingPaths.withReturn(
    OnboardingPaths.signIn,
    ReturnPath.sanitize(target.toString()),
  );
}

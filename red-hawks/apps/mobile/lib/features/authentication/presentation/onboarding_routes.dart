import 'package:go_router/go_router.dart';

import 'change_email_screen.dart';
import 'choose_language_screen.dart';
import 'create_account_screen.dart';
import 'onboarding_paths.dart';
import 'optional_preferences_screen.dart';
import 'reset_password_screen.dart';
import 'sign_in_screen.dart';
import 'verification_resent_screen.dart';
import 'verify_email_screen.dart';
import 'welcome_screen.dart';

export 'onboarding_paths.dart';

abstract final class OnboardingRouteNames {
  static const welcome = 'onboarding-welcome';
  static const signIn = 'onboarding-sign-in';
  static const createAccount = 'onboarding-create-account';
  static const verifyEmail = 'onboarding-verify-email';
  static const verificationResent = 'onboarding-verification-resent';
  static const changeEmail = 'onboarding-change-email';
  static const preferences = 'onboarding-preferences';
  static const resetPassword = 'onboarding-reset-password';
  static const chooseLanguage = 'onboarding-choose-language';
}

/// Screens 0–0.7, outside the shell; they replace the current `/sign-in` route.
List<RouteBase> onboardingRoutes() => <RouteBase>[
  GoRoute(
    path: OnboardingPaths.welcome,
    name: OnboardingRouteNames.welcome,
    builder: (context, state) => const WelcomeScreen(),
  ),
  GoRoute(
    path: OnboardingPaths.signIn,
    name: OnboardingRouteNames.signIn,
    builder: (context, state) =>
        SignInScreen(returnTo: OnboardingPaths.returnFrom(state.uri)),
  ),
  GoRoute(
    path: OnboardingPaths.createAccount,
    name: OnboardingRouteNames.createAccount,
    builder: (context, state) =>
        CreateAccountScreen(returnTo: OnboardingPaths.returnFrom(state.uri)),
  ),
  GoRoute(
    path: OnboardingPaths.verifyEmail,
    name: OnboardingRouteNames.verifyEmail,
    builder: (context, state) => const VerifyEmailScreen(),
    routes: <RouteBase>[
      GoRoute(
        path: 'resent',
        name: OnboardingRouteNames.verificationResent,
        builder: (context, state) => const VerificationResentScreen(),
      ),
      GoRoute(
        path: 'change',
        name: OnboardingRouteNames.changeEmail,
        builder: (context, state) => const ChangeEmailScreen(),
      ),
    ],
  ),
  GoRoute(
    path: OnboardingPaths.preferences,
    name: OnboardingRouteNames.preferences,
    builder: (context, state) => OptionalPreferencesScreen(
      returnTo: OnboardingPaths.returnFrom(state.uri),
    ),
  ),
  GoRoute(
    path: OnboardingPaths.resetPassword,
    name: OnboardingRouteNames.resetPassword,
    builder: (context, state) => const ResetPasswordScreen(),
  ),
  GoRoute(
    path: OnboardingPaths.chooseLanguage,
    name: OnboardingRouteNames.chooseLanguage,
    builder: (context, state) => ChooseLanguageScreen(
      entryPoint: OnboardingPaths.returnFrom(state.uri, allowOnboarding: true),
    ),
  ),
];

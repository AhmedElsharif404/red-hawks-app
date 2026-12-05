import 'package:material_ui/material_ui.dart';

abstract final class OnboardingKeys {
  static const back = Key('onboarding.back');
  static const status = Key('onboarding.status');
  static const statusAction = Key('onboarding.status.action');

  static const welcomeLanguagePill = Key('onboarding.welcome.languagePill');
  static const welcomeGetStarted = Key('onboarding.welcome.getStarted');
  static const welcomeSignIn = Key('onboarding.welcome.signIn');
  static const welcomeChooseLanguage = Key('onboarding.welcome.chooseLanguage');

  static const signInCollege = Key('onboarding.signIn.college');
  static const signInGoogle = Key('onboarding.signIn.google');
  static const signInForgotPassword = Key('onboarding.signIn.forgotPassword');
  static const signInCreateAccount = Key('onboarding.signIn.createAccount');

  static const createEmail = Key('onboarding.create.email');
  static const createSubmit = Key('onboarding.create.submit');
  static const createSignIn = Key('onboarding.create.signIn');
  static const createUnavailableSignIn = Key(
    'onboarding.create.unavailableSignIn',
  );
  static const createRetryCapabilities = Key(
    'onboarding.create.retryCapabilities',
  );

  static const verifyContinue = Key('onboarding.verify.continue');
  static const verifyResend = Key('onboarding.verify.resend');
  static const verifyChangeEmail = Key('onboarding.verify.changeEmail');
  static const verifyCooldown = Key('onboarding.verify.cooldown');

  static const resentBackToVerification = Key(
    'onboarding.resent.backToVerification',
  );
  static const resentSignIn = Key('onboarding.resent.signIn');
  static const resentCooldown = Key('onboarding.resent.cooldown');

  static const changeEmailField = Key('onboarding.changeEmail.field');
  static const changeEmailSubmit = Key('onboarding.changeEmail.submit');
  static const changeEmailCancel = Key('onboarding.changeEmail.cancel');

  static const preferencesVerifiedBanner = Key(
    'onboarding.preferences.verifiedBanner',
  );
  static const preferencesStudyReminders = Key(
    'onboarding.preferences.studyReminders',
  );
  static const preferencesPersonalizedTips = Key(
    'onboarding.preferences.personalizedTips',
  );
  static const preferencesLanguage = Key('onboarding.preferences.language');
  static const preferencesContinue = Key('onboarding.preferences.continue');
  static const preferencesSkip = Key('onboarding.preferences.skip');

  static const resetEmail = Key('onboarding.reset.email');
  static const resetSubmit = Key('onboarding.reset.submit');
  static const resetReturnToSignIn = Key('onboarding.reset.returnToSignIn');

  static const languageApply = Key('onboarding.language.apply');
  static Key languageOption(String code) =>
      Key('onboarding.language.option.$code');
}

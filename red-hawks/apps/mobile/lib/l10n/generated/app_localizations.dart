import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
    Locale('es'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Red Hawks'**
  String get appTitle;

  /// No description provided for @brandCollegeName.
  ///
  /// In en, this message translates to:
  /// **'LaGuardia'**
  String get brandCollegeName;

  /// No description provided for @brandProductName.
  ///
  /// In en, this message translates to:
  /// **'Red Hawks'**
  String get brandProductName;

  /// No description provided for @brandSemanticLabel.
  ///
  /// In en, this message translates to:
  /// **'LaGuardia Red Hawks student success'**
  String get brandSemanticLabel;

  /// No description provided for @tabHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get tabHome;

  /// No description provided for @tabCourses.
  ///
  /// In en, this message translates to:
  /// **'Courses'**
  String get tabCourses;

  /// No description provided for @tabCalendar.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get tabCalendar;

  /// No description provided for @tabConnect.
  ///
  /// In en, this message translates to:
  /// **'Connect'**
  String get tabConnect;

  /// No description provided for @tabMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get tabMore;

  /// No description provided for @commonBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get commonBack;

  /// No description provided for @commonCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;

  /// No description provided for @commonContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get commonContinue;

  /// No description provided for @commonApply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get commonApply;

  /// No description provided for @commonSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get commonSave;

  /// No description provided for @commonRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get commonRetry;

  /// No description provided for @commonClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get commonClose;

  /// No description provided for @commonDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get commonDone;

  /// No description provided for @commonEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get commonEdit;

  /// No description provided for @commonDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get commonDelete;

  /// No description provided for @commonRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get commonRemove;

  /// No description provided for @commonChange.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get commonChange;

  /// No description provided for @commonSkipForNow.
  ///
  /// In en, this message translates to:
  /// **'Skip for now'**
  String get commonSkipForNow;

  /// No description provided for @commonAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get commonAdd;

  /// No description provided for @commonConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get commonConfirm;

  /// No description provided for @commonSubmit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get commonSubmit;

  /// No description provided for @commonSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get commonSearch;

  /// No description provided for @commonOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get commonOpen;

  /// No description provided for @commonLearnMore.
  ///
  /// In en, this message translates to:
  /// **'Learn more'**
  String get commonLearnMore;

  /// No description provided for @commonSignIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get commonSignIn;

  /// No description provided for @commonSignOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get commonSignOut;

  /// No description provided for @commonNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get commonNext;

  /// No description provided for @commonPrevious.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get commonPrevious;

  /// No description provided for @commonRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get commonRefresh;

  /// No description provided for @commonViewDetails.
  ///
  /// In en, this message translates to:
  /// **'View details'**
  String get commonViewDetails;

  /// No description provided for @commonSelected.
  ///
  /// In en, this message translates to:
  /// **'Selected'**
  String get commonSelected;

  /// No description provided for @commonOptional.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get commonOptional;

  /// No description provided for @commonRequired.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get commonRequired;

  /// No description provided for @commonLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading'**
  String get commonLoading;

  /// No description provided for @commonSuccess.
  ///
  /// In en, this message translates to:
  /// **'Success'**
  String get commonSuccess;

  /// No description provided for @commonPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get commonPending;

  /// No description provided for @commonExpired.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get commonExpired;

  /// No description provided for @commonUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Unavailable'**
  String get commonUnavailable;

  /// No description provided for @commonNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'Not available'**
  String get commonNotAvailable;

  /// No description provided for @commonTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get commonTryAgain;

  /// No description provided for @commonGenericErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'We could not load this right now'**
  String get commonGenericErrorTitle;

  /// No description provided for @commonGenericErrorMessage.
  ///
  /// In en, this message translates to:
  /// **'Check your connection and try again. Your account data is safe.'**
  String get commonGenericErrorMessage;

  /// No description provided for @commonOfflineTitle.
  ///
  /// In en, this message translates to:
  /// **'You are offline'**
  String get commonOfflineTitle;

  /// No description provided for @commonOfflineMessage.
  ///
  /// In en, this message translates to:
  /// **'Reconnect to refresh this information. Nothing new has been saved.'**
  String get commonOfflineMessage;

  /// No description provided for @commonEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet'**
  String get commonEmptyTitle;

  /// No description provided for @commonPercentComplete.
  ///
  /// In en, this message translates to:
  /// **'{percent}% complete'**
  String commonPercentComplete(int percent);

  /// No description provided for @commonItemsSelected.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No items selected} =1{1 item selected} other{{count} items selected}}'**
  String commonItemsSelected(int count);

  /// No description provided for @commonPageOf.
  ///
  /// In en, this message translates to:
  /// **'Page {current} of {total}'**
  String commonPageOf(int current, int total);

  /// No description provided for @stateLoadingAccount.
  ///
  /// In en, this message translates to:
  /// **'Loading your account'**
  String get stateLoadingAccount;

  /// No description provided for @stateLoadingCourses.
  ///
  /// In en, this message translates to:
  /// **'Loading courses'**
  String get stateLoadingCourses;

  /// No description provided for @stateLoadingCalendar.
  ///
  /// In en, this message translates to:
  /// **'Loading calendar'**
  String get stateLoadingCalendar;

  /// No description provided for @stateLoadingConnect.
  ///
  /// In en, this message translates to:
  /// **'Loading Connect'**
  String get stateLoadingConnect;

  /// No description provided for @stateLoadingProfile.
  ///
  /// In en, this message translates to:
  /// **'Loading profile'**
  String get stateLoadingProfile;

  /// No description provided for @stateLoadingNotifications.
  ///
  /// In en, this message translates to:
  /// **'Loading notifications'**
  String get stateLoadingNotifications;

  /// No description provided for @stateSavingChanges.
  ///
  /// In en, this message translates to:
  /// **'Saving changes'**
  String get stateSavingChanges;

  /// No description provided for @stateAuthenticating.
  ///
  /// In en, this message translates to:
  /// **'Signing you in securely'**
  String get stateAuthenticating;

  /// No description provided for @stateOpeningIdentityProvider.
  ///
  /// In en, this message translates to:
  /// **'Opening the secure sign-in page'**
  String get stateOpeningIdentityProvider;

  /// No description provided for @stateImportingSyllabus.
  ///
  /// In en, this message translates to:
  /// **'Importing syllabus'**
  String get stateImportingSyllabus;

  /// No description provided for @stateReconnecting.
  ///
  /// In en, this message translates to:
  /// **'Reconnecting'**
  String get stateReconnecting;

  /// No description provided for @stateSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get stateSaved;

  /// No description provided for @stateChangesNotSaved.
  ///
  /// In en, this message translates to:
  /// **'Your changes were not saved'**
  String get stateChangesNotSaved;

  /// No description provided for @stateActionUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This action is not available yet'**
  String get stateActionUnavailable;

  /// No description provided for @stateImportProgress.
  ///
  /// In en, this message translates to:
  /// **'Importing: {percent}%'**
  String stateImportProgress(int percent);

  /// No description provided for @navOpenNotifications.
  ///
  /// In en, this message translates to:
  /// **'Open notifications'**
  String get navOpenNotifications;

  /// No description provided for @languageChooseTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose language'**
  String get languageChooseTitle;

  /// No description provided for @languagePreferencesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Language preferences'**
  String get languagePreferencesSubtitle;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageSpanish.
  ///
  /// In en, this message translates to:
  /// **'Español'**
  String get languageSpanish;

  /// No description provided for @languageArabic.
  ///
  /// In en, this message translates to:
  /// **'العربية'**
  String get languageArabic;

  /// No description provided for @languageRightToLeft.
  ///
  /// In en, this message translates to:
  /// **'Arabic · right to left'**
  String get languageRightToLeft;

  /// No description provided for @languageApply.
  ///
  /// In en, this message translates to:
  /// **'Apply language'**
  String get languageApply;

  /// No description provided for @languageAppliedAnnouncement.
  ///
  /// In en, this message translates to:
  /// **'Language updated'**
  String get languageAppliedAnnouncement;

  /// No description provided for @languageContentPreservedNotice.
  ///
  /// In en, this message translates to:
  /// **'Course codes and original syllabus files stay in their original form.'**
  String get languageContentPreservedNotice;

  /// No description provided for @themeAppearanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get themeAppearanceTitle;

  /// No description provided for @themeUseDeviceSetting.
  ///
  /// In en, this message translates to:
  /// **'Use device setting'**
  String get themeUseDeviceSetting;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @themeUpdatedAnnouncement.
  ///
  /// In en, this message translates to:
  /// **'Appearance updated'**
  String get themeUpdatedAnnouncement;

  /// No description provided for @welcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Red Hawks'**
  String get welcomeTitle;

  /// No description provided for @welcomeValueProposition.
  ///
  /// In en, this message translates to:
  /// **'It is more than a calendar app; it is your academic partner.'**
  String get welcomeValueProposition;

  /// No description provided for @welcomeGetStarted.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get welcomeGetStarted;

  /// No description provided for @welcomeSignIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get welcomeSignIn;

  /// No description provided for @welcomeChooseLanguage.
  ///
  /// In en, this message translates to:
  /// **'Choose language'**
  String get welcomeChooseLanguage;

  /// No description provided for @signInTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signInTitle;

  /// No description provided for @signInSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Use your LaGuardia account through our secure identity provider.'**
  String get signInSubtitle;

  /// No description provided for @signInCollegeProvider.
  ///
  /// In en, this message translates to:
  /// **'Continue with college account'**
  String get signInCollegeProvider;

  /// No description provided for @signInGoogleProvider.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get signInGoogleProvider;

  /// No description provided for @signInHostedExplanation.
  ///
  /// In en, this message translates to:
  /// **'Your password is entered only on the secure identity-provider page. Red Hawks never collects it.'**
  String get signInHostedExplanation;

  /// No description provided for @signInOpeningProvider.
  ///
  /// In en, this message translates to:
  /// **'Opening secure sign in…'**
  String get signInOpeningProvider;

  /// No description provided for @signInCancelled.
  ///
  /// In en, this message translates to:
  /// **'Sign-in was cancelled. You can try again when you are ready.'**
  String get signInCancelled;

  /// No description provided for @signInFailed.
  ///
  /// In en, this message translates to:
  /// **'Sign-in could not be completed. Please try again.'**
  String get signInFailed;

  /// No description provided for @signInProviderUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Secure sign-in is temporarily unavailable. Try again later or contact campus support.'**
  String get signInProviderUnavailable;

  /// No description provided for @createAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get createAccountTitle;

  /// No description provided for @createAccountBody.
  ///
  /// In en, this message translates to:
  /// **'Account creation is completed securely through LaGuardia\'\'s identity provider.'**
  String get createAccountBody;

  /// No description provided for @createAccountAction.
  ///
  /// In en, this message translates to:
  /// **'Continue to account creation'**
  String get createAccountAction;

  /// No description provided for @createAccountUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Online registration is not enabled for this identity provider. Contact LaGuardia support for account access.'**
  String get createAccountUnavailable;

  /// No description provided for @verifyEmailTitle.
  ///
  /// In en, this message translates to:
  /// **'Verify your email'**
  String get verifyEmailTitle;

  /// No description provided for @verifyEmailBody.
  ///
  /// In en, this message translates to:
  /// **'Complete verification on the secure identity-provider page, then return here.'**
  String get verifyEmailBody;

  /// No description provided for @verifyEmailContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue after verification'**
  String get verifyEmailContinue;

  /// No description provided for @verifyEmailResend.
  ///
  /// In en, this message translates to:
  /// **'Resend verification email'**
  String get verifyEmailResend;

  /// No description provided for @verifyEmailChange.
  ///
  /// In en, this message translates to:
  /// **'Change email'**
  String get verifyEmailChange;

  /// No description provided for @verificationResentTitle.
  ///
  /// In en, this message translates to:
  /// **'Verification email resent'**
  String get verificationResentTitle;

  /// No description provided for @verificationResentBody.
  ///
  /// In en, this message translates to:
  /// **'A new verification message was requested through the identity provider. Check your inbox or spam folder.'**
  String get verificationResentBody;

  /// No description provided for @verificationResentCooldown.
  ///
  /// In en, this message translates to:
  /// **'You can request another message when the provider\'\'s cooldown ends.'**
  String get verificationResentCooldown;

  /// No description provided for @verificationBack.
  ///
  /// In en, this message translates to:
  /// **'Back to verification'**
  String get verificationBack;

  /// No description provided for @changeEmailTitle.
  ///
  /// In en, this message translates to:
  /// **'Change email'**
  String get changeEmailTitle;

  /// No description provided for @changeEmailBody.
  ///
  /// In en, this message translates to:
  /// **'Email changes are handled by the secure identity provider. Your current verified address stays active until the change is confirmed.'**
  String get changeEmailBody;

  /// No description provided for @changeEmailAction.
  ///
  /// In en, this message translates to:
  /// **'Continue to change email'**
  String get changeEmailAction;

  /// No description provided for @onboardingPreferencesTitle.
  ///
  /// In en, this message translates to:
  /// **'Optional preferences'**
  String get onboardingPreferencesTitle;

  /// No description provided for @onboardingPreferencesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Make Red Hawks work for you.'**
  String get onboardingPreferencesSubtitle;

  /// No description provided for @onboardingEmailVerified.
  ///
  /// In en, this message translates to:
  /// **'Email verified'**
  String get onboardingEmailVerified;

  /// No description provided for @onboardingStudyReminders.
  ///
  /// In en, this message translates to:
  /// **'Study reminders'**
  String get onboardingStudyReminders;

  /// No description provided for @onboardingPersonalizedTips.
  ///
  /// In en, this message translates to:
  /// **'Personalized tips'**
  String get onboardingPersonalizedTips;

  /// No description provided for @onboardingPreferredLanguage.
  ///
  /// In en, this message translates to:
  /// **'Preferred language'**
  String get onboardingPreferredLanguage;

  /// No description provided for @resetPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset password'**
  String get resetPasswordTitle;

  /// No description provided for @resetPasswordBody.
  ///
  /// In en, this message translates to:
  /// **'Password recovery takes place on the secure identity-provider page.'**
  String get resetPasswordBody;

  /// No description provided for @resetPasswordAction.
  ///
  /// In en, this message translates to:
  /// **'Continue to password recovery'**
  String get resetPasswordAction;

  /// No description provided for @resetPasswordUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Hosted password recovery is not enabled. Contact LaGuardia support for account help.'**
  String get resetPasswordUnavailable;

  /// No description provided for @identityProviderUnavailableTitle.
  ///
  /// In en, this message translates to:
  /// **'Identity action unavailable'**
  String get identityProviderUnavailableTitle;

  /// No description provided for @identityProviderUnavailableBody.
  ///
  /// In en, this message translates to:
  /// **'This identity provider does not currently support that action from Red Hawks.'**
  String get identityProviderUnavailableBody;

  /// No description provided for @identityProviderReturnToSignIn.
  ///
  /// In en, this message translates to:
  /// **'Return to sign in'**
  String get identityProviderReturnToSignIn;

  /// No description provided for @screenHomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get screenHomeTitle;

  /// No description provided for @homeComingUp.
  ///
  /// In en, this message translates to:
  /// **'Coming up'**
  String get homeComingUp;

  /// No description provided for @homePlanYourWeek.
  ///
  /// In en, this message translates to:
  /// **'Plan your week'**
  String get homePlanYourWeek;

  /// No description provided for @homeMyWeek.
  ///
  /// In en, this message translates to:
  /// **'My Week'**
  String get homeMyWeek;

  /// No description provided for @homeStudyPlan.
  ///
  /// In en, this message translates to:
  /// **'Study Plan'**
  String get homeStudyPlan;

  /// No description provided for @homeAddSyllabus.
  ///
  /// In en, this message translates to:
  /// **'Add a syllabus'**
  String get homeAddSyllabus;

  /// No description provided for @homeViewCalendar.
  ///
  /// In en, this message translates to:
  /// **'View calendar'**
  String get homeViewCalendar;

  /// No description provided for @screenMyWeekTitle.
  ///
  /// In en, this message translates to:
  /// **'My Week'**
  String get screenMyWeekTitle;

  /// No description provided for @myWeekThisWeek.
  ///
  /// In en, this message translates to:
  /// **'This Week'**
  String get myWeekThisWeek;

  /// No description provided for @myWeekCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get myWeekCompleted;

  /// No description provided for @myWeekNextWeek.
  ///
  /// In en, this message translates to:
  /// **'Next Week'**
  String get myWeekNextWeek;

  /// No description provided for @myWeekAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get myWeekAll;

  /// No description provided for @myWeekMarkComplete.
  ///
  /// In en, this message translates to:
  /// **'Mark complete'**
  String get myWeekMarkComplete;

  /// No description provided for @myWeekUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get myWeekUndo;

  /// No description provided for @screenWeeklyStudyPlanTitle.
  ///
  /// In en, this message translates to:
  /// **'Your Weekly Study Plan'**
  String get screenWeeklyStudyPlanTitle;

  /// No description provided for @studyPlanReviewTimes.
  ///
  /// In en, this message translates to:
  /// **'Review times and add'**
  String get studyPlanReviewTimes;

  /// No description provided for @studyPlanAddCustomBlock.
  ///
  /// In en, this message translates to:
  /// **'Add a custom study block'**
  String get studyPlanAddCustomBlock;

  /// No description provided for @screenAddStudyBlockTitle.
  ///
  /// In en, this message translates to:
  /// **'Add study block'**
  String get screenAddStudyBlockTitle;

  /// No description provided for @studyBlockSave.
  ///
  /// In en, this message translates to:
  /// **'Save study block'**
  String get studyBlockSave;

  /// No description provided for @studyBlockOverlapWarning.
  ///
  /// In en, this message translates to:
  /// **'This time overlaps another calendar item. Review it before saving.'**
  String get studyBlockOverlapWarning;

  /// No description provided for @screenStudySessionTitle.
  ///
  /// In en, this message translates to:
  /// **'Study session'**
  String get screenStudySessionTitle;

  /// No description provided for @studySessionMarkComplete.
  ///
  /// In en, this message translates to:
  /// **'Mark as complete'**
  String get studySessionMarkComplete;

  /// No description provided for @studySessionReschedule.
  ///
  /// In en, this message translates to:
  /// **'Reschedule'**
  String get studySessionReschedule;

  /// No description provided for @screenAskForHelpTitle.
  ///
  /// In en, this message translates to:
  /// **'Ask for help'**
  String get screenAskForHelpTitle;

  /// No description provided for @askForHelpQuestion.
  ///
  /// In en, this message translates to:
  /// **'How would you like to get help?'**
  String get askForHelpQuestion;

  /// No description provided for @screenLessonDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Lesson detail'**
  String get screenLessonDetailTitle;

  /// No description provided for @lessonOpenMaterials.
  ///
  /// In en, this message translates to:
  /// **'Open course materials'**
  String get lessonOpenMaterials;

  /// No description provided for @screenNotificationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get screenNotificationsTitle;

  /// No description provided for @notificationsMarkAllRead.
  ///
  /// In en, this message translates to:
  /// **'Mark all as read'**
  String get notificationsMarkAllRead;

  /// No description provided for @screenCoursesTitle.
  ///
  /// In en, this message translates to:
  /// **'My Courses'**
  String get screenCoursesTitle;

  /// No description provided for @coursesCurrent.
  ///
  /// In en, this message translates to:
  /// **'Current'**
  String get coursesCurrent;

  /// No description provided for @coursesPast.
  ///
  /// In en, this message translates to:
  /// **'Past'**
  String get coursesPast;

  /// No description provided for @coursesTerm.
  ///
  /// In en, this message translates to:
  /// **'Term'**
  String get coursesTerm;

  /// No description provided for @coursesReadOnlyNotice.
  ///
  /// In en, this message translates to:
  /// **'Past courses are read only.'**
  String get coursesReadOnlyNotice;

  /// No description provided for @screenAddSyllabusTitle.
  ///
  /// In en, this message translates to:
  /// **'Add a syllabus'**
  String get screenAddSyllabusTitle;

  /// No description provided for @syllabusChooseFile.
  ///
  /// In en, this message translates to:
  /// **'Choose syllabus file'**
  String get syllabusChooseFile;

  /// No description provided for @syllabusExtractDetails.
  ///
  /// In en, this message translates to:
  /// **'Extract details'**
  String get syllabusExtractDetails;

  /// No description provided for @screenImportStatusTitle.
  ///
  /// In en, this message translates to:
  /// **'Import status'**
  String get screenImportStatusTitle;

  /// No description provided for @importCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel import'**
  String get importCancel;

  /// No description provided for @importReviewDetails.
  ///
  /// In en, this message translates to:
  /// **'Review extracted details'**
  String get importReviewDetails;

  /// No description provided for @screenReviewSyllabusImportTitle.
  ///
  /// In en, this message translates to:
  /// **'Review syllabus import'**
  String get screenReviewSyllabusImportTitle;

  /// No description provided for @importAddDatesToCalendar.
  ///
  /// In en, this message translates to:
  /// **'Add confirmed dates to calendar'**
  String get importAddDatesToCalendar;

  /// No description provided for @importConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm import'**
  String get importConfirm;

  /// No description provided for @screenEditExtractedFieldTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit extracted field'**
  String get screenEditExtractedFieldTitle;

  /// No description provided for @screenCourseOverviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Course overview'**
  String get screenCourseOverviewTitle;

  /// No description provided for @courseOverview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get courseOverview;

  /// No description provided for @courseTasks.
  ///
  /// In en, this message translates to:
  /// **'Tasks'**
  String get courseTasks;

  /// No description provided for @courseGrades.
  ///
  /// In en, this message translates to:
  /// **'Grades'**
  String get courseGrades;

  /// No description provided for @courseSchedule.
  ///
  /// In en, this message translates to:
  /// **'Schedule'**
  String get courseSchedule;

  /// No description provided for @courseMaterials.
  ///
  /// In en, this message translates to:
  /// **'Materials'**
  String get courseMaterials;

  /// No description provided for @courseAskSyllabus.
  ///
  /// In en, this message translates to:
  /// **'Ask my syllabus'**
  String get courseAskSyllabus;

  /// No description provided for @screenCourseTasksTitle.
  ///
  /// In en, this message translates to:
  /// **'Course tasks'**
  String get screenCourseTasksTitle;

  /// No description provided for @tasksSortByDueDate.
  ///
  /// In en, this message translates to:
  /// **'Sort by due date'**
  String get tasksSortByDueDate;

  /// No description provided for @tasksAdd.
  ///
  /// In en, this message translates to:
  /// **'Add task'**
  String get tasksAdd;

  /// No description provided for @screenProfessorOfficeHoursTitle.
  ///
  /// In en, this message translates to:
  /// **'Professor and office hours'**
  String get screenProfessorOfficeHoursTitle;

  /// No description provided for @officeHoursViewSource.
  ///
  /// In en, this message translates to:
  /// **'View syllabus source'**
  String get officeHoursViewSource;

  /// No description provided for @officeHoursEmailProfessor.
  ///
  /// In en, this message translates to:
  /// **'Email professor'**
  String get officeHoursEmailProfessor;

  /// No description provided for @officeHoursAddAppointment.
  ///
  /// In en, this message translates to:
  /// **'Add appointment to calendar'**
  String get officeHoursAddAppointment;

  /// No description provided for @screenAddEditTaskTitle.
  ///
  /// In en, this message translates to:
  /// **'Add or edit task'**
  String get screenAddEditTaskTitle;

  /// No description provided for @taskSave.
  ///
  /// In en, this message translates to:
  /// **'Save task'**
  String get taskSave;

  /// No description provided for @screenExamDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Exam detail'**
  String get screenExamDetailTitle;

  /// No description provided for @examPlanStudyTime.
  ///
  /// In en, this message translates to:
  /// **'Plan study time'**
  String get examPlanStudyTime;

  /// No description provided for @screenAssignmentDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Assignment detail'**
  String get screenAssignmentDetailTitle;

  /// No description provided for @assignmentAddStudyTime.
  ///
  /// In en, this message translates to:
  /// **'Add study time'**
  String get assignmentAddStudyTime;

  /// No description provided for @assignmentMarkDone.
  ///
  /// In en, this message translates to:
  /// **'Mark as done'**
  String get assignmentMarkDone;

  /// No description provided for @screenCourseScheduleTitle.
  ///
  /// In en, this message translates to:
  /// **'Course schedule'**
  String get screenCourseScheduleTitle;

  /// No description provided for @scheduleReviewDates.
  ///
  /// In en, this message translates to:
  /// **'Review dates to add'**
  String get scheduleReviewDates;

  /// No description provided for @screenGradesTitle.
  ///
  /// In en, this message translates to:
  /// **'Grades'**
  String get screenGradesTitle;

  /// No description provided for @gradesEstimated.
  ///
  /// In en, this message translates to:
  /// **'Estimated grade'**
  String get gradesEstimated;

  /// No description provided for @gradesSave.
  ///
  /// In en, this message translates to:
  /// **'Save grades'**
  String get gradesSave;

  /// No description provided for @screenGradingBreakdownTitle.
  ///
  /// In en, this message translates to:
  /// **'Grading breakdown'**
  String get screenGradingBreakdownTitle;

  /// No description provided for @screenCourseMaterialsTitle.
  ///
  /// In en, this message translates to:
  /// **'Course materials'**
  String get screenCourseMaterialsTitle;

  /// No description provided for @materialsViewSyllabus.
  ///
  /// In en, this message translates to:
  /// **'View syllabus'**
  String get materialsViewSyllabus;

  /// No description provided for @materialsStudyResources.
  ///
  /// In en, this message translates to:
  /// **'Study resources'**
  String get materialsStudyResources;

  /// No description provided for @screenSyllabusViewerTitle.
  ///
  /// In en, this message translates to:
  /// **'Syllabus viewer'**
  String get screenSyllabusViewerTitle;

  /// No description provided for @syllabusOpenOriginal.
  ///
  /// In en, this message translates to:
  /// **'Open original file'**
  String get syllabusOpenOriginal;

  /// No description provided for @screenStudyResourcesTitle.
  ///
  /// In en, this message translates to:
  /// **'Study resources'**
  String get screenStudyResourcesTitle;

  /// No description provided for @screenAskYourSyllabusTitle.
  ///
  /// In en, this message translates to:
  /// **'Ask Your Syllabus'**
  String get screenAskYourSyllabusTitle;

  /// No description provided for @askSyllabusInputHint.
  ///
  /// In en, this message translates to:
  /// **'Ask another question…'**
  String get askSyllabusInputHint;

  /// No description provided for @askSyllabusSend.
  ///
  /// In en, this message translates to:
  /// **'Send question'**
  String get askSyllabusSend;

  /// No description provided for @askSyllabusEvidenceNotice.
  ///
  /// In en, this message translates to:
  /// **'Always verify important dates using the cited page.'**
  String get askSyllabusEvidenceNotice;

  /// No description provided for @screenCalendarTitle.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get screenCalendarTitle;

  /// No description provided for @calendarAgenda.
  ///
  /// In en, this message translates to:
  /// **'Agenda'**
  String get calendarAgenda;

  /// No description provided for @calendarWeekGrid.
  ///
  /// In en, this message translates to:
  /// **'Week grid'**
  String get calendarWeekGrid;

  /// No description provided for @calendarAddEvent.
  ///
  /// In en, this message translates to:
  /// **'Add event'**
  String get calendarAddEvent;

  /// No description provided for @calendarAddProfessorAppointment.
  ///
  /// In en, this message translates to:
  /// **'Add professor appointment'**
  String get calendarAddProfessorAppointment;

  /// No description provided for @screenAddEditEventTitle.
  ///
  /// In en, this message translates to:
  /// **'Add or edit event'**
  String get screenAddEditEventTitle;

  /// No description provided for @eventSave.
  ///
  /// In en, this message translates to:
  /// **'Save event'**
  String get eventSave;

  /// No description provided for @screenCalendarEventDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Event details'**
  String get screenCalendarEventDetailTitle;

  /// No description provided for @eventBackToCalendar.
  ///
  /// In en, this message translates to:
  /// **'Back to calendar'**
  String get eventBackToCalendar;

  /// No description provided for @screenReviewCalendarAdditionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Review calendar additions'**
  String get screenReviewCalendarAdditionsTitle;

  /// No description provided for @calendarAddSelected.
  ///
  /// In en, this message translates to:
  /// **'Add selected to calendar'**
  String get calendarAddSelected;

  /// No description provided for @screenProfessorAppointmentTitle.
  ///
  /// In en, this message translates to:
  /// **'Professor appointment'**
  String get screenProfessorAppointmentTitle;

  /// No description provided for @appointmentSave.
  ///
  /// In en, this message translates to:
  /// **'Save appointment to calendar'**
  String get appointmentSave;

  /// No description provided for @screenChangeTestDateTitle.
  ///
  /// In en, this message translates to:
  /// **'Change test date'**
  String get screenChangeTestDateTitle;

  /// No description provided for @testDateSavePersonalChange.
  ///
  /// In en, this message translates to:
  /// **'Save personal change'**
  String get testDateSavePersonalChange;

  /// No description provided for @screenStudyBuddyTitle.
  ///
  /// In en, this message translates to:
  /// **'Study Buddy'**
  String get screenStudyBuddyTitle;

  /// No description provided for @studyBuddyHawksView.
  ///
  /// In en, this message translates to:
  /// **'Hawks'**
  String get studyBuddyHawksView;

  /// No description provided for @studyBuddyListView.
  ///
  /// In en, this message translates to:
  /// **'List'**
  String get studyBuddyListView;

  /// No description provided for @studyBuddyViewInvitations.
  ///
  /// In en, this message translates to:
  /// **'View invitations'**
  String get studyBuddyViewInvitations;

  /// No description provided for @studyBuddyPrivacyNotice.
  ///
  /// In en, this message translates to:
  /// **'Only information you approve is shared after a connection is accepted.'**
  String get studyBuddyPrivacyNotice;

  /// No description provided for @screenStudyBuddyMatchTitle.
  ///
  /// In en, this message translates to:
  /// **'Study Buddy match'**
  String get screenStudyBuddyMatchTitle;

  /// No description provided for @studyBuddySendInvitation.
  ///
  /// In en, this message translates to:
  /// **'Send invitation'**
  String get studyBuddySendInvitation;

  /// No description provided for @studyBuddyHideMatch.
  ///
  /// In en, this message translates to:
  /// **'Hide this match'**
  String get studyBuddyHideMatch;

  /// No description provided for @screenStudyBuddyInvitationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Invitations'**
  String get screenStudyBuddyInvitationsTitle;

  /// No description provided for @studyBuddyReceived.
  ///
  /// In en, this message translates to:
  /// **'Received'**
  String get studyBuddyReceived;

  /// No description provided for @studyBuddySent.
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get studyBuddySent;

  /// No description provided for @studyBuddyAcceptInvitation.
  ///
  /// In en, this message translates to:
  /// **'Accept invitation'**
  String get studyBuddyAcceptInvitation;

  /// No description provided for @studyBuddyDecline.
  ///
  /// In en, this message translates to:
  /// **'Decline'**
  String get studyBuddyDecline;

  /// No description provided for @screenConnectedClassmateTitle.
  ///
  /// In en, this message translates to:
  /// **'Connected classmate'**
  String get screenConnectedClassmateTitle;

  /// No description provided for @studyBuddyViewSharedProfile.
  ///
  /// In en, this message translates to:
  /// **'View shared profile'**
  String get studyBuddyViewSharedProfile;

  /// No description provided for @studyBuddyRemoveConnection.
  ///
  /// In en, this message translates to:
  /// **'Remove connection'**
  String get studyBuddyRemoveConnection;

  /// No description provided for @connectUnavailableTitle.
  ///
  /// In en, this message translates to:
  /// **'Connect is not available yet'**
  String get connectUnavailableTitle;

  /// No description provided for @connectUnavailableMessage.
  ///
  /// In en, this message translates to:
  /// **'Study Buddy needs an approved campus service and consent contract before live student matching can be enabled.'**
  String get connectUnavailableMessage;

  /// No description provided for @connectUnavailableAction.
  ///
  /// In en, this message translates to:
  /// **'Explore campus support'**
  String get connectUnavailableAction;

  /// No description provided for @connectNoMatchesTitle.
  ///
  /// In en, this message translates to:
  /// **'No matches to show'**
  String get connectNoMatchesTitle;

  /// No description provided for @connectNoMatchesMessage.
  ///
  /// In en, this message translates to:
  /// **'Try another course later. Red Hawks will never show a student who has not opted in.'**
  String get connectNoMatchesMessage;

  /// No description provided for @screenTutoringTitle.
  ///
  /// In en, this message translates to:
  /// **'Tutoring'**
  String get screenTutoringTitle;

  /// No description provided for @tutoringAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get tutoringAll;

  /// No description provided for @tutoringOnline.
  ///
  /// In en, this message translates to:
  /// **'Online'**
  String get tutoringOnline;

  /// No description provided for @tutoringCampus.
  ///
  /// In en, this message translates to:
  /// **'Campus'**
  String get tutoringCampus;

  /// No description provided for @tutoringUnavailableMessage.
  ///
  /// In en, this message translates to:
  /// **'Live tutoring listings are unavailable until the campus directory is connected.'**
  String get tutoringUnavailableMessage;

  /// No description provided for @screenTutoringDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Tutoring details'**
  String get screenTutoringDetailsTitle;

  /// No description provided for @tutoringOpenBooking.
  ///
  /// In en, this message translates to:
  /// **'Open booking or contact'**
  String get tutoringOpenBooking;

  /// No description provided for @screenCampusResourcesTitle.
  ///
  /// In en, this message translates to:
  /// **'Campus resources'**
  String get screenCampusResourcesTitle;

  /// No description provided for @campusResourcesSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search by service'**
  String get campusResourcesSearchHint;

  /// No description provided for @campusResourcesUnavailableMessage.
  ///
  /// In en, this message translates to:
  /// **'Live campus services are unavailable until an approved directory is connected.'**
  String get campusResourcesUnavailableMessage;

  /// No description provided for @screenCampusResourceDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Campus resource detail'**
  String get screenCampusResourceDetailTitle;

  /// No description provided for @campusResourceOpenOfficialPage.
  ///
  /// In en, this message translates to:
  /// **'Open official service page'**
  String get campusResourceOpenOfficialPage;

  /// No description provided for @screenMoreTitle.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get screenMoreTitle;

  /// No description provided for @screenProfileLanguageTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile and language'**
  String get screenProfileLanguageTitle;

  /// No description provided for @profilePreferredLanguage.
  ///
  /// In en, this message translates to:
  /// **'Preferred language'**
  String get profilePreferredLanguage;

  /// No description provided for @profileSave.
  ///
  /// In en, this message translates to:
  /// **'Save profile'**
  String get profileSave;

  /// No description provided for @profileEmailManagedByProvider.
  ///
  /// In en, this message translates to:
  /// **'Email changes are managed by the secure identity provider.'**
  String get profileEmailManagedByProvider;

  /// No description provided for @screenChangePasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Change password'**
  String get screenChangePasswordTitle;

  /// No description provided for @changePasswordHostedBody.
  ///
  /// In en, this message translates to:
  /// **'Password changes are completed on the secure identity-provider page.'**
  String get changePasswordHostedBody;

  /// No description provided for @changePasswordAction.
  ///
  /// In en, this message translates to:
  /// **'Continue to change password'**
  String get changePasswordAction;

  /// No description provided for @screenProfilePhotoTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile photo'**
  String get screenProfilePhotoTitle;

  /// No description provided for @profilePhotoChoose.
  ///
  /// In en, this message translates to:
  /// **'Choose a photo'**
  String get profilePhotoChoose;

  /// No description provided for @profilePhotoUseDefault.
  ///
  /// In en, this message translates to:
  /// **'Use default avatar'**
  String get profilePhotoUseDefault;

  /// No description provided for @profilePhotoRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove photo'**
  String get profilePhotoRemove;

  /// No description provided for @screenProgressTitle.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get screenProgressTitle;

  /// No description provided for @progressCourseProgress.
  ///
  /// In en, this message translates to:
  /// **'Course progress'**
  String get progressCourseProgress;

  /// No description provided for @progressDegreeMap.
  ///
  /// In en, this message translates to:
  /// **'Degree map'**
  String get progressDegreeMap;

  /// No description provided for @progressTermGoals.
  ///
  /// In en, this message translates to:
  /// **'Term goals'**
  String get progressTermGoals;

  /// No description provided for @progressUnavailableMessage.
  ///
  /// In en, this message translates to:
  /// **'Progress metrics are unavailable until the campus progress service is connected.'**
  String get progressUnavailableMessage;

  /// No description provided for @screenDegreeMapTitle.
  ///
  /// In en, this message translates to:
  /// **'Degree map'**
  String get screenDegreeMapTitle;

  /// No description provided for @degreeMapUploadReplace.
  ///
  /// In en, this message translates to:
  /// **'Upload or replace degree map'**
  String get degreeMapUploadReplace;

  /// No description provided for @screenReviewDegreeMapTitle.
  ///
  /// In en, this message translates to:
  /// **'Review degree map'**
  String get screenReviewDegreeMapTitle;

  /// No description provided for @degreeMapConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm degree map'**
  String get degreeMapConfirm;

  /// No description provided for @screenTermGoalsTitle.
  ///
  /// In en, this message translates to:
  /// **'Term goals'**
  String get screenTermGoalsTitle;

  /// No description provided for @screenAccessibilityTitle.
  ///
  /// In en, this message translates to:
  /// **'Accessibility'**
  String get screenAccessibilityTitle;

  /// No description provided for @accessibilityTextSize.
  ///
  /// In en, this message translates to:
  /// **'Text size'**
  String get accessibilityTextSize;

  /// No description provided for @accessibilityDarkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark mode'**
  String get accessibilityDarkMode;

  /// No description provided for @accessibilitySmallest.
  ///
  /// In en, this message translates to:
  /// **'Smallest'**
  String get accessibilitySmallest;

  /// No description provided for @accessibilityLargest.
  ///
  /// In en, this message translates to:
  /// **'Largest'**
  String get accessibilityLargest;

  /// No description provided for @screenNotificationSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Notification settings'**
  String get screenNotificationSettingsTitle;

  /// No description provided for @notificationsMobilePush.
  ///
  /// In en, this message translates to:
  /// **'Mobile push'**
  String get notificationsMobilePush;

  /// No description provided for @notificationsEmail.
  ///
  /// In en, this message translates to:
  /// **'Email notifications'**
  String get notificationsEmail;

  /// No description provided for @notificationsStudyReminders.
  ///
  /// In en, this message translates to:
  /// **'Study reminders'**
  String get notificationsStudyReminders;

  /// No description provided for @notificationsMicrosoftTeams.
  ///
  /// In en, this message translates to:
  /// **'Microsoft Teams notifications'**
  String get notificationsMicrosoftTeams;

  /// No description provided for @notificationsOpenInbox.
  ///
  /// In en, this message translates to:
  /// **'Open notification inbox'**
  String get notificationsOpenInbox;

  /// No description provided for @screenLinkMicrosoftTeamsTitle.
  ///
  /// In en, this message translates to:
  /// **'Link Microsoft Teams'**
  String get screenLinkMicrosoftTeamsTitle;

  /// No description provided for @teamsUnavailableMessage.
  ///
  /// In en, this message translates to:
  /// **'Microsoft Teams linking is not enabled for this account.'**
  String get teamsUnavailableMessage;

  /// No description provided for @teamsContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue to Microsoft'**
  String get teamsContinue;

  /// No description provided for @screenPrivacyDataTitle.
  ///
  /// In en, this message translates to:
  /// **'Privacy and data'**
  String get screenPrivacyDataTitle;

  /// No description provided for @privacyAnalytics.
  ///
  /// In en, this message translates to:
  /// **'Optional product analytics'**
  String get privacyAnalytics;

  /// No description provided for @privacyDiscoverability.
  ///
  /// In en, this message translates to:
  /// **'Study Buddy discoverability'**
  String get privacyDiscoverability;

  /// No description provided for @privacyPublicProfile.
  ///
  /// In en, this message translates to:
  /// **'Public profile'**
  String get privacyPublicProfile;

  /// No description provided for @privacyDeleteSchedule.
  ///
  /// In en, this message translates to:
  /// **'Delete schedule'**
  String get privacyDeleteSchedule;

  /// No description provided for @privacyDeleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get privacyDeleteAccount;

  /// No description provided for @screenDeleteScheduleTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete schedule?'**
  String get screenDeleteScheduleTitle;

  /// No description provided for @deleteScheduleBody.
  ///
  /// In en, this message translates to:
  /// **'This removes your saved schedule entries. Your courses and account stay available.'**
  String get deleteScheduleBody;

  /// No description provided for @screenDeleteAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete account?'**
  String get screenDeleteAccountTitle;

  /// No description provided for @deleteAccountBody.
  ///
  /// In en, this message translates to:
  /// **'This starts the verified account-deletion process. It cannot be undone after completion.'**
  String get deleteAccountBody;

  /// No description provided for @deleteAccountReauthenticate.
  ///
  /// In en, this message translates to:
  /// **'Continue to secure reauthentication'**
  String get deleteAccountReauthenticate;

  /// No description provided for @screenHelpSupportTitle.
  ///
  /// In en, this message translates to:
  /// **'Help and support'**
  String get screenHelpSupportTitle;

  /// No description provided for @helpSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search help'**
  String get helpSearchHint;

  /// No description provided for @helpAppHelp.
  ///
  /// In en, this message translates to:
  /// **'App help'**
  String get helpAppHelp;

  /// No description provided for @helpReportProblem.
  ///
  /// In en, this message translates to:
  /// **'Report a problem'**
  String get helpReportProblem;

  /// No description provided for @screenReportProblemTitle.
  ///
  /// In en, this message translates to:
  /// **'Report a problem'**
  String get screenReportProblemTitle;

  /// No description provided for @reportProblemTopic.
  ///
  /// In en, this message translates to:
  /// **'Topic'**
  String get reportProblemTopic;

  /// No description provided for @reportProblemMessage.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get reportProblemMessage;

  /// No description provided for @reportProblemReplyEmail.
  ///
  /// In en, this message translates to:
  /// **'Reply email (optional)'**
  String get reportProblemReplyEmail;

  /// No description provided for @reportProblemSubmit.
  ///
  /// In en, this message translates to:
  /// **'Submit report'**
  String get reportProblemSubmit;

  /// No description provided for @reportProblemUnavailableMessage.
  ///
  /// In en, this message translates to:
  /// **'Problem reporting is unavailable until the support service is connected.'**
  String get reportProblemUnavailableMessage;

  /// No description provided for @screenHelpArticleTitle.
  ///
  /// In en, this message translates to:
  /// **'Help article'**
  String get screenHelpArticleTitle;

  /// No description provided for @screenSignOutConfirmationTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign out?'**
  String get screenSignOutConfirmationTitle;

  /// No description provided for @signOutConfirmationBody.
  ///
  /// In en, this message translates to:
  /// **'You can sign back in at any time.'**
  String get signOutConfirmationBody;

  /// No description provided for @signOutConfirmAction.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOutConfirmAction;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}

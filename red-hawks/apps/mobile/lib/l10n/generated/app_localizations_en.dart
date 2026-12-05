// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Red Hawks';

  @override
  String get brandCollegeName => 'LaGuardia';

  @override
  String get brandProductName => 'Red Hawks';

  @override
  String get brandSemanticLabel => 'LaGuardia Red Hawks student success';

  @override
  String get tabHome => 'Home';

  @override
  String get tabCourses => 'Courses';

  @override
  String get tabCalendar => 'Calendar';

  @override
  String get tabConnect => 'Connect';

  @override
  String get tabMore => 'More';

  @override
  String get commonBack => 'Back';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonContinue => 'Continue';

  @override
  String get commonApply => 'Apply';

  @override
  String get commonSave => 'Save';

  @override
  String get commonRetry => 'Retry';

  @override
  String get commonClose => 'Close';

  @override
  String get commonDone => 'Done';

  @override
  String get commonEdit => 'Edit';

  @override
  String get commonDelete => 'Delete';

  @override
  String get commonRemove => 'Remove';

  @override
  String get commonChange => 'Change';

  @override
  String get commonSkipForNow => 'Skip for now';

  @override
  String get commonAdd => 'Add';

  @override
  String get commonConfirm => 'Confirm';

  @override
  String get commonSubmit => 'Submit';

  @override
  String get commonSearch => 'Search';

  @override
  String get commonOpen => 'Open';

  @override
  String get commonLearnMore => 'Learn more';

  @override
  String get commonSignIn => 'Sign in';

  @override
  String get commonSignOut => 'Sign out';

  @override
  String get commonNext => 'Next';

  @override
  String get commonPrevious => 'Previous';

  @override
  String get commonRefresh => 'Refresh';

  @override
  String get commonViewDetails => 'View details';

  @override
  String get commonSelected => 'Selected';

  @override
  String get commonOptional => 'Optional';

  @override
  String get commonRequired => 'Required';

  @override
  String get commonLoading => 'Loading';

  @override
  String get commonSuccess => 'Success';

  @override
  String get commonPending => 'Pending';

  @override
  String get commonExpired => 'Expired';

  @override
  String get commonUnavailable => 'Unavailable';

  @override
  String get commonNotAvailable => 'Not available';

  @override
  String get commonTryAgain => 'Try again';

  @override
  String get commonGenericErrorTitle => 'We could not load this right now';

  @override
  String get commonGenericErrorMessage =>
      'Check your connection and try again. Your account data is safe.';

  @override
  String get commonOfflineTitle => 'You are offline';

  @override
  String get commonOfflineMessage =>
      'Reconnect to refresh this information. Nothing new has been saved.';

  @override
  String get commonEmptyTitle => 'Nothing here yet';

  @override
  String commonPercentComplete(int percent) {
    return '$percent% complete';
  }

  @override
  String commonItemsSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items selected',
      one: '1 item selected',
      zero: 'No items selected',
    );
    return '$_temp0';
  }

  @override
  String commonPageOf(int current, int total) {
    return 'Page $current of $total';
  }

  @override
  String get stateLoadingAccount => 'Loading your account';

  @override
  String get stateLoadingCourses => 'Loading courses';

  @override
  String get stateLoadingCalendar => 'Loading calendar';

  @override
  String get stateLoadingConnect => 'Loading Connect';

  @override
  String get stateLoadingProfile => 'Loading profile';

  @override
  String get stateLoadingNotifications => 'Loading notifications';

  @override
  String get stateSavingChanges => 'Saving changes';

  @override
  String get stateAuthenticating => 'Signing you in securely';

  @override
  String get stateOpeningIdentityProvider => 'Opening the secure sign-in page';

  @override
  String get stateImportingSyllabus => 'Importing syllabus';

  @override
  String get stateReconnecting => 'Reconnecting';

  @override
  String get stateSaved => 'Saved';

  @override
  String get stateChangesNotSaved => 'Your changes were not saved';

  @override
  String get stateActionUnavailable => 'This action is not available yet';

  @override
  String stateImportProgress(int percent) {
    return 'Importing: $percent%';
  }

  @override
  String get navOpenNotifications => 'Open notifications';

  @override
  String get languageChooseTitle => 'Choose language';

  @override
  String get languagePreferencesSubtitle => 'Language preferences';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageSpanish => 'Español';

  @override
  String get languageArabic => 'العربية';

  @override
  String get languageRightToLeft => 'Arabic · right to left';

  @override
  String get languageApply => 'Apply language';

  @override
  String get languageAppliedAnnouncement => 'Language updated';

  @override
  String get languageContentPreservedNotice =>
      'Course codes and original syllabus files stay in their original form.';

  @override
  String get themeAppearanceTitle => 'Appearance';

  @override
  String get themeUseDeviceSetting => 'Use device setting';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get themeUpdatedAnnouncement => 'Appearance updated';

  @override
  String get welcomeTitle => 'Welcome to Red Hawks';

  @override
  String get welcomeValueProposition =>
      'It is more than a calendar app; it is your academic partner.';

  @override
  String get welcomeGetStarted => 'Get started';

  @override
  String get welcomeSignIn => 'Sign in';

  @override
  String get welcomeChooseLanguage => 'Choose language';

  @override
  String get signInTitle => 'Sign in';

  @override
  String get signInSubtitle =>
      'Use your LaGuardia account through our secure identity provider.';

  @override
  String get signInCollegeProvider => 'Continue with college account';

  @override
  String get signInGoogleProvider => 'Continue with Google';

  @override
  String get signInHostedExplanation =>
      'Your password is entered only on the secure identity-provider page. Red Hawks never collects it.';

  @override
  String get signInOpeningProvider => 'Opening secure sign in…';

  @override
  String get signInCancelled =>
      'Sign-in was cancelled. You can try again when you are ready.';

  @override
  String get signInFailed =>
      'Sign-in could not be completed. Please try again.';

  @override
  String get signInProviderUnavailable =>
      'Secure sign-in is temporarily unavailable. Try again later or contact campus support.';

  @override
  String get createAccountTitle => 'Create account';

  @override
  String get createAccountBody =>
      'Account creation is completed securely through LaGuardia\'s identity provider.';

  @override
  String get createAccountAction => 'Continue to account creation';

  @override
  String get createAccountUnavailable =>
      'Online registration is not enabled for this identity provider. Contact LaGuardia support for account access.';

  @override
  String get verifyEmailTitle => 'Verify your email';

  @override
  String get verifyEmailBody =>
      'Complete verification on the secure identity-provider page, then return here.';

  @override
  String get verifyEmailContinue => 'Continue after verification';

  @override
  String get verifyEmailResend => 'Resend verification email';

  @override
  String get verifyEmailChange => 'Change email';

  @override
  String get verificationResentTitle => 'Verification email resent';

  @override
  String get verificationResentBody =>
      'A new verification message was requested through the identity provider. Check your inbox or spam folder.';

  @override
  String get verificationResentCooldown =>
      'You can request another message when the provider\'s cooldown ends.';

  @override
  String get verificationBack => 'Back to verification';

  @override
  String get changeEmailTitle => 'Change email';

  @override
  String get changeEmailBody =>
      'Email changes are handled by the secure identity provider. Your current verified address stays active until the change is confirmed.';

  @override
  String get changeEmailAction => 'Continue to change email';

  @override
  String get onboardingPreferencesTitle => 'Optional preferences';

  @override
  String get onboardingPreferencesSubtitle => 'Make Red Hawks work for you.';

  @override
  String get onboardingEmailVerified => 'Email verified';

  @override
  String get onboardingStudyReminders => 'Study reminders';

  @override
  String get onboardingPersonalizedTips => 'Personalized tips';

  @override
  String get onboardingPreferredLanguage => 'Preferred language';

  @override
  String get resetPasswordTitle => 'Reset password';

  @override
  String get resetPasswordBody =>
      'Password recovery takes place on the secure identity-provider page.';

  @override
  String get resetPasswordAction => 'Continue to password recovery';

  @override
  String get resetPasswordUnavailable =>
      'Hosted password recovery is not enabled. Contact LaGuardia support for account help.';

  @override
  String get identityProviderUnavailableTitle => 'Identity action unavailable';

  @override
  String get identityProviderUnavailableBody =>
      'This identity provider does not currently support that action from Red Hawks.';

  @override
  String get identityProviderReturnToSignIn => 'Return to sign in';

  @override
  String get screenHomeTitle => 'Home';

  @override
  String get homeComingUp => 'Coming up';

  @override
  String get homePlanYourWeek => 'Plan your week';

  @override
  String get homeMyWeek => 'My Week';

  @override
  String get homeStudyPlan => 'Study Plan';

  @override
  String get homeAddSyllabus => 'Add a syllabus';

  @override
  String get homeViewCalendar => 'View calendar';

  @override
  String get screenMyWeekTitle => 'My Week';

  @override
  String get myWeekThisWeek => 'This Week';

  @override
  String get myWeekCompleted => 'Completed';

  @override
  String get myWeekNextWeek => 'Next Week';

  @override
  String get myWeekAll => 'All';

  @override
  String get myWeekMarkComplete => 'Mark complete';

  @override
  String get myWeekUndo => 'Undo';

  @override
  String get screenWeeklyStudyPlanTitle => 'Your Weekly Study Plan';

  @override
  String get studyPlanReviewTimes => 'Review times and add';

  @override
  String get studyPlanAddCustomBlock => 'Add a custom study block';

  @override
  String get screenAddStudyBlockTitle => 'Add study block';

  @override
  String get studyBlockSave => 'Save study block';

  @override
  String get studyBlockOverlapWarning =>
      'This time overlaps another calendar item. Review it before saving.';

  @override
  String get screenStudySessionTitle => 'Study session';

  @override
  String get studySessionMarkComplete => 'Mark as complete';

  @override
  String get studySessionReschedule => 'Reschedule';

  @override
  String get screenAskForHelpTitle => 'Ask for help';

  @override
  String get askForHelpQuestion => 'How would you like to get help?';

  @override
  String get screenLessonDetailTitle => 'Lesson detail';

  @override
  String get lessonOpenMaterials => 'Open course materials';

  @override
  String get screenNotificationsTitle => 'Notifications';

  @override
  String get notificationsMarkAllRead => 'Mark all as read';

  @override
  String get screenCoursesTitle => 'My Courses';

  @override
  String get coursesCurrent => 'Current';

  @override
  String get coursesPast => 'Past';

  @override
  String get coursesTerm => 'Term';

  @override
  String get coursesReadOnlyNotice => 'Past courses are read only.';

  @override
  String get screenAddSyllabusTitle => 'Add a syllabus';

  @override
  String get syllabusChooseFile => 'Choose syllabus file';

  @override
  String get syllabusExtractDetails => 'Extract details';

  @override
  String get screenImportStatusTitle => 'Import status';

  @override
  String get importCancel => 'Cancel import';

  @override
  String get importReviewDetails => 'Review extracted details';

  @override
  String get screenReviewSyllabusImportTitle => 'Review syllabus import';

  @override
  String get importAddDatesToCalendar => 'Add confirmed dates to calendar';

  @override
  String get importConfirm => 'Confirm import';

  @override
  String get screenEditExtractedFieldTitle => 'Edit extracted field';

  @override
  String get screenCourseOverviewTitle => 'Course overview';

  @override
  String get courseOverview => 'Overview';

  @override
  String get courseTasks => 'Tasks';

  @override
  String get courseGrades => 'Grades';

  @override
  String get courseSchedule => 'Schedule';

  @override
  String get courseMaterials => 'Materials';

  @override
  String get courseAskSyllabus => 'Ask my syllabus';

  @override
  String get screenCourseTasksTitle => 'Course tasks';

  @override
  String get tasksSortByDueDate => 'Sort by due date';

  @override
  String get tasksAdd => 'Add task';

  @override
  String get screenProfessorOfficeHoursTitle => 'Professor and office hours';

  @override
  String get officeHoursViewSource => 'View syllabus source';

  @override
  String get officeHoursEmailProfessor => 'Email professor';

  @override
  String get officeHoursAddAppointment => 'Add appointment to calendar';

  @override
  String get screenAddEditTaskTitle => 'Add or edit task';

  @override
  String get taskSave => 'Save task';

  @override
  String get screenExamDetailTitle => 'Exam detail';

  @override
  String get examPlanStudyTime => 'Plan study time';

  @override
  String get screenAssignmentDetailTitle => 'Assignment detail';

  @override
  String get assignmentAddStudyTime => 'Add study time';

  @override
  String get assignmentMarkDone => 'Mark as done';

  @override
  String get screenCourseScheduleTitle => 'Course schedule';

  @override
  String get scheduleReviewDates => 'Review dates to add';

  @override
  String get screenGradesTitle => 'Grades';

  @override
  String get gradesEstimated => 'Estimated grade';

  @override
  String get gradesSave => 'Save grades';

  @override
  String get screenGradingBreakdownTitle => 'Grading breakdown';

  @override
  String get screenCourseMaterialsTitle => 'Course materials';

  @override
  String get materialsViewSyllabus => 'View syllabus';

  @override
  String get materialsStudyResources => 'Study resources';

  @override
  String get screenSyllabusViewerTitle => 'Syllabus viewer';

  @override
  String get syllabusOpenOriginal => 'Open original file';

  @override
  String get screenStudyResourcesTitle => 'Study resources';

  @override
  String get screenAskYourSyllabusTitle => 'Ask Your Syllabus';

  @override
  String get askSyllabusInputHint => 'Ask another question…';

  @override
  String get askSyllabusSend => 'Send question';

  @override
  String get askSyllabusEvidenceNotice =>
      'Always verify important dates using the cited page.';

  @override
  String get screenCalendarTitle => 'Calendar';

  @override
  String get calendarAgenda => 'Agenda';

  @override
  String get calendarWeekGrid => 'Week grid';

  @override
  String get calendarAddEvent => 'Add event';

  @override
  String get calendarAddProfessorAppointment => 'Add professor appointment';

  @override
  String get screenAddEditEventTitle => 'Add or edit event';

  @override
  String get eventSave => 'Save event';

  @override
  String get screenCalendarEventDetailTitle => 'Event details';

  @override
  String get eventBackToCalendar => 'Back to calendar';

  @override
  String get screenReviewCalendarAdditionsTitle => 'Review calendar additions';

  @override
  String get calendarAddSelected => 'Add selected to calendar';

  @override
  String get screenProfessorAppointmentTitle => 'Professor appointment';

  @override
  String get appointmentSave => 'Save appointment to calendar';

  @override
  String get screenChangeTestDateTitle => 'Change test date';

  @override
  String get testDateSavePersonalChange => 'Save personal change';

  @override
  String get screenStudyBuddyTitle => 'Study Buddy';

  @override
  String get studyBuddyHawksView => 'Hawks';

  @override
  String get studyBuddyListView => 'List';

  @override
  String get studyBuddyViewInvitations => 'View invitations';

  @override
  String get studyBuddyPrivacyNotice =>
      'Only information you approve is shared after a connection is accepted.';

  @override
  String get screenStudyBuddyMatchTitle => 'Study Buddy match';

  @override
  String get studyBuddySendInvitation => 'Send invitation';

  @override
  String get studyBuddyHideMatch => 'Hide this match';

  @override
  String get screenStudyBuddyInvitationsTitle => 'Invitations';

  @override
  String get studyBuddyReceived => 'Received';

  @override
  String get studyBuddySent => 'Sent';

  @override
  String get studyBuddyAcceptInvitation => 'Accept invitation';

  @override
  String get studyBuddyDecline => 'Decline';

  @override
  String get screenConnectedClassmateTitle => 'Connected classmate';

  @override
  String get studyBuddyViewSharedProfile => 'View shared profile';

  @override
  String get studyBuddyRemoveConnection => 'Remove connection';

  @override
  String get connectUnavailableTitle => 'Connect is not available yet';

  @override
  String get connectUnavailableMessage =>
      'Study Buddy needs an approved campus service and consent contract before live student matching can be enabled.';

  @override
  String get connectUnavailableAction => 'Explore campus support';

  @override
  String get connectNoMatchesTitle => 'No matches to show';

  @override
  String get connectNoMatchesMessage =>
      'Try another course later. Red Hawks will never show a student who has not opted in.';

  @override
  String get screenTutoringTitle => 'Tutoring';

  @override
  String get tutoringAll => 'All';

  @override
  String get tutoringOnline => 'Online';

  @override
  String get tutoringCampus => 'Campus';

  @override
  String get tutoringUnavailableMessage =>
      'Live tutoring listings are unavailable until the campus directory is connected.';

  @override
  String get screenTutoringDetailsTitle => 'Tutoring details';

  @override
  String get tutoringOpenBooking => 'Open booking or contact';

  @override
  String get screenCampusResourcesTitle => 'Campus resources';

  @override
  String get campusResourcesSearchHint => 'Search by service';

  @override
  String get campusResourcesUnavailableMessage =>
      'Live campus services are unavailable until an approved directory is connected.';

  @override
  String get screenCampusResourceDetailTitle => 'Campus resource detail';

  @override
  String get campusResourceOpenOfficialPage => 'Open official service page';

  @override
  String get screenMoreTitle => 'More';

  @override
  String get screenProfileLanguageTitle => 'Profile and language';

  @override
  String get profilePreferredLanguage => 'Preferred language';

  @override
  String get profileSave => 'Save profile';

  @override
  String get profileEmailManagedByProvider =>
      'Email changes are managed by the secure identity provider.';

  @override
  String get screenChangePasswordTitle => 'Change password';

  @override
  String get changePasswordHostedBody =>
      'Password changes are completed on the secure identity-provider page.';

  @override
  String get changePasswordAction => 'Continue to change password';

  @override
  String get screenProfilePhotoTitle => 'Profile photo';

  @override
  String get profilePhotoChoose => 'Choose a photo';

  @override
  String get profilePhotoUseDefault => 'Use default avatar';

  @override
  String get profilePhotoRemove => 'Remove photo';

  @override
  String get screenProgressTitle => 'Progress';

  @override
  String get progressCourseProgress => 'Course progress';

  @override
  String get progressDegreeMap => 'Degree map';

  @override
  String get progressTermGoals => 'Term goals';

  @override
  String get progressUnavailableMessage =>
      'Progress metrics are unavailable until the campus progress service is connected.';

  @override
  String get screenDegreeMapTitle => 'Degree map';

  @override
  String get degreeMapUploadReplace => 'Upload or replace degree map';

  @override
  String get screenReviewDegreeMapTitle => 'Review degree map';

  @override
  String get degreeMapConfirm => 'Confirm degree map';

  @override
  String get screenTermGoalsTitle => 'Term goals';

  @override
  String get screenAccessibilityTitle => 'Accessibility';

  @override
  String get accessibilityTextSize => 'Text size';

  @override
  String get accessibilityDarkMode => 'Dark mode';

  @override
  String get accessibilitySmallest => 'Smallest';

  @override
  String get accessibilityLargest => 'Largest';

  @override
  String get screenNotificationSettingsTitle => 'Notification settings';

  @override
  String get notificationsMobilePush => 'Mobile push';

  @override
  String get notificationsEmail => 'Email notifications';

  @override
  String get notificationsStudyReminders => 'Study reminders';

  @override
  String get notificationsMicrosoftTeams => 'Microsoft Teams notifications';

  @override
  String get notificationsOpenInbox => 'Open notification inbox';

  @override
  String get screenLinkMicrosoftTeamsTitle => 'Link Microsoft Teams';

  @override
  String get teamsUnavailableMessage =>
      'Microsoft Teams linking is not enabled for this account.';

  @override
  String get teamsContinue => 'Continue to Microsoft';

  @override
  String get screenPrivacyDataTitle => 'Privacy and data';

  @override
  String get privacyAnalytics => 'Optional product analytics';

  @override
  String get privacyDiscoverability => 'Study Buddy discoverability';

  @override
  String get privacyPublicProfile => 'Public profile';

  @override
  String get privacyDeleteSchedule => 'Delete schedule';

  @override
  String get privacyDeleteAccount => 'Delete account';

  @override
  String get screenDeleteScheduleTitle => 'Delete schedule?';

  @override
  String get deleteScheduleBody =>
      'This removes your saved schedule entries. Your courses and account stay available.';

  @override
  String get screenDeleteAccountTitle => 'Delete account?';

  @override
  String get deleteAccountBody =>
      'This starts the verified account-deletion process. It cannot be undone after completion.';

  @override
  String get deleteAccountReauthenticate =>
      'Continue to secure reauthentication';

  @override
  String get screenHelpSupportTitle => 'Help and support';

  @override
  String get helpSearchHint => 'Search help';

  @override
  String get helpAppHelp => 'App help';

  @override
  String get helpReportProblem => 'Report a problem';

  @override
  String get screenReportProblemTitle => 'Report a problem';

  @override
  String get reportProblemTopic => 'Topic';

  @override
  String get reportProblemMessage => 'Message';

  @override
  String get reportProblemReplyEmail => 'Reply email (optional)';

  @override
  String get reportProblemSubmit => 'Submit report';

  @override
  String get reportProblemUnavailableMessage =>
      'Problem reporting is unavailable until the support service is connected.';

  @override
  String get screenHelpArticleTitle => 'Help article';

  @override
  String get screenSignOutConfirmationTitle => 'Sign out?';

  @override
  String get signOutConfirmationBody => 'You can sign back in at any time.';

  @override
  String get signOutConfirmAction => 'Sign out';
}

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'ريد هوكس';

  @override
  String get brandCollegeName => 'لاغوارديا';

  @override
  String get brandProductName => 'ريد هوكس';

  @override
  String get brandSemanticLabel => 'نجاح طلاب لاغوارديا ريد هوكس';

  @override
  String get tabHome => 'الرئيسية';

  @override
  String get tabCourses => 'المقررات';

  @override
  String get tabCalendar => 'التقويم';

  @override
  String get tabConnect => 'التواصل';

  @override
  String get tabMore => 'المزيد';

  @override
  String get commonBack => 'رجوع';

  @override
  String get commonCancel => 'إلغاء';

  @override
  String get commonContinue => 'متابعة';

  @override
  String get commonApply => 'تطبيق';

  @override
  String get commonSave => 'حفظ';

  @override
  String get commonRetry => 'إعادة المحاولة';

  @override
  String get commonClose => 'إغلاق';

  @override
  String get commonDone => 'تم';

  @override
  String get commonEdit => 'تعديل';

  @override
  String get commonDelete => 'حذف';

  @override
  String get commonRemove => 'إزالة';

  @override
  String get commonChange => 'تغيير';

  @override
  String get commonSkipForNow => 'تخطي الآن';

  @override
  String get commonAdd => 'إضافة';

  @override
  String get commonConfirm => 'تأكيد';

  @override
  String get commonSubmit => 'إرسال';

  @override
  String get commonSearch => 'بحث';

  @override
  String get commonOpen => 'فتح';

  @override
  String get commonLearnMore => 'معرفة المزيد';

  @override
  String get commonSignIn => 'تسجيل الدخول';

  @override
  String get commonSignOut => 'تسجيل الخروج';

  @override
  String get commonNext => 'التالي';

  @override
  String get commonPrevious => 'السابق';

  @override
  String get commonRefresh => 'تحديث';

  @override
  String get commonViewDetails => 'عرض التفاصيل';

  @override
  String get commonSelected => 'محدد';

  @override
  String get commonOptional => 'اختياري';

  @override
  String get commonRequired => 'مطلوب';

  @override
  String get commonLoading => 'جارٍ التحميل';

  @override
  String get commonSuccess => 'تم بنجاح';

  @override
  String get commonPending => 'قيد الانتظار';

  @override
  String get commonExpired => 'منتهي الصلاحية';

  @override
  String get commonUnavailable => 'غير متاح';

  @override
  String get commonNotAvailable => 'غير متوفر';

  @override
  String get commonTryAgain => 'حاول مرة أخرى';

  @override
  String get commonGenericErrorTitle => 'تعذر تحميل هذا الآن';

  @override
  String get commonGenericErrorMessage =>
      'تحقق من اتصالك وحاول مرة أخرى. بيانات حسابك آمنة.';

  @override
  String get commonOfflineTitle => 'أنت غير متصل بالإنترنت';

  @override
  String get commonOfflineMessage =>
      'أعد الاتصال لتحديث هذه المعلومات. لم يتم حفظ أي بيانات جديدة.';

  @override
  String get commonEmptyTitle => 'لا يوجد شيء هنا بعد';

  @override
  String commonPercentComplete(int percent) {
    return 'اكتمل $percent%';
  }

  @override
  String commonItemsSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم تحديد $count عناصر',
      one: 'تم تحديد عنصر واحد',
      zero: 'لم يتم تحديد أي عنصر',
    );
    return '$_temp0';
  }

  @override
  String commonPageOf(int current, int total) {
    return 'الصفحة $current من $total';
  }

  @override
  String get stateLoadingAccount => 'جارٍ تحميل حسابك';

  @override
  String get stateLoadingCourses => 'جارٍ تحميل المقررات';

  @override
  String get stateLoadingCalendar => 'جارٍ تحميل التقويم';

  @override
  String get stateLoadingConnect => 'جارٍ تحميل التواصل';

  @override
  String get stateLoadingProfile => 'جارٍ تحميل الملف الشخصي';

  @override
  String get stateLoadingNotifications => 'جارٍ تحميل الإشعارات';

  @override
  String get stateSavingChanges => 'جارٍ حفظ التغييرات';

  @override
  String get stateAuthenticating => 'جارٍ تسجيل دخولك بأمان';

  @override
  String get stateOpeningIdentityProvider =>
      'جارٍ فتح صفحة تسجيل الدخول الآمنة';

  @override
  String get stateImportingSyllabus => 'جارٍ استيراد المنهج الدراسي';

  @override
  String get stateReconnecting => 'جارٍ إعادة الاتصال';

  @override
  String get stateSaved => 'تم الحفظ';

  @override
  String get stateChangesNotSaved => 'لم يتم حفظ تغييراتك';

  @override
  String get stateActionUnavailable => 'هذا الإجراء غير متاح بعد';

  @override
  String stateImportProgress(int percent) {
    return 'جارٍ الاستيراد: $percent%';
  }

  @override
  String get navOpenNotifications => 'فتح الإشعارات';

  @override
  String get languageChooseTitle => 'اختر اللغة';

  @override
  String get languagePreferencesSubtitle => 'تفضيلات اللغة';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageSpanish => 'Español';

  @override
  String get languageArabic => 'العربية';

  @override
  String get languageRightToLeft => 'العربية · من اليمين إلى اليسار';

  @override
  String get languageApply => 'تطبيق اللغة';

  @override
  String get languageAppliedAnnouncement => 'تم تحديث اللغة';

  @override
  String get languageContentPreservedNotice =>
      'تبقى رموز المقررات وملفات المناهج الأصلية بصيغتها الأصلية.';

  @override
  String get themeAppearanceTitle => 'المظهر';

  @override
  String get themeUseDeviceSetting => 'استخدام إعداد الجهاز';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeDark => 'داكن';

  @override
  String get themeUpdatedAnnouncement => 'تم تحديث المظهر';

  @override
  String get welcomeTitle => 'مرحبًا بك في ريد هوكس';

  @override
  String get welcomeValueProposition =>
      'إنه أكثر من تطبيق تقويم؛ إنه شريكك الأكاديمي.';

  @override
  String get welcomeGetStarted => 'ابدأ';

  @override
  String get welcomeSignIn => 'تسجيل الدخول';

  @override
  String get welcomeChooseLanguage => 'اختر اللغة';

  @override
  String get signInTitle => 'تسجيل الدخول';

  @override
  String get signInSubtitle =>
      'استخدم حساب لاغوارديا من خلال موفر الهوية الآمن.';

  @override
  String get signInCollegeProvider => 'المتابعة بحساب الكلية';

  @override
  String get signInGoogleProvider => 'المتابعة باستخدام Google';

  @override
  String get signInHostedExplanation =>
      'تُدخل كلمة المرور فقط في صفحة موفر الهوية الآمنة. لا يجمعها ريد هوكس مطلقًا.';

  @override
  String get signInOpeningProvider => 'جارٍ فتح تسجيل الدخول الآمن…';

  @override
  String get signInCancelled =>
      'تم إلغاء تسجيل الدخول. يمكنك المحاولة مجددًا عندما تكون مستعدًا.';

  @override
  String get signInFailed => 'تعذر إكمال تسجيل الدخول. حاول مرة أخرى.';

  @override
  String get signInProviderUnavailable =>
      'تسجيل الدخول الآمن غير متاح مؤقتًا. حاول لاحقًا أو تواصل مع دعم الحرم الجامعي.';

  @override
  String get createAccountTitle => 'إنشاء حساب';

  @override
  String get createAccountBody =>
      'يتم إنشاء الحساب بأمان من خلال موفر الهوية في لاغوارديا.';

  @override
  String get createAccountAction => 'المتابعة لإنشاء الحساب';

  @override
  String get createAccountUnavailable =>
      'التسجيل عبر الإنترنت غير مفعّل لدى موفر الهوية هذا. تواصل مع دعم لاغوارديا للوصول إلى الحساب.';

  @override
  String get verifyEmailTitle => 'تحقق من بريدك الإلكتروني';

  @override
  String get verifyEmailBody =>
      'أكمل التحقق في صفحة موفر الهوية الآمنة، ثم عُد إلى هنا.';

  @override
  String get verifyEmailContinue => 'المتابعة بعد التحقق';

  @override
  String get verifyEmailResend => 'إعادة إرسال رسالة التحقق';

  @override
  String get verifyEmailChange => 'تغيير البريد الإلكتروني';

  @override
  String get verificationResentTitle => 'أُعيد إرسال رسالة التحقق';

  @override
  String get verificationResentBody =>
      'تم طلب رسالة تحقق جديدة من موفر الهوية. تحقق من صندوق الوارد أو البريد غير المرغوب فيه.';

  @override
  String get verificationResentCooldown =>
      'يمكنك طلب رسالة أخرى بعد انتهاء مهلة موفر الهوية.';

  @override
  String get verificationBack => 'العودة إلى التحقق';

  @override
  String get changeEmailTitle => 'تغيير البريد الإلكتروني';

  @override
  String get changeEmailBody =>
      'يتولى موفر الهوية الآمن تغييرات البريد الإلكتروني. يظل عنوانك الحالي الموثق فعالًا حتى تأكيد التغيير.';

  @override
  String get changeEmailAction => 'المتابعة لتغيير البريد الإلكتروني';

  @override
  String get onboardingPreferencesTitle => 'تفضيلات اختيارية';

  @override
  String get onboardingPreferencesSubtitle => 'اجعل ريد هوكس مناسبًا لك.';

  @override
  String get onboardingEmailVerified => 'تم التحقق من البريد الإلكتروني';

  @override
  String get onboardingStudyReminders => 'تذكيرات الدراسة';

  @override
  String get onboardingPersonalizedTips => 'نصائح مخصصة';

  @override
  String get onboardingPreferredLanguage => 'اللغة المفضلة';

  @override
  String get resetPasswordTitle => 'إعادة تعيين كلمة المرور';

  @override
  String get resetPasswordBody =>
      'تتم استعادة كلمة المرور في صفحة موفر الهوية الآمنة.';

  @override
  String get resetPasswordAction => 'المتابعة إلى استعادة كلمة المرور';

  @override
  String get resetPasswordUnavailable =>
      'استعادة كلمة المرور المستضافة غير مفعّلة. تواصل مع دعم لاغوارديا للمساعدة في الحساب.';

  @override
  String get identityProviderUnavailableTitle => 'إجراء الهوية غير متاح';

  @override
  String get identityProviderUnavailableBody =>
      'لا يدعم موفر الهوية هذا حاليًا هذا الإجراء من ريد هوكس.';

  @override
  String get identityProviderReturnToSignIn => 'العودة إلى تسجيل الدخول';

  @override
  String get screenHomeTitle => 'الرئيسية';

  @override
  String get homeComingUp => 'القادم';

  @override
  String get homePlanYourWeek => 'خطط لأسبوعك';

  @override
  String get homeMyWeek => 'أسبوعي';

  @override
  String get homeStudyPlan => 'خطة الدراسة';

  @override
  String get homeAddSyllabus => 'إضافة منهج دراسي';

  @override
  String get homeViewCalendar => 'عرض التقويم';

  @override
  String get screenMyWeekTitle => 'أسبوعي';

  @override
  String get myWeekThisWeek => 'هذا الأسبوع';

  @override
  String get myWeekCompleted => 'مكتمل';

  @override
  String get myWeekNextWeek => 'الأسبوع القادم';

  @override
  String get myWeekAll => 'الكل';

  @override
  String get myWeekMarkComplete => 'وضع علامة مكتمل';

  @override
  String get myWeekUndo => 'تراجع';

  @override
  String get screenWeeklyStudyPlanTitle => 'خطة دراستك الأسبوعية';

  @override
  String get studyPlanReviewTimes => 'مراجعة الأوقات والإضافة';

  @override
  String get studyPlanAddCustomBlock => 'إضافة فترة دراسة مخصصة';

  @override
  String get screenAddStudyBlockTitle => 'إضافة فترة دراسة';

  @override
  String get studyBlockSave => 'حفظ فترة الدراسة';

  @override
  String get studyBlockOverlapWarning =>
      'يتداخل هذا الوقت مع عنصر آخر في التقويم. راجعه قبل الحفظ.';

  @override
  String get screenStudySessionTitle => 'جلسة دراسة';

  @override
  String get studySessionMarkComplete => 'وضع علامة مكتملة';

  @override
  String get studySessionReschedule => 'إعادة الجدولة';

  @override
  String get screenAskForHelpTitle => 'طلب المساعدة';

  @override
  String get askForHelpQuestion => 'كيف تود الحصول على المساعدة؟';

  @override
  String get screenLessonDetailTitle => 'تفاصيل الدرس';

  @override
  String get lessonOpenMaterials => 'فتح مواد المقرر';

  @override
  String get screenNotificationsTitle => 'الإشعارات';

  @override
  String get notificationsMarkAllRead => 'تحديد الكل كمقروء';

  @override
  String get screenCoursesTitle => 'مقرراتي';

  @override
  String get coursesCurrent => 'الحالية';

  @override
  String get coursesPast => 'السابقة';

  @override
  String get coursesTerm => 'الفصل الدراسي';

  @override
  String get coursesReadOnlyNotice => 'المقررات السابقة للقراءة فقط.';

  @override
  String get screenAddSyllabusTitle => 'إضافة منهج دراسي';

  @override
  String get syllabusChooseFile => 'اختيار ملف المنهج';

  @override
  String get syllabusExtractDetails => 'استخراج التفاصيل';

  @override
  String get screenImportStatusTitle => 'حالة الاستيراد';

  @override
  String get importCancel => 'إلغاء الاستيراد';

  @override
  String get importReviewDetails => 'مراجعة التفاصيل المستخرجة';

  @override
  String get screenReviewSyllabusImportTitle => 'مراجعة استيراد المنهج';

  @override
  String get importAddDatesToCalendar => 'إضافة التواريخ المؤكدة إلى التقويم';

  @override
  String get importConfirm => 'تأكيد الاستيراد';

  @override
  String get screenEditExtractedFieldTitle => 'تعديل الحقل المستخرج';

  @override
  String get screenCourseOverviewTitle => 'نظرة عامة على المقرر';

  @override
  String get courseOverview => 'نظرة عامة';

  @override
  String get courseTasks => 'المهام';

  @override
  String get courseGrades => 'الدرجات';

  @override
  String get courseSchedule => 'الجدول';

  @override
  String get courseMaterials => 'المواد';

  @override
  String get courseAskSyllabus => 'اسأل منهجي';

  @override
  String get screenCourseTasksTitle => 'مهام المقرر';

  @override
  String get tasksSortByDueDate => 'الترتيب حسب موعد التسليم';

  @override
  String get tasksAdd => 'إضافة مهمة';

  @override
  String get screenProfessorOfficeHoursTitle => 'الأستاذ والساعات المكتبية';

  @override
  String get officeHoursViewSource => 'عرض مصدر المنهج';

  @override
  String get officeHoursEmailProfessor => 'مراسلة الأستاذ';

  @override
  String get officeHoursAddAppointment => 'إضافة موعد إلى التقويم';

  @override
  String get screenAddEditTaskTitle => 'إضافة مهمة أو تعديلها';

  @override
  String get taskSave => 'حفظ المهمة';

  @override
  String get screenExamDetailTitle => 'تفاصيل الاختبار';

  @override
  String get examPlanStudyTime => 'تخطيط وقت الدراسة';

  @override
  String get screenAssignmentDetailTitle => 'تفاصيل الواجب';

  @override
  String get assignmentAddStudyTime => 'إضافة وقت للدراسة';

  @override
  String get assignmentMarkDone => 'وضع علامة منجز';

  @override
  String get screenCourseScheduleTitle => 'جدول المقرر';

  @override
  String get scheduleReviewDates => 'مراجعة التواريخ لإضافتها';

  @override
  String get screenGradesTitle => 'الدرجات';

  @override
  String get gradesEstimated => 'الدرجة التقديرية';

  @override
  String get gradesSave => 'حفظ الدرجات';

  @override
  String get screenGradingBreakdownTitle => 'تفصيل الدرجات';

  @override
  String get screenCourseMaterialsTitle => 'مواد المقرر';

  @override
  String get materialsViewSyllabus => 'عرض المنهج';

  @override
  String get materialsStudyResources => 'موارد الدراسة';

  @override
  String get screenSyllabusViewerTitle => 'عارض المنهج';

  @override
  String get syllabusOpenOriginal => 'فتح الملف الأصلي';

  @override
  String get screenStudyResourcesTitle => 'موارد الدراسة';

  @override
  String get screenAskYourSyllabusTitle => 'اسأل منهجك';

  @override
  String get askSyllabusInputHint => 'اطرح سؤالًا آخر…';

  @override
  String get askSyllabusSend => 'إرسال السؤال';

  @override
  String get askSyllabusEvidenceNotice =>
      'تحقق دائمًا من التواريخ المهمة باستخدام الصفحة المستشهد بها.';

  @override
  String get screenCalendarTitle => 'التقويم';

  @override
  String get calendarAgenda => 'الأجندة';

  @override
  String get calendarWeekGrid => 'شبكة الأسبوع';

  @override
  String get calendarAddEvent => 'إضافة حدث';

  @override
  String get calendarAddProfessorAppointment => 'إضافة موعد مع الأستاذ';

  @override
  String get screenAddEditEventTitle => 'إضافة حدث أو تعديله';

  @override
  String get eventSave => 'حفظ الحدث';

  @override
  String get screenCalendarEventDetailTitle => 'تفاصيل الحدث';

  @override
  String get eventBackToCalendar => 'العودة إلى التقويم';

  @override
  String get screenReviewCalendarAdditionsTitle => 'مراجعة إضافات التقويم';

  @override
  String get calendarAddSelected => 'إضافة المحدد إلى التقويم';

  @override
  String get screenProfessorAppointmentTitle => 'موعد مع الأستاذ';

  @override
  String get appointmentSave => 'حفظ الموعد في التقويم';

  @override
  String get screenChangeTestDateTitle => 'تغيير تاريخ الاختبار';

  @override
  String get testDateSavePersonalChange => 'حفظ التغيير الشخصي';

  @override
  String get screenStudyBuddyTitle => 'رفيق الدراسة';

  @override
  String get studyBuddyHawksView => 'الصقور';

  @override
  String get studyBuddyListView => 'القائمة';

  @override
  String get studyBuddyViewInvitations => 'عرض الدعوات';

  @override
  String get studyBuddyPrivacyNotice =>
      'لا تتم مشاركة سوى المعلومات التي توافق عليها بعد قبول الاتصال.';

  @override
  String get screenStudyBuddyMatchTitle => 'توافق رفيق الدراسة';

  @override
  String get studyBuddySendInvitation => 'إرسال دعوة';

  @override
  String get studyBuddyHideMatch => 'إخفاء هذا التوافق';

  @override
  String get screenStudyBuddyInvitationsTitle => 'الدعوات';

  @override
  String get studyBuddyReceived => 'الواردة';

  @override
  String get studyBuddySent => 'المرسلة';

  @override
  String get studyBuddyAcceptInvitation => 'قبول الدعوة';

  @override
  String get studyBuddyDecline => 'رفض';

  @override
  String get screenConnectedClassmateTitle => 'زميل متصل';

  @override
  String get studyBuddyViewSharedProfile => 'عرض الملف المشترك';

  @override
  String get studyBuddyRemoveConnection => 'إزالة الاتصال';

  @override
  String get connectUnavailableTitle => 'التواصل غير متاح بعد';

  @override
  String get connectUnavailableMessage =>
      'يحتاج رفيق الدراسة إلى خدمة حرم جامعي معتمدة وعقد موافقة قبل تفعيل مطابقة الطلاب الفعلية.';

  @override
  String get connectUnavailableAction => 'استكشاف دعم الحرم الجامعي';

  @override
  String get connectNoMatchesTitle => 'لا توجد نتائج مطابقة';

  @override
  String get connectNoMatchesMessage =>
      'جرّب مقررًا آخر لاحقًا. لن يعرض ريد هوكس طالبًا لم يوافق على المشاركة.';

  @override
  String get screenTutoringTitle => 'الدروس الخصوصية';

  @override
  String get tutoringAll => 'الكل';

  @override
  String get tutoringOnline => 'عبر الإنترنت';

  @override
  String get tutoringCampus => 'الحرم الجامعي';

  @override
  String get tutoringUnavailableMessage =>
      'قوائم الدروس الخصوصية المباشرة غير متاحة حتى يتم ربط دليل الحرم الجامعي.';

  @override
  String get screenTutoringDetailsTitle => 'تفاصيل الدروس الخصوصية';

  @override
  String get tutoringOpenBooking => 'فتح الحجز أو التواصل';

  @override
  String get screenCampusResourcesTitle => 'موارد الحرم الجامعي';

  @override
  String get campusResourcesSearchHint => 'البحث حسب الخدمة';

  @override
  String get campusResourcesUnavailableMessage =>
      'خدمات الحرم الجامعي المباشرة غير متاحة حتى يتم ربط دليل معتمد.';

  @override
  String get screenCampusResourceDetailTitle => 'تفاصيل مورد الحرم الجامعي';

  @override
  String get campusResourceOpenOfficialPage => 'فتح صفحة الخدمة الرسمية';

  @override
  String get screenMoreTitle => 'المزيد';

  @override
  String get screenProfileLanguageTitle => 'الملف الشخصي واللغة';

  @override
  String get profilePreferredLanguage => 'اللغة المفضلة';

  @override
  String get profileSave => 'حفظ الملف الشخصي';

  @override
  String get profileEmailManagedByProvider =>
      'يدير موفر الهوية الآمن تغييرات البريد الإلكتروني.';

  @override
  String get screenChangePasswordTitle => 'تغيير كلمة المرور';

  @override
  String get changePasswordHostedBody =>
      'يتم تغيير كلمة المرور في صفحة موفر الهوية الآمنة.';

  @override
  String get changePasswordAction => 'المتابعة لتغيير كلمة المرور';

  @override
  String get screenProfilePhotoTitle => 'صورة الملف الشخصي';

  @override
  String get profilePhotoChoose => 'اختيار صورة';

  @override
  String get profilePhotoUseDefault => 'استخدام الصورة الرمزية الافتراضية';

  @override
  String get profilePhotoRemove => 'إزالة الصورة';

  @override
  String get screenProgressTitle => 'التقدم';

  @override
  String get progressCourseProgress => 'تقدم المقرر';

  @override
  String get progressDegreeMap => 'خريطة الدرجة العلمية';

  @override
  String get progressTermGoals => 'أهداف الفصل';

  @override
  String get progressUnavailableMessage =>
      'مقاييس التقدم غير متاحة حتى يتم ربط خدمة تقدم الحرم الجامعي.';

  @override
  String get screenDegreeMapTitle => 'خريطة الدرجة العلمية';

  @override
  String get degreeMapUploadReplace => 'رفع خريطة الدرجة أو استبدالها';

  @override
  String get screenReviewDegreeMapTitle => 'مراجعة خريطة الدرجة';

  @override
  String get degreeMapConfirm => 'تأكيد خريطة الدرجة';

  @override
  String get screenTermGoalsTitle => 'أهداف الفصل';

  @override
  String get screenAccessibilityTitle => 'إمكانية الوصول';

  @override
  String get accessibilityTextSize => 'حجم النص';

  @override
  String get accessibilityDarkMode => 'الوضع الداكن';

  @override
  String get accessibilitySmallest => 'الأصغر';

  @override
  String get accessibilityLargest => 'الأكبر';

  @override
  String get screenNotificationSettingsTitle => 'إعدادات الإشعارات';

  @override
  String get notificationsMobilePush => 'إشعارات الهاتف';

  @override
  String get notificationsEmail => 'إشعارات البريد الإلكتروني';

  @override
  String get notificationsStudyReminders => 'تذكيرات الدراسة';

  @override
  String get notificationsMicrosoftTeams => 'إشعارات Microsoft Teams';

  @override
  String get notificationsOpenInbox => 'فتح صندوق الإشعارات';

  @override
  String get screenLinkMicrosoftTeamsTitle => 'ربط Microsoft Teams';

  @override
  String get teamsUnavailableMessage =>
      'ربط Microsoft Teams غير مفعّل لهذا الحساب.';

  @override
  String get teamsContinue => 'المتابعة إلى Microsoft';

  @override
  String get screenPrivacyDataTitle => 'الخصوصية والبيانات';

  @override
  String get privacyAnalytics => 'تحليلات المنتج الاختيارية';

  @override
  String get privacyDiscoverability => 'إمكانية العثور عليك في رفيق الدراسة';

  @override
  String get privacyPublicProfile => 'الملف الشخصي العام';

  @override
  String get privacyDeleteSchedule => 'حذف الجدول';

  @override
  String get privacyDeleteAccount => 'حذف الحساب';

  @override
  String get screenDeleteScheduleTitle => 'حذف الجدول؟';

  @override
  String get deleteScheduleBody =>
      'يؤدي هذا إلى إزالة إدخالات جدولك المحفوظة. ستظل مقرراتك وحسابك متاحين.';

  @override
  String get screenDeleteAccountTitle => 'حذف الحساب؟';

  @override
  String get deleteAccountBody =>
      'يبدأ هذا عملية حذف الحساب الموثقة. لا يمكن التراجع عنها بعد اكتمالها.';

  @override
  String get deleteAccountReauthenticate =>
      'المتابعة إلى إعادة المصادقة الآمنة';

  @override
  String get screenHelpSupportTitle => 'المساعدة والدعم';

  @override
  String get helpSearchHint => 'البحث في المساعدة';

  @override
  String get helpAppHelp => 'مساعدة التطبيق';

  @override
  String get helpReportProblem => 'الإبلاغ عن مشكلة';

  @override
  String get screenReportProblemTitle => 'الإبلاغ عن مشكلة';

  @override
  String get reportProblemTopic => 'الموضوع';

  @override
  String get reportProblemMessage => 'الرسالة';

  @override
  String get reportProblemReplyEmail => 'بريد الرد (اختياري)';

  @override
  String get reportProblemSubmit => 'إرسال البلاغ';

  @override
  String get reportProblemUnavailableMessage =>
      'الإبلاغ عن المشكلات غير متاح حتى يتم ربط خدمة الدعم.';

  @override
  String get screenHelpArticleTitle => 'مقالة مساعدة';

  @override
  String get screenSignOutConfirmationTitle => 'تسجيل الخروج؟';

  @override
  String get signOutConfirmationBody => 'يمكنك تسجيل الدخول مجددًا في أي وقت.';

  @override
  String get signOutConfirmAction => 'تسجيل الخروج';
}

import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

/// Feature-local en/es/ar onboarding copy until the shared ARB catalog lands.
class OnboardingStrings {
  const OnboardingStrings(this.languageCode);

  factory OnboardingStrings.of(BuildContext context) =>
      OnboardingStrings(Localizations.localeOf(context).languageCode);

  static const supportedLanguageCodes = <String>['en', 'es', 'ar'];

  static const nativeLanguageNames = <String, String>{
    'en': 'English',
    'es': 'Español',
    'ar': 'العربية',
  };

  final String languageCode;

  String _t(String en, String es, String ar) => switch (languageCode) {
    'es' => es,
    'ar' => ar,
    _ => en,
  };

  // Keeps an LTR email address intact inside RTL sentences.
  static String isolate(String value) =>
      '${String.fromCharCode(0x2068)}$value${String.fromCharCode(0x2069)}';

  static String nativeName(String code) =>
      nativeLanguageNames[code] ?? nativeLanguageNames['en']!;

  String get back => _t('Back', 'Atrás', 'رجوع');
  String get emailLabel =>
      _t('Student email', 'Correo estudiantil', 'البريد الإلكتروني الجامعي');
  String get emailHint => 'name@live.lagcc.cuny.edu';
  String get emailOptionalHelper => _t(
    'Optional. Only used to fill in the secure page.',
    'Opcional. Solo se usa para completar la página segura.',
    'اختياري. يُستخدم فقط لملء الصفحة الآمنة.',
  );
  String get emailInvalid => _t(
    'Enter a valid email address.',
    'Introduce un correo electrónico válido.',
    'أدخل عنوان بريد إلكتروني صالحًا.',
  );
  String get emailRequired => _t(
    'Enter your new college email.',
    'Introduce tu nuevo correo de la universidad.',
    'أدخل بريدك الجامعي الجديد.',
  );
  String get tryAgain => _t('Try again', 'Intentar de nuevo', 'حاول مرة أخرى');
  String get continueLabel => _t('Continue', 'Continuar', 'متابعة');
  String get cancel => _t('Cancel', 'Cancelar', 'إلغاء');
  String get securePageBusy => _t(
    'Finish on the secure page…',
    'Termina en la página segura…',
    'أكمل الخطوات في الصفحة الآمنة…',
  );
  String get passwordNeverSeen => _t(
    'Red Hawks never sees or stores your password.',
    'Red Hawks nunca ve ni guarda tu contraseña.',
    'لا يطّلع Red Hawks على كلمة مرورك ولا يحفظها.',
  );

  String get welcomeTaglineLead => _t(
    "It's more than just a calendar app,",
    'Es más que una app de calendario,',
    'إنه أكثر من مجرد تطبيق تقويم،',
  );
  String get welcomeTaglineEmphasis => _t(
    "it's your academic career.",
    'es tu carrera académica.',
    'إنه مسيرتك الأكاديمية.',
  );
  String get getStarted => _t('Get started', 'Comenzar', 'ابدأ الآن');
  String get signInLink => _t('Sign in', 'Iniciar sesión', 'تسجيل الدخول');
  String get chooseLanguageLink =>
      _t('Choose language', 'Elegir idioma', 'اختر اللغة');
  String languageButtonLabel(String name) => _t(
    'Language: $name. Choose language',
    'Idioma: $name. Elegir idioma',
    'اللغة: $name. اختر اللغة',
  );

  String get signInTitle => _t('Sign in', 'Iniciar sesión', 'تسجيل الدخول');
  String get signInSubtitle => _t(
    'Use your LaGuardia student email.',
    'Usa tu correo estudiantil de LaGuardia.',
    'استخدم بريدك الطلابي في LaGuardia.',
  );
  String get continueWithCollege => _t(
    'Continue with college account',
    'Continuar con la cuenta universitaria',
    'المتابعة بحساب الكلية',
  );
  String get continueWithGoogle => _t(
    'Continue with Google',
    'Continuar con Google',
    'المتابعة باستخدام Google',
  );
  String get signInHostedNote => _t(
    "You'll sign in on the secure LaGuardia page.",
    'Iniciarás sesión en la página segura de LaGuardia.',
    'ستسجّل الدخول عبر صفحة LaGuardia الآمنة.',
  );
  String get forgotPassword => _t(
    'Forgot password?',
    '¿Olvidaste tu contraseña?',
    'هل نسيت كلمة المرور؟',
  );
  String get newToRedHawks =>
      _t('New to Red Hawks?', '¿Nuevo en Red Hawks?', 'جديد على Red Hawks؟');
  String get createAccountLink =>
      _t('Create Account', 'Crear cuenta', 'إنشاء حساب');
  String get signInCancelled => _t(
    'Sign-in was cancelled. You can try again.',
    'Se canceló el inicio de sesión. Puedes intentarlo de nuevo.',
    'تم إلغاء تسجيل الدخول. يمكنك المحاولة مرة أخرى.',
  );
  String get signInFailed => _t(
    "Sign-in couldn't be completed. Try again.",
    'No se pudo completar el inicio de sesión. Inténtalo de nuevo.',
    'تعذّر إكمال تسجيل الدخول. حاول مرة أخرى.',
  );
  String get serviceUnavailable => _t(
    "Red Hawks couldn't finish loading your account. Check your connection and try again.",
    'Red Hawks no pudo terminar de cargar tu cuenta. Revisa tu conexión e inténtalo de nuevo.',
    'تعذّر على Red Hawks إكمال تحميل حسابك. تحقّق من اتصالك وحاول مرة أخرى.',
  );
  String get policyNote => _t(
    'By continuing, you agree to the university acceptable-use and privacy policies.',
    'Al continuar, aceptas las políticas de uso aceptable y privacidad de la universidad.',
    'بالمتابعة، فإنك توافق على سياسات الاستخدام المقبول والخصوصية الخاصة بالجامعة.',
  );

  String get createTitle => _t('Create Account', 'Crear cuenta', 'إنشاء حساب');
  String get createExplain => _t(
    "You'll create your account on the secure LaGuardia sign-up page. It verifies your email and sets your password.",
    'Crearás tu cuenta en la página segura de registro de LaGuardia, que verifica tu correo y establece tu contraseña.',
    'ستنشئ حسابك عبر صفحة التسجيل الآمنة في LaGuardia، حيث يتم التحقق من بريدك وتعيين كلمة المرور.',
  );
  String get createButton => _t('Create Account', 'Crear cuenta', 'إنشاء حساب');
  String get alreadyHaveAccount => _t(
    'Already have an account?',
    '¿Ya tienes una cuenta?',
    'لديك حساب بالفعل؟',
  );
  String get signInShort => _t('Sign In', 'Iniciar sesión', 'تسجيل الدخول');
  String get createUnavailableTitle => _t(
    "Account creation isn't available here",
    'La creación de cuentas no está disponible aquí',
    'إنشاء الحساب غير متاح هنا',
  );
  String get createUnavailableBody => _t(
    "The sign-in service doesn't offer sign-up from Red Hawks. If you're a LaGuardia student, your college account already works — sign in with it.",
    'El servicio de inicio de sesión no ofrece el registro desde Red Hawks. Si eres estudiante de LaGuardia, tu cuenta universitaria ya funciona: inicia sesión con ella.',
    'لا تتيح خدمة تسجيل الدخول إنشاء حساب من Red Hawks. إذا كنت طالبًا في LaGuardia، فحساب الكلية يعمل بالفعل — سجّل الدخول به.',
  );
  String get capabilityCheckFailed => _t(
    "We couldn't check whether sign-up is available. Check your connection and try again.",
    'No pudimos comprobar si el registro está disponible. Revisa tu conexión e inténtalo de nuevo.',
    'تعذّر التحقق من توفر إنشاء الحساب. تحقّق من اتصالك وحاول مرة أخرى.',
  );
  String get checkingAvailability => _t(
    'Checking sign-up availability…',
    'Comprobando la disponibilidad del registro…',
    'جارٍ التحقق من توفر إنشاء الحساب…',
  );
  String get createFailed => _t(
    "Account creation couldn't be completed. Your email is still here so you can try again.",
    'No se pudo completar la creación de la cuenta. Tu correo sigue aquí para que lo intentes de nuevo.',
    'تعذّر إكمال إنشاء الحساب. لا يزال بريدك هنا لتتمكن من المحاولة مرة أخرى.',
  );

  String get verifyTitle => _t(
    'Verify Your Email',
    'Verifica tu correo',
    'تحقّق من بريدك الإلكتروني',
  );
  String verifyBody(String? email) {
    if (email == null) {
      return _t(
        'Finish verifying your email on the secure sign-up page. If a code or link was sent, use it there, then continue.',
        'Termina de verificar tu correo en la página segura de registro. Si se envió un código o enlace, úsalo allí y luego continúa.',
        'أكمل التحقق من بريدك الإلكتروني في صفحة التسجيل الآمنة. إذا وصلك رمز أو رابط، فاستخدمه هناك ثم تابع.',
      );
    }
    final e = isolate(email);
    return _t(
      'Finish verifying $e on the secure sign-up page. If a code or link was sent, use it there, then continue.',
      'Termina de verificar $e en la página segura de registro. Si se envió un código o enlace, úsalo allí y luego continúa.',
      'أكمل التحقق من $e في صفحة التسجيل الآمنة. إذا وصلك رمز أو رابط، فاستخدمه هناك ثم تابع.',
    );
  }

  String get continueAfterVerification => _t(
    'Continue after verification',
    'Continuar después de verificar',
    'المتابعة بعد التحقق',
  );
  String get resendEmail =>
      _t('Resend Email', 'Reenviar correo', 'إعادة إرسال البريد');
  String get changeEmailLink =>
      _t('Change Email', 'Cambiar correo', 'تغيير البريد الإلكتروني');
  String get verifyNotYet => _t(
    "Your email isn't verified yet. Finish on the secure page, then continue.",
    'Tu correo aún no está verificado. Termina en la página segura y luego continúa.',
    'لم يتم التحقق من بريدك بعد. أكمل الخطوات في الصفحة الآمنة ثم تابع.',
  );
  String get verifyFailed => _t(
    "We couldn't confirm verification. Try again.",
    'No pudimos confirmar la verificación. Inténtalo de nuevo.',
    'تعذّر تأكيد التحقق. حاول مرة أخرى.',
  );
  String get resendHostedInfo => _t(
    'New codes are requested on the secure sign-up page.',
    'Los códigos nuevos se solicitan en la página segura de registro.',
    'يتم طلب الرموز الجديدة من صفحة التسجيل الآمنة.',
  );
  String get openSecureSignUp => _t(
    'Open secure sign-up',
    'Abrir registro seguro',
    'فتح صفحة التسجيل الآمنة',
  );
  String get resendFailed => _t(
    "A new link couldn't be sent. Try again.",
    'No se pudo enviar un enlace nuevo. Inténtalo de nuevo.',
    'تعذّر إرسال رابط جديد. حاول مرة أخرى.',
  );
  String resendCooldown(int seconds) => switch (languageCode) {
    'es' => Intl.plural(
      seconds,
      one: 'Puedes solicitar otro enlace en $seconds segundo.',
      other: 'Puedes solicitar otro enlace en $seconds segundos.',
      locale: 'es',
    ),
    'ar' => Intl.plural(
      seconds,
      one: 'يمكنك طلب رابط آخر بعد ثانية واحدة.',
      two: 'يمكنك طلب رابط آخر بعد ثانيتين.',
      few: 'يمكنك طلب رابط آخر بعد $seconds ثوانٍ.',
      many: 'يمكنك طلب رابط آخر بعد $seconds ثانية.',
      other: 'يمكنك طلب رابط آخر بعد $seconds ثانية.',
      locale: 'ar',
    ),
    _ => Intl.plural(
      seconds,
      one: 'You can request another link in $seconds second.',
      other: 'You can request another link in $seconds seconds.',
      locale: 'en',
    ),
  };
  String get resendReady => _t(
    'You can request another link now.',
    'Ya puedes solicitar otro enlace.',
    'يمكنك الآن طلب رابط آخر.',
  );

  String get resentTitle => _t(
    'Verification Email Resent',
    'Correo de verificación reenviado',
    'تمت إعادة إرسال بريد التحقق',
  );
  String resentBody(String? email) {
    if (email == null) {
      return _t(
        'We sent a new verification link. Check your inbox or spam folder.',
        'Enviamos un nuevo enlace de verificación. Revisa tu bandeja de entrada o la carpeta de spam.',
        'أرسلنا رابط تحقق جديدًا. تحقّق من صندوق الوارد أو مجلد الرسائل غير المرغوب فيها.',
      );
    }
    final e = isolate(email);
    return _t(
      'We sent a new verification link to $e. Check your inbox or spam folder.',
      'Enviamos un nuevo enlace de verificación a $e. Revisa tu bandeja de entrada o la carpeta de spam.',
      'أرسلنا رابط تحقق جديدًا إلى $e. تحقّق من صندوق الوارد أو مجلد الرسائل غير المرغوب فيها.',
    );
  }

  String get resentNotConfirmed => _t(
    'No new link has been confirmed yet. Go back to request one.',
    'Todavía no se ha confirmado un enlace nuevo. Vuelve para solicitar uno.',
    'لم يتم تأكيد رابط جديد بعد. ارجع لطلب رابط.',
  );
  String get backToVerification => _t(
    'Back to verification',
    'Volver a la verificación',
    'العودة إلى التحقق',
  );

  String get changeTitle =>
      _t('Change Email', 'Cambiar correo', 'تغيير البريد الإلكتروني');
  String get changeSubtitle => _t(
    'Enter your correct college email address.',
    'Introduce tu correo correcto de la universidad.',
    'أدخل عنوان بريدك الجامعي الصحيح.',
  );
  String get newEmailLabel => _t(
    'New college email',
    'Nuevo correo de la universidad',
    'البريد الجامعي الجديد',
  );
  String get sendVerificationLink => _t(
    'Send Verification Link',
    'Enviar enlace de verificación',
    'إرسال رابط التحقق',
  );
  String get continueWithNewEmail => _t(
    'Continue with new email',
    'Continuar con el nuevo correo',
    'المتابعة بالبريد الجديد',
  );
  String get changeHostedNote => _t(
    "You'll finish on the secure sign-up page, which sends a code to the new address.",
    'Terminarás en la página segura de registro, que envía un código a la nueva dirección.',
    'ستكمل الخطوات في صفحة التسجيل الآمنة، التي ترسل رمزًا إلى العنوان الجديد.',
  );
  String get changeSent => _t(
    'Verification link sent to your new address.',
    'Se envió el enlace de verificación a tu nueva dirección.',
    'تم إرسال رابط التحقق إلى عنوانك الجديد.',
  );
  String get changeFailed => _t(
    "We couldn't update your email. Try again.",
    'No pudimos actualizar tu correo. Inténtalo de nuevo.',
    'تعذّر تحديث بريدك الإلكتروني. حاول مرة أخرى.',
  );

  String get prefsTitle =>
      _t('Optional Preferences', 'Preferencias opcionales', 'تفضيلات اختيارية');
  String get prefsSubtitle => _t(
    'Make Red Hawks work for you.',
    'Haz que Red Hawks funcione para ti.',
    'اجعل Red Hawks يعمل بما يناسبك.',
  );
  String get emailVerified => _t(
    'Email verified',
    'Correo verificado',
    'تم التحقق من البريد الإلكتروني',
  );
  String get studyReminders =>
      _t('Study reminders', 'Recordatorios de estudio', 'تذكيرات الدراسة');
  String get savedToAccount =>
      _t('Saved to your account', 'Se guarda en tu cuenta', 'يُحفظ في حسابك');
  String get personalizedTips =>
      _t('Personalized tips', 'Consejos personalizados', 'نصائح مخصّصة');
  String get savedOnDevice => _t(
    'Saved on this device',
    'Se guarda en este dispositivo',
    'يُحفظ على هذا الجهاز',
  );
  String get preferredLanguage =>
      _t('Preferred language', 'Idioma preferido', 'اللغة المفضّلة');
  String get skipForNow => _t('Skip for now', 'Omitir por ahora', 'تخطَّ الآن');
  String get prefsSaving => _t(
    'Saving your preferences…',
    'Guardando tus preferencias…',
    'جارٍ حفظ تفضيلاتك…',
  );
  String get prefsServerFailed => _t(
    "Your device choices were saved, but reminders and language couldn't be saved to your account. Try again or skip for now.",
    'Se guardaron tus opciones en este dispositivo, pero no se pudieron guardar los recordatorios ni el idioma en tu cuenta. Inténtalo de nuevo u omite por ahora.',
    'تم حفظ اختياراتك على هذا الجهاز، لكن تعذّر حفظ التذكيرات واللغة في حسابك. حاول مرة أخرى أو تخطَّ الآن.',
  );
  String get prefsSaved =>
      _t('Preferences saved.', 'Preferencias guardadas.', 'تم حفظ التفضيلات.');

  String get resetTitle =>
      _t('Reset password', 'Restablecer contraseña', 'إعادة تعيين كلمة المرور');
  String get resetSubtitle =>
      _t('Account recovery', 'Recuperación de la cuenta', 'استرداد الحساب');
  String get resetBody => _t(
    "Enter your student email and we'll open the secure account recovery page, where you can set a new password.",
    'Introduce tu correo estudiantil y abriremos la página segura de recuperación, donde podrás establecer una nueva contraseña.',
    'أدخل بريدك الطلابي وسنفتح صفحة استرداد الحساب الآمنة، حيث يمكنك تعيين كلمة مرور جديدة.',
  );
  String get resetButton => _t(
    'Continue to account recovery',
    'Continuar a la recuperación',
    'المتابعة إلى استرداد الحساب',
  );
  String get returnToSignIn => _t(
    'Return to sign in',
    'Volver a iniciar sesión',
    'العودة إلى تسجيل الدخول',
  );
  String get resetGenericFeedback => _t(
    'If an account exists for that email, the secure page will guide you. If a link has expired, start again here.',
    'Si existe una cuenta con ese correo, la página segura te guiará. Si un enlace caducó, vuelve a empezar aquí.',
    'إذا كان هناك حساب مرتبط بهذا البريد، فستُرشدك الصفحة الآمنة. إذا انتهت صلاحية رابط، فابدأ من جديد هنا.',
  );
  String get resetHelpDesk => _t(
    "Don't see a recovery option? Contact the college IT help desk.",
    '¿No ves una opción de recuperación? Comunícate con la mesa de ayuda de TI de la universidad.',
    'لا ترى خيار الاسترداد؟ تواصل مع مكتب دعم تقنية المعلومات في الكلية.',
  );
  String get resetFailed => _t(
    "The recovery page couldn't be opened. Try again.",
    'No se pudo abrir la página de recuperación. Inténtalo de nuevo.',
    'تعذّر فتح صفحة الاسترداد. حاول مرة أخرى.',
  );

  String get languageTitle =>
      _t('Choose language', 'Elegir idioma', 'اختر اللغة');
  String get languageSubtitle =>
      _t('Language preferences', 'Preferencias de idioma', 'تفضيلات اللغة');
  String get selected => _t('Selected', 'Seleccionado', 'محدد');
  String get arabicDescription => _t(
    'Arabic · right to left',
    'Árabe · de derecha a izquierda',
    'من اليمين إلى اليسار',
  );
  String get applyLanguage =>
      _t('Apply language', 'Aplicar idioma', 'تطبيق اللغة');
  String get languageFootnote => _t(
    'Course codes and original syllabus files stay in their original form.',
    'Los códigos de curso y los archivos originales del programa se mantienen en su forma original.',
    'تبقى رموز المقررات وملفات المناهج الأصلية بصيغتها الأصلية.',
  );
  String get languageApplied =>
      _t('Language updated.', 'Idioma actualizado.', 'تم تحديث اللغة.');
}

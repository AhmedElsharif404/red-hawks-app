// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Red Hawks';

  @override
  String get brandCollegeName => 'LaGuardia';

  @override
  String get brandProductName => 'Red Hawks';

  @override
  String get brandSemanticLabel => 'Éxito estudiantil de LaGuardia Red Hawks';

  @override
  String get tabHome => 'Inicio';

  @override
  String get tabCourses => 'Cursos';

  @override
  String get tabCalendar => 'Calendario';

  @override
  String get tabConnect => 'Conectar';

  @override
  String get tabMore => 'Más';

  @override
  String get commonBack => 'Atrás';

  @override
  String get commonCancel => 'Cancelar';

  @override
  String get commonContinue => 'Continuar';

  @override
  String get commonApply => 'Aplicar';

  @override
  String get commonSave => 'Guardar';

  @override
  String get commonRetry => 'Reintentar';

  @override
  String get commonClose => 'Cerrar';

  @override
  String get commonDone => 'Listo';

  @override
  String get commonEdit => 'Editar';

  @override
  String get commonDelete => 'Eliminar';

  @override
  String get commonRemove => 'Quitar';

  @override
  String get commonChange => 'Cambiar';

  @override
  String get commonSkipForNow => 'Omitir por ahora';

  @override
  String get commonAdd => 'Agregar';

  @override
  String get commonConfirm => 'Confirmar';

  @override
  String get commonSubmit => 'Enviar';

  @override
  String get commonSearch => 'Buscar';

  @override
  String get commonOpen => 'Abrir';

  @override
  String get commonLearnMore => 'Más información';

  @override
  String get commonSignIn => 'Iniciar sesión';

  @override
  String get commonSignOut => 'Cerrar sesión';

  @override
  String get commonNext => 'Siguiente';

  @override
  String get commonPrevious => 'Anterior';

  @override
  String get commonRefresh => 'Actualizar';

  @override
  String get commonViewDetails => 'Ver detalles';

  @override
  String get commonSelected => 'Seleccionado';

  @override
  String get commonOptional => 'Opcional';

  @override
  String get commonRequired => 'Obligatorio';

  @override
  String get commonLoading => 'Cargando';

  @override
  String get commonSuccess => 'Correcto';

  @override
  String get commonPending => 'Pendiente';

  @override
  String get commonExpired => 'Vencido';

  @override
  String get commonUnavailable => 'No disponible';

  @override
  String get commonNotAvailable => 'No disponible';

  @override
  String get commonTryAgain => 'Intentar de nuevo';

  @override
  String get commonGenericErrorTitle => 'No pudimos cargar esto ahora';

  @override
  String get commonGenericErrorMessage =>
      'Revisa tu conexión e inténtalo de nuevo. Los datos de tu cuenta están seguros.';

  @override
  String get commonOfflineTitle => 'No tienes conexión';

  @override
  String get commonOfflineMessage =>
      'Vuelve a conectarte para actualizar esta información. No se guardó nada nuevo.';

  @override
  String get commonEmptyTitle => 'Aún no hay nada aquí';

  @override
  String commonPercentComplete(int percent) {
    return '$percent% completado';
  }

  @override
  String commonItemsSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos seleccionados',
      one: '1 elemento seleccionado',
      zero: 'Ningún elemento seleccionado',
    );
    return '$_temp0';
  }

  @override
  String commonPageOf(int current, int total) {
    return 'Página $current de $total';
  }

  @override
  String get stateLoadingAccount => 'Cargando tu cuenta';

  @override
  String get stateLoadingCourses => 'Cargando cursos';

  @override
  String get stateLoadingCalendar => 'Cargando calendario';

  @override
  String get stateLoadingConnect => 'Cargando Conectar';

  @override
  String get stateLoadingProfile => 'Cargando perfil';

  @override
  String get stateLoadingNotifications => 'Cargando notificaciones';

  @override
  String get stateSavingChanges => 'Guardando cambios';

  @override
  String get stateAuthenticating => 'Iniciando sesión de forma segura';

  @override
  String get stateOpeningIdentityProvider =>
      'Abriendo la página segura de inicio de sesión';

  @override
  String get stateImportingSyllabus => 'Importando programa de estudios';

  @override
  String get stateReconnecting => 'Volviendo a conectar';

  @override
  String get stateSaved => 'Guardado';

  @override
  String get stateChangesNotSaved => 'No se guardaron tus cambios';

  @override
  String get stateActionUnavailable => 'Esta acción aún no está disponible';

  @override
  String stateImportProgress(int percent) {
    return 'Importando: $percent%';
  }

  @override
  String get navOpenNotifications => 'Abrir notificaciones';

  @override
  String get languageChooseTitle => 'Elegir idioma';

  @override
  String get languagePreferencesSubtitle => 'Preferencias de idioma';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageSpanish => 'Español';

  @override
  String get languageArabic => 'العربية';

  @override
  String get languageRightToLeft => 'Árabe · de derecha a izquierda';

  @override
  String get languageApply => 'Aplicar idioma';

  @override
  String get languageAppliedAnnouncement => 'Idioma actualizado';

  @override
  String get languageContentPreservedNotice =>
      'Los códigos de curso y los archivos originales del programa se mantienen en su formato original.';

  @override
  String get themeAppearanceTitle => 'Apariencia';

  @override
  String get themeUseDeviceSetting => 'Usar la configuración del dispositivo';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Oscuro';

  @override
  String get themeUpdatedAnnouncement => 'Apariencia actualizada';

  @override
  String get welcomeTitle => 'Te damos la bienvenida a Red Hawks';

  @override
  String get welcomeValueProposition =>
      'Es más que una aplicación de calendario; es tu aliado académico.';

  @override
  String get welcomeGetStarted => 'Comenzar';

  @override
  String get welcomeSignIn => 'Iniciar sesión';

  @override
  String get welcomeChooseLanguage => 'Elegir idioma';

  @override
  String get signInTitle => 'Iniciar sesión';

  @override
  String get signInSubtitle =>
      'Usa tu cuenta de LaGuardia mediante nuestro proveedor de identidad seguro.';

  @override
  String get signInCollegeProvider => 'Continuar con la cuenta universitaria';

  @override
  String get signInGoogleProvider => 'Continuar con Google';

  @override
  String get signInHostedExplanation =>
      'Tu contraseña solo se ingresa en la página segura del proveedor de identidad. Red Hawks nunca la recopila.';

  @override
  String get signInOpeningProvider => 'Abriendo el inicio de sesión seguro…';

  @override
  String get signInCancelled =>
      'Se canceló el inicio de sesión. Puedes volver a intentarlo cuando quieras.';

  @override
  String get signInFailed =>
      'No se pudo completar el inicio de sesión. Inténtalo de nuevo.';

  @override
  String get signInProviderUnavailable =>
      'El inicio de sesión seguro no está disponible temporalmente. Inténtalo más tarde o comunícate con el soporte del campus.';

  @override
  String get createAccountTitle => 'Crear cuenta';

  @override
  String get createAccountBody =>
      'La creación de la cuenta se completa de forma segura mediante el proveedor de identidad de LaGuardia.';

  @override
  String get createAccountAction => 'Continuar para crear la cuenta';

  @override
  String get createAccountUnavailable =>
      'El registro en línea no está habilitado para este proveedor de identidad. Comunícate con soporte de LaGuardia para acceder a la cuenta.';

  @override
  String get verifyEmailTitle => 'Verifica tu correo electrónico';

  @override
  String get verifyEmailBody =>
      'Completa la verificación en la página segura del proveedor de identidad y vuelve aquí.';

  @override
  String get verifyEmailContinue => 'Continuar después de verificar';

  @override
  String get verifyEmailResend => 'Reenviar correo de verificación';

  @override
  String get verifyEmailChange => 'Cambiar correo electrónico';

  @override
  String get verificationResentTitle => 'Correo de verificación reenviado';

  @override
  String get verificationResentBody =>
      'Se solicitó un nuevo mensaje de verificación al proveedor de identidad. Revisa tu bandeja de entrada o correo no deseado.';

  @override
  String get verificationResentCooldown =>
      'Puedes solicitar otro mensaje cuando termine el tiempo de espera del proveedor.';

  @override
  String get verificationBack => 'Volver a la verificación';

  @override
  String get changeEmailTitle => 'Cambiar correo electrónico';

  @override
  String get changeEmailBody =>
      'Los cambios de correo los gestiona el proveedor de identidad seguro. Tu dirección verificada actual seguirá activa hasta que se confirme el cambio.';

  @override
  String get changeEmailAction => 'Continuar para cambiar el correo';

  @override
  String get onboardingPreferencesTitle => 'Preferencias opcionales';

  @override
  String get onboardingPreferencesSubtitle =>
      'Haz que Red Hawks funcione para ti.';

  @override
  String get onboardingEmailVerified => 'Correo verificado';

  @override
  String get onboardingStudyReminders => 'Recordatorios de estudio';

  @override
  String get onboardingPersonalizedTips => 'Consejos personalizados';

  @override
  String get onboardingPreferredLanguage => 'Idioma preferido';

  @override
  String get resetPasswordTitle => 'Restablecer contraseña';

  @override
  String get resetPasswordBody =>
      'La recuperación de la contraseña se realiza en la página segura del proveedor de identidad.';

  @override
  String get resetPasswordAction => 'Continuar a la recuperación de contraseña';

  @override
  String get resetPasswordUnavailable =>
      'La recuperación de contraseña alojada no está habilitada. Comunícate con soporte de LaGuardia para obtener ayuda con la cuenta.';

  @override
  String get identityProviderUnavailableTitle =>
      'Acción de identidad no disponible';

  @override
  String get identityProviderUnavailableBody =>
      'Este proveedor de identidad no admite actualmente esa acción desde Red Hawks.';

  @override
  String get identityProviderReturnToSignIn => 'Volver a iniciar sesión';

  @override
  String get screenHomeTitle => 'Inicio';

  @override
  String get homeComingUp => 'Próximamente';

  @override
  String get homePlanYourWeek => 'Planifica tu semana';

  @override
  String get homeMyWeek => 'Mi semana';

  @override
  String get homeStudyPlan => 'Plan de estudio';

  @override
  String get homeAddSyllabus => 'Agregar un programa de estudios';

  @override
  String get homeViewCalendar => 'Ver calendario';

  @override
  String get screenMyWeekTitle => 'Mi semana';

  @override
  String get myWeekThisWeek => 'Esta semana';

  @override
  String get myWeekCompleted => 'Completado';

  @override
  String get myWeekNextWeek => 'Próxima semana';

  @override
  String get myWeekAll => 'Todo';

  @override
  String get myWeekMarkComplete => 'Marcar como completado';

  @override
  String get myWeekUndo => 'Deshacer';

  @override
  String get screenWeeklyStudyPlanTitle => 'Tu plan de estudio semanal';

  @override
  String get studyPlanReviewTimes => 'Revisar horarios y agregar';

  @override
  String get studyPlanAddCustomBlock =>
      'Agregar un bloque de estudio personalizado';

  @override
  String get screenAddStudyBlockTitle => 'Agregar bloque de estudio';

  @override
  String get studyBlockSave => 'Guardar bloque de estudio';

  @override
  String get studyBlockOverlapWarning =>
      'Este horario coincide con otro elemento del calendario. Revísalo antes de guardar.';

  @override
  String get screenStudySessionTitle => 'Sesión de estudio';

  @override
  String get studySessionMarkComplete => 'Marcar como completada';

  @override
  String get studySessionReschedule => 'Reprogramar';

  @override
  String get screenAskForHelpTitle => 'Pedir ayuda';

  @override
  String get askForHelpQuestion => '¿Cómo te gustaría recibir ayuda?';

  @override
  String get screenLessonDetailTitle => 'Detalle de la lección';

  @override
  String get lessonOpenMaterials => 'Abrir materiales del curso';

  @override
  String get screenNotificationsTitle => 'Notificaciones';

  @override
  String get notificationsMarkAllRead => 'Marcar todo como leído';

  @override
  String get screenCoursesTitle => 'Mis cursos';

  @override
  String get coursesCurrent => 'Actuales';

  @override
  String get coursesPast => 'Anteriores';

  @override
  String get coursesTerm => 'Período';

  @override
  String get coursesReadOnlyNotice =>
      'Los cursos anteriores son de solo lectura.';

  @override
  String get screenAddSyllabusTitle => 'Agregar un programa de estudios';

  @override
  String get syllabusChooseFile => 'Elegir archivo del programa';

  @override
  String get syllabusExtractDetails => 'Extraer detalles';

  @override
  String get screenImportStatusTitle => 'Estado de importación';

  @override
  String get importCancel => 'Cancelar importación';

  @override
  String get importReviewDetails => 'Revisar detalles extraídos';

  @override
  String get screenReviewSyllabusImportTitle =>
      'Revisar importación del programa';

  @override
  String get importAddDatesToCalendar =>
      'Agregar fechas confirmadas al calendario';

  @override
  String get importConfirm => 'Confirmar importación';

  @override
  String get screenEditExtractedFieldTitle => 'Editar campo extraído';

  @override
  String get screenCourseOverviewTitle => 'Resumen del curso';

  @override
  String get courseOverview => 'Resumen';

  @override
  String get courseTasks => 'Tareas';

  @override
  String get courseGrades => 'Calificaciones';

  @override
  String get courseSchedule => 'Horario';

  @override
  String get courseMaterials => 'Materiales';

  @override
  String get courseAskSyllabus => 'Preguntar a mi programa';

  @override
  String get screenCourseTasksTitle => 'Tareas del curso';

  @override
  String get tasksSortByDueDate => 'Ordenar por fecha de entrega';

  @override
  String get tasksAdd => 'Agregar tarea';

  @override
  String get screenProfessorOfficeHoursTitle => 'Profesor y horario de oficina';

  @override
  String get officeHoursViewSource => 'Ver fuente del programa';

  @override
  String get officeHoursEmailProfessor => 'Enviar correo al profesor';

  @override
  String get officeHoursAddAppointment => 'Agregar cita al calendario';

  @override
  String get screenAddEditTaskTitle => 'Agregar o editar tarea';

  @override
  String get taskSave => 'Guardar tarea';

  @override
  String get screenExamDetailTitle => 'Detalle del examen';

  @override
  String get examPlanStudyTime => 'Planificar tiempo de estudio';

  @override
  String get screenAssignmentDetailTitle => 'Detalle de la asignación';

  @override
  String get assignmentAddStudyTime => 'Agregar tiempo de estudio';

  @override
  String get assignmentMarkDone => 'Marcar como hecha';

  @override
  String get screenCourseScheduleTitle => 'Horario del curso';

  @override
  String get scheduleReviewDates => 'Revisar fechas para agregar';

  @override
  String get screenGradesTitle => 'Calificaciones';

  @override
  String get gradesEstimated => 'Calificación estimada';

  @override
  String get gradesSave => 'Guardar calificaciones';

  @override
  String get screenGradingBreakdownTitle => 'Desglose de calificaciones';

  @override
  String get screenCourseMaterialsTitle => 'Materiales del curso';

  @override
  String get materialsViewSyllabus => 'Ver programa de estudios';

  @override
  String get materialsStudyResources => 'Recursos de estudio';

  @override
  String get screenSyllabusViewerTitle => 'Visor del programa';

  @override
  String get syllabusOpenOriginal => 'Abrir archivo original';

  @override
  String get screenStudyResourcesTitle => 'Recursos de estudio';

  @override
  String get screenAskYourSyllabusTitle => 'Pregunta a tu programa';

  @override
  String get askSyllabusInputHint => 'Haz otra pregunta…';

  @override
  String get askSyllabusSend => 'Enviar pregunta';

  @override
  String get askSyllabusEvidenceNotice =>
      'Verifica siempre las fechas importantes en la página citada.';

  @override
  String get screenCalendarTitle => 'Calendario';

  @override
  String get calendarAgenda => 'Agenda';

  @override
  String get calendarWeekGrid => 'Vista semanal';

  @override
  String get calendarAddEvent => 'Agregar evento';

  @override
  String get calendarAddProfessorAppointment => 'Agregar cita con el profesor';

  @override
  String get screenAddEditEventTitle => 'Agregar o editar evento';

  @override
  String get eventSave => 'Guardar evento';

  @override
  String get screenCalendarEventDetailTitle => 'Detalles del evento';

  @override
  String get eventBackToCalendar => 'Volver al calendario';

  @override
  String get screenReviewCalendarAdditionsTitle =>
      'Revisar elementos para el calendario';

  @override
  String get calendarAddSelected => 'Agregar lo seleccionado al calendario';

  @override
  String get screenProfessorAppointmentTitle => 'Cita con el profesor';

  @override
  String get appointmentSave => 'Guardar cita en el calendario';

  @override
  String get screenChangeTestDateTitle => 'Cambiar fecha del examen';

  @override
  String get testDateSavePersonalChange => 'Guardar cambio personal';

  @override
  String get screenStudyBuddyTitle => 'Compañero de estudio';

  @override
  String get studyBuddyHawksView => 'Halcones';

  @override
  String get studyBuddyListView => 'Lista';

  @override
  String get studyBuddyViewInvitations => 'Ver invitaciones';

  @override
  String get studyBuddyPrivacyNotice =>
      'Solo se comparte la información que apruebas después de aceptar una conexión.';

  @override
  String get screenStudyBuddyMatchTitle =>
      'Coincidencia de compañero de estudio';

  @override
  String get studyBuddySendInvitation => 'Enviar invitación';

  @override
  String get studyBuddyHideMatch => 'Ocultar esta coincidencia';

  @override
  String get screenStudyBuddyInvitationsTitle => 'Invitaciones';

  @override
  String get studyBuddyReceived => 'Recibidas';

  @override
  String get studyBuddySent => 'Enviadas';

  @override
  String get studyBuddyAcceptInvitation => 'Aceptar invitación';

  @override
  String get studyBuddyDecline => 'Rechazar';

  @override
  String get screenConnectedClassmateTitle => 'Compañero conectado';

  @override
  String get studyBuddyViewSharedProfile => 'Ver perfil compartido';

  @override
  String get studyBuddyRemoveConnection => 'Eliminar conexión';

  @override
  String get connectUnavailableTitle => 'Conectar aún no está disponible';

  @override
  String get connectUnavailableMessage =>
      'Compañero de estudio necesita un servicio del campus aprobado y un contrato de consentimiento antes de habilitar conexiones reales entre estudiantes.';

  @override
  String get connectUnavailableAction => 'Explorar apoyo del campus';

  @override
  String get connectNoMatchesTitle => 'No hay coincidencias';

  @override
  String get connectNoMatchesMessage =>
      'Prueba con otro curso más tarde. Red Hawks nunca mostrará a un estudiante que no haya aceptado participar.';

  @override
  String get screenTutoringTitle => 'Tutoría';

  @override
  String get tutoringAll => 'Todo';

  @override
  String get tutoringOnline => 'En línea';

  @override
  String get tutoringCampus => 'Campus';

  @override
  String get tutoringUnavailableMessage =>
      'Las listas de tutoría en vivo no están disponibles hasta que se conecte el directorio del campus.';

  @override
  String get screenTutoringDetailsTitle => 'Detalles de tutoría';

  @override
  String get tutoringOpenBooking => 'Abrir reserva o contacto';

  @override
  String get screenCampusResourcesTitle => 'Recursos del campus';

  @override
  String get campusResourcesSearchHint => 'Buscar por servicio';

  @override
  String get campusResourcesUnavailableMessage =>
      'Los servicios del campus en vivo no están disponibles hasta que se conecte un directorio aprobado.';

  @override
  String get screenCampusResourceDetailTitle =>
      'Detalle del recurso del campus';

  @override
  String get campusResourceOpenOfficialPage =>
      'Abrir página oficial del servicio';

  @override
  String get screenMoreTitle => 'Más';

  @override
  String get screenProfileLanguageTitle => 'Perfil e idioma';

  @override
  String get profilePreferredLanguage => 'Idioma preferido';

  @override
  String get profileSave => 'Guardar perfil';

  @override
  String get profileEmailManagedByProvider =>
      'Los cambios de correo los gestiona el proveedor de identidad seguro.';

  @override
  String get screenChangePasswordTitle => 'Cambiar contraseña';

  @override
  String get changePasswordHostedBody =>
      'Los cambios de contraseña se completan en la página segura del proveedor de identidad.';

  @override
  String get changePasswordAction => 'Continuar para cambiar la contraseña';

  @override
  String get screenProfilePhotoTitle => 'Foto de perfil';

  @override
  String get profilePhotoChoose => 'Elegir una foto';

  @override
  String get profilePhotoUseDefault => 'Usar avatar predeterminado';

  @override
  String get profilePhotoRemove => 'Quitar foto';

  @override
  String get screenProgressTitle => 'Progreso';

  @override
  String get progressCourseProgress => 'Progreso del curso';

  @override
  String get progressDegreeMap => 'Mapa de la carrera';

  @override
  String get progressTermGoals => 'Metas del período';

  @override
  String get progressUnavailableMessage =>
      'Las métricas de progreso no están disponibles hasta que se conecte el servicio de progreso del campus.';

  @override
  String get screenDegreeMapTitle => 'Mapa de la carrera';

  @override
  String get degreeMapUploadReplace => 'Cargar o reemplazar mapa de la carrera';

  @override
  String get screenReviewDegreeMapTitle => 'Revisar mapa de la carrera';

  @override
  String get degreeMapConfirm => 'Confirmar mapa de la carrera';

  @override
  String get screenTermGoalsTitle => 'Metas del período';

  @override
  String get screenAccessibilityTitle => 'Accesibilidad';

  @override
  String get accessibilityTextSize => 'Tamaño del texto';

  @override
  String get accessibilityDarkMode => 'Modo oscuro';

  @override
  String get accessibilitySmallest => 'Más pequeño';

  @override
  String get accessibilityLargest => 'Más grande';

  @override
  String get screenNotificationSettingsTitle =>
      'Configuración de notificaciones';

  @override
  String get notificationsMobilePush => 'Notificaciones móviles';

  @override
  String get notificationsEmail => 'Notificaciones por correo';

  @override
  String get notificationsStudyReminders => 'Recordatorios de estudio';

  @override
  String get notificationsMicrosoftTeams => 'Notificaciones de Microsoft Teams';

  @override
  String get notificationsOpenInbox => 'Abrir bandeja de notificaciones';

  @override
  String get screenLinkMicrosoftTeamsTitle => 'Vincular Microsoft Teams';

  @override
  String get teamsUnavailableMessage =>
      'La vinculación con Microsoft Teams no está habilitada para esta cuenta.';

  @override
  String get teamsContinue => 'Continuar a Microsoft';

  @override
  String get screenPrivacyDataTitle => 'Privacidad y datos';

  @override
  String get privacyAnalytics => 'Análisis opcional del producto';

  @override
  String get privacyDiscoverability => 'Visibilidad en Compañero de estudio';

  @override
  String get privacyPublicProfile => 'Perfil público';

  @override
  String get privacyDeleteSchedule => 'Eliminar horario';

  @override
  String get privacyDeleteAccount => 'Eliminar cuenta';

  @override
  String get screenDeleteScheduleTitle => '¿Eliminar horario?';

  @override
  String get deleteScheduleBody =>
      'Esto elimina tus entradas guardadas del horario. Tus cursos y tu cuenta seguirán disponibles.';

  @override
  String get screenDeleteAccountTitle => '¿Eliminar cuenta?';

  @override
  String get deleteAccountBody =>
      'Esto inicia el proceso verificado de eliminación de la cuenta. No se puede deshacer después de completarse.';

  @override
  String get deleteAccountReauthenticate =>
      'Continuar a la reautenticación segura';

  @override
  String get screenHelpSupportTitle => 'Ayuda y soporte';

  @override
  String get helpSearchHint => 'Buscar ayuda';

  @override
  String get helpAppHelp => 'Ayuda de la aplicación';

  @override
  String get helpReportProblem => 'Informar un problema';

  @override
  String get screenReportProblemTitle => 'Informar un problema';

  @override
  String get reportProblemTopic => 'Tema';

  @override
  String get reportProblemMessage => 'Mensaje';

  @override
  String get reportProblemReplyEmail => 'Correo de respuesta (opcional)';

  @override
  String get reportProblemSubmit => 'Enviar informe';

  @override
  String get reportProblemUnavailableMessage =>
      'Los informes de problemas no están disponibles hasta que se conecte el servicio de soporte.';

  @override
  String get screenHelpArticleTitle => 'Artículo de ayuda';

  @override
  String get screenSignOutConfirmationTitle => '¿Cerrar sesión?';

  @override
  String get signOutConfirmationBody =>
      'Puedes volver a iniciar sesión en cualquier momento.';

  @override
  String get signOutConfirmAction => 'Cerrar sesión';
}

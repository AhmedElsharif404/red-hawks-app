import 'package:material_ui/material_ui.dart';

/// More-hub labels missing from the shared ARB catalogs; migrate them there.
class ShellStrings {
  const ShellStrings(this.languageCode);

  factory ShellStrings.of(BuildContext context) =>
      ShellStrings(Localizations.localeOf(context).languageCode);

  final String languageCode;

  String _t(String en, String es, String ar) => switch (languageCode) {
    'es' => es,
    'ar' => ar,
    _ => en,
  };

  String get settingsSection => _t('Settings', 'Configuración', 'الإعدادات');
  String get campusSupport =>
      _t('Campus support', 'Apoyo en el campus', 'دعم الحرم الجامعي');
  String get profileSubtitle => _t(
    'View profile and language',
    'Ver perfil e idioma',
    'عرض الملف الشخصي واللغة',
  );
  String get progressSubtitle => _t(
    'Courses, degree map and goals',
    'Cursos, mapa de carrera y metas',
    'المقررات وخريطة الدرجة والأهداف',
  );
  String get tutoringSubtitle => _t(
    'Get help with your classes',
    'Recibe ayuda con tus clases',
    'احصل على مساعدة في مقرراتك',
  );
  String get campusSupportSubtitle => _t(
    'Advising and student services',
    'Asesoría y servicios estudiantiles',
    'الإرشاد وخدمات الطلاب',
  );
  String get helpUnavailableMessage => _t(
    'Help articles are unavailable until the support service is connected.',
    'Los artículos de ayuda no están disponibles hasta que se conecte el '
        'servicio de soporte.',
    'مقالات المساعدة غير متاحة حتى يتم توصيل خدمة الدعم.',
  );
  String get opensCombinedSettings => _t(
    'Opens the current settings screen',
    'Abre la pantalla de configuración actual',
    'يفتح شاشة الإعدادات الحالية',
  );
}

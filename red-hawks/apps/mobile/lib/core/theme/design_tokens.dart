import 'package:material_ui/material_ui.dart';

abstract final class RedHawksColors {
  // Sampled from the vector fills in the approved reference PDF.
  static const crimson = Color(0xFFB80025);
  static const crimsonDark = Color(0xFF9E0020);
  static const crimsonPressed = Color(0xFF800019);
  static const crimsonForDark = Color(0xFFD51B45);
  static const rose = Color(0xFFFCEAF0);
  static const roseStrong = Color(0xFFFBE1E7);
  static const success = Color(0xFF227C3A);
  static const successSurface = Color(0xFFDDF4E4);
  static const warning = Color(0xFF8A5A00);
  static const warningSurface = Color(0xFFFFF0D0);
  static const ink = Color(0xFF17151A);
  static const mutedInk = Color(0xFF5E5A63);
  static const paper = Color(0xFFFFFFFF);
  static const canvas = Color(0xFFFBF9FB);
  static const neutralSurface = Color(0xFFF2EFF2);
  static const neutralSurfaceHigh = Color(0xFFECE8ED);
  static const outline = Color(0xFF7C777F);
  static const outlineVariant = Color(0xFFD8D3DA);

  static const darkCanvas = Color(0xFF121013);
  static const darkSurface = Color(0xFF1B181C);
  static const darkSurfaceHigh = Color(0xFF29252A);
  static const darkOutline = Color(0xFF5F5861);
}

abstract final class RedHawksSpacing {
  static const xxs = 4.0;
  static const xs = 8.0;
  static const sm = 12.0;
  static const md = 16.0;
  static const lg = 20.0;
  static const xl = 24.0;
  static const xxl = 32.0;

  static const page = EdgeInsets.fromLTRB(md, xs, md, xxl);
}

abstract final class RedHawksRadii {
  static const small = 8.0;
  static const medium = 12.0;
  static const large = 16.0;
  static const sheet = 20.0;
  static const pill = 999.0;
}

abstract final class RedHawksSizes {
  static const minimumTouchTarget = 48.0;
  static const buttonHeight = 48.0;
  static const iconButton = 48.0;
  static const contentMaxWidth = 720.0;
}

abstract final class RedHawksTypography {
  static const family = 'Inter';
  static const fallback = <String>[
    'Noto Sans Arabic',
    'Noto Sans',
    'Segoe UI',
    'Arial',
  ];
}

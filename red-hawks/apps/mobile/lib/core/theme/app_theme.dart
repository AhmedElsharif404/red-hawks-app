import 'package:material_ui/material_ui.dart';

import 'design_tokens.dart';

export 'design_tokens.dart';

abstract final class RedHawksTheme {
  static ThemeData light() => _build(Brightness.light);
  static ThemeData dark() => _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final isLight = brightness == Brightness.light;
    final colorScheme = isLight ? _lightScheme : _darkScheme;
    final base = ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      fontFamily: RedHawksTypography.family,
      visualDensity: VisualDensity.standard,
      materialTapTargetSize: MaterialTapTargetSize.padded,
    );
    final textTheme = _textTheme(base.textTheme, colorScheme);
    final fieldBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(RedHawksRadii.medium),
      borderSide: BorderSide(color: colorScheme.outlineVariant),
    );

    return base.copyWith(
      scaffoldBackgroundColor: isLight
          ? RedHawksColors.paper
          : RedHawksColors.darkCanvas,
      textTheme: textTheme,
      primaryTextTheme: textTheme,
      appBarTheme: AppBarTheme(
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        backgroundColor: isLight
            ? RedHawksColors.paper
            : RedHawksColors.darkCanvas,
        foregroundColor: colorScheme.onSurface,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: textTheme.headlineSmall,
        iconTheme: IconThemeData(color: colorScheme.onSurface, size: 24),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        margin: EdgeInsets.zero,
        color: colorScheme.surfaceContainerLow,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          side: BorderSide(color: colorScheme.outlineVariant),
          borderRadius: BorderRadius.circular(RedHawksRadii.medium),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: ButtonStyle(
          minimumSize: const WidgetStatePropertyAll(
            Size.fromHeight(RedHawksSizes.buttonHeight),
          ),
          padding: const WidgetStatePropertyAll(
            EdgeInsets.symmetric(
              horizontal: RedHawksSpacing.lg,
              vertical: RedHawksSpacing.sm,
            ),
          ),
          backgroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled)) {
              return colorScheme.onSurface.withValues(alpha: 0.12);
            }
            if (states.contains(WidgetState.pressed)) {
              return RedHawksColors.crimsonPressed;
            }
            return isLight
                ? RedHawksColors.crimson
                : RedHawksColors.crimsonForDark;
          }),
          foregroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled)) {
              return colorScheme.onSurface.withValues(alpha: 0.38);
            }
            return Colors.white;
          }),
          overlayColor: WidgetStatePropertyAll(
            Colors.white.withValues(alpha: 0.12),
          ),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(RedHawksRadii.medium),
            ),
          ),
          textStyle: WidgetStatePropertyAll(textTheme.labelLarge),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: ButtonStyle(
          minimumSize: const WidgetStatePropertyAll(
            Size.fromHeight(RedHawksSizes.buttonHeight),
          ),
          padding: const WidgetStatePropertyAll(
            EdgeInsets.symmetric(
              horizontal: RedHawksSpacing.lg,
              vertical: RedHawksSpacing.sm,
            ),
          ),
          foregroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled)) {
              return colorScheme.onSurface.withValues(alpha: 0.38);
            }
            return colorScheme.primary;
          }),
          side: WidgetStateProperty.resolveWith((states) {
            final color = states.contains(WidgetState.disabled)
                ? colorScheme.onSurface.withValues(alpha: 0.12)
                : colorScheme.primary;
            return BorderSide(color: color, width: 1.5);
          }),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(RedHawksRadii.medium),
            ),
          ),
          textStyle: WidgetStatePropertyAll(textTheme.labelLarge),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          minimumSize: const Size(
            RedHawksSizes.minimumTouchTarget,
            RedHawksSizes.minimumTouchTarget,
          ),
          foregroundColor: colorScheme.primary,
          textStyle: textTheme.labelLarge,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(RedHawksRadii.medium),
          ),
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          minimumSize: const Size.square(RedHawksSizes.iconButton),
          foregroundColor: colorScheme.onSurface,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: isLight
            ? RedHawksColors.paper
            : RedHawksColors.darkSurfaceHigh,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: RedHawksSpacing.md,
          vertical: 14,
        ),
        border: fieldBorder,
        enabledBorder: fieldBorder,
        focusedBorder: fieldBorder.copyWith(
          borderSide: BorderSide(color: colorScheme.primary, width: 2),
        ),
        errorBorder: fieldBorder.copyWith(
          borderSide: BorderSide(color: colorScheme.error),
        ),
        focusedErrorBorder: fieldBorder.copyWith(
          borderSide: BorderSide(color: colorScheme.error, width: 2),
        ),
        labelStyle: textTheme.bodyMedium,
        hintStyle: textTheme.bodyMedium?.copyWith(
          color: colorScheme.onSurfaceVariant,
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        height: 72,
        elevation: 0,
        backgroundColor: isLight
            ? RedHawksColors.paper
            : RedHawksColors.darkSurface,
        surfaceTintColor: Colors.transparent,
        indicatorColor: Colors.transparent,
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: selected ? colorScheme.primary : colorScheme.onSurface,
            size: 24,
          );
        }),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return textTheme.labelSmall?.copyWith(
            color: selected ? colorScheme.primary : colorScheme.onSurface,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
          );
        }),
      ),
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: isLight
            ? RedHawksColors.paper
            : RedHawksColors.darkSurface,
        indicatorColor: colorScheme.primaryContainer,
        selectedIconTheme: IconThemeData(color: colorScheme.primary),
        selectedLabelTextStyle: textTheme.labelMedium?.copyWith(
          color: colorScheme.primary,
        ),
        unselectedIconTheme: IconThemeData(color: colorScheme.onSurfaceVariant),
        unselectedLabelTextStyle: textTheme.labelMedium,
      ),
      listTileTheme: ListTileThemeData(
        minVerticalPadding: RedHawksSpacing.xs,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: RedHawksSpacing.md,
          vertical: RedHawksSpacing.xxs,
        ),
        iconColor: colorScheme.primary,
        textColor: colorScheme.onSurface,
        titleTextStyle: textTheme.titleSmall,
        subtitleTextStyle: textTheme.bodySmall,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(RedHawksRadii.medium),
        ),
      ),
      dividerTheme: DividerThemeData(
        color: colorScheme.outlineVariant,
        thickness: 1,
        space: 1,
      ),
      dialogTheme: DialogThemeData(
        elevation: 12,
        backgroundColor: colorScheme.surface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(RedHawksRadii.large),
        ),
        titleTextStyle: textTheme.headlineSmall,
        contentTextStyle: textTheme.bodyMedium,
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: colorScheme.surface,
        surfaceTintColor: Colors.transparent,
        modalBackgroundColor: colorScheme.surface,
        modalBarrierColor: Colors.black.withValues(alpha: 0.48),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(RedHawksRadii.sheet),
          ),
        ),
        showDragHandle: true,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: isLight
            ? RedHawksColors.ink
            : RedHawksColors.neutralSurface,
        contentTextStyle: textTheme.bodyMedium?.copyWith(
          color: isLight ? Colors.white : RedHawksColors.ink,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(RedHawksRadii.medium),
        ),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: colorScheme.primary,
        linearTrackColor: colorScheme.surfaceContainerHighest,
        circularTrackColor: colorScheme.surfaceContainerHighest,
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          return states.contains(WidgetState.selected)
              ? Colors.white
              : colorScheme.outline;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          return states.contains(WidgetState.selected)
              ? (isLight
                    ? RedHawksColors.crimson
                    : RedHawksColors.crimsonForDark)
              : colorScheme.surfaceContainerHighest;
        }),
      ),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: colorScheme.primary,
        selectionColor: colorScheme.primary.withValues(alpha: 0.24),
        selectionHandleColor: colorScheme.primary,
      ),
    );
  }

  static TextTheme _textTheme(TextTheme base, ColorScheme scheme) {
    final themed = base.apply(
      fontFamily: RedHawksTypography.family,
      bodyColor: scheme.onSurface,
      displayColor: scheme.onSurface,
    );
    return themed.copyWith(
      displayLarge: themed.displayLarge?.copyWith(
        fontSize: 44,
        height: 1.08,
        fontWeight: FontWeight.w900,
        letterSpacing: -1.2,
      ),
      displayMedium: themed.displayMedium?.copyWith(
        fontSize: 36,
        height: 1.1,
        fontWeight: FontWeight.w800,
        letterSpacing: -0.8,
      ),
      headlineLarge: themed.headlineLarge?.copyWith(
        fontSize: 30,
        height: 1.13,
        fontWeight: FontWeight.w800,
        letterSpacing: -0.6,
      ),
      headlineMedium: themed.headlineMedium?.copyWith(
        fontSize: 26,
        height: 1.15,
        fontWeight: FontWeight.w800,
        letterSpacing: -0.4,
      ),
      headlineSmall: themed.headlineSmall?.copyWith(
        fontSize: 22,
        height: 1.18,
        fontWeight: FontWeight.w800,
        letterSpacing: -0.25,
      ),
      titleLarge: themed.titleLarge?.copyWith(
        fontSize: 20,
        height: 1.2,
        fontWeight: FontWeight.w800,
        letterSpacing: -0.2,
      ),
      titleMedium: themed.titleMedium?.copyWith(
        fontSize: 16,
        height: 1.3,
        fontWeight: FontWeight.w700,
      ),
      titleSmall: themed.titleSmall?.copyWith(
        fontSize: 14,
        height: 1.3,
        fontWeight: FontWeight.w700,
      ),
      bodyLarge: themed.bodyLarge?.copyWith(fontSize: 16, height: 1.5),
      bodyMedium: themed.bodyMedium?.copyWith(fontSize: 14, height: 1.45),
      bodySmall: themed.bodySmall?.copyWith(
        fontSize: 12,
        height: 1.4,
        color: scheme.onSurfaceVariant,
      ),
      labelLarge: themed.labelLarge?.copyWith(
        fontSize: 14,
        height: 1.2,
        fontWeight: FontWeight.w700,
      ),
      labelMedium: themed.labelMedium?.copyWith(
        fontSize: 12,
        height: 1.2,
        fontWeight: FontWeight.w700,
      ),
      labelSmall: themed.labelSmall?.copyWith(
        fontSize: 11,
        height: 1.2,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  static const _lightScheme = ColorScheme(
    brightness: Brightness.light,
    primary: RedHawksColors.crimson,
    onPrimary: Colors.white,
    primaryContainer: RedHawksColors.rose,
    onPrimaryContainer: Color(0xFF5E0012),
    secondary: RedHawksColors.mutedInk,
    onSecondary: Colors.white,
    secondaryContainer: RedHawksColors.neutralSurface,
    onSecondaryContainer: RedHawksColors.ink,
    tertiary: RedHawksColors.success,
    onTertiary: Colors.white,
    tertiaryContainer: RedHawksColors.successSurface,
    onTertiaryContainer: Color(0xFF082B16),
    error: Color(0xFFBA1A1A),
    onError: Colors.white,
    errorContainer: Color(0xFFFFDAD6),
    onErrorContainer: Color(0xFF410002),
    surface: RedHawksColors.paper,
    onSurface: RedHawksColors.ink,
    surfaceContainerLowest: RedHawksColors.paper,
    surfaceContainerLow: RedHawksColors.canvas,
    surfaceContainer: RedHawksColors.neutralSurface,
    surfaceContainerHigh: RedHawksColors.neutralSurfaceHigh,
    surfaceContainerHighest: Color(0xFFE5E1E6),
    onSurfaceVariant: RedHawksColors.mutedInk,
    outline: RedHawksColors.outline,
    outlineVariant: RedHawksColors.outlineVariant,
    shadow: Colors.black,
    scrim: Colors.black,
    inverseSurface: Color(0xFF302D31),
    onInverseSurface: Color(0xFFF8F0F4),
    inversePrimary: Color(0xFFFFB1C1),
    surfaceTint: RedHawksColors.crimson,
  );

  static const _darkScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: Color(0xFFFFAFC0),
    onPrimary: Color(0xFF680013),
    primaryContainer: Color(0xFF91001D),
    onPrimaryContainer: Color(0xFFFFD9E1),
    secondary: Color(0xFFD0C4CA),
    onSecondary: Color(0xFF362F33),
    secondaryContainer: Color(0xFF4D454A),
    onSecondaryContainer: Color(0xFFF0DDE5),
    tertiary: Color(0xFF8ED69C),
    onTertiary: Color(0xFF003918),
    tertiaryContainer: Color(0xFF145229),
    onTertiaryContainer: Color(0xFFAAF2B6),
    error: Color(0xFFFFB4AB),
    onError: Color(0xFF690005),
    errorContainer: Color(0xFF93000A),
    onErrorContainer: Color(0xFFFFDAD6),
    surface: RedHawksColors.darkSurface,
    onSurface: Color(0xFFF0E9ED),
    surfaceContainerLowest: Color(0xFF0D0B0E),
    surfaceContainerLow: RedHawksColors.darkSurface,
    surfaceContainer: Color(0xFF201D21),
    surfaceContainerHigh: RedHawksColors.darkSurfaceHigh,
    surfaceContainerHighest: Color(0xFF342F35),
    onSurfaceVariant: Color(0xFFD0C4CA),
    outline: Color(0xFF9A8E95),
    outlineVariant: RedHawksColors.darkOutline,
    shadow: Colors.black,
    scrim: Colors.black,
    inverseSurface: Color(0xFFF0E9ED),
    onInverseSurface: Color(0xFF302D31),
    inversePrimary: RedHawksColors.crimson,
    surfaceTint: Color(0xFFFFAFC0),
  );
}

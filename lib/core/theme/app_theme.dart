import 'package:flutter/material.dart';
import 'package:rumour/core/theme/colors.dart';
import 'package:rumour/core/theme/text_styles.dart';

class AppTheme {
  static final light = ThemeData(
    brightness: Brightness.light,
    useMaterial3: true,
    colorScheme: _lightColorScheme,

    scaffoldBackgroundColor: CustomColors.lightSurface,

    appBarTheme: AppBarTheme(
      elevation: 0,
      backgroundColor: CustomColors.lightSurface,
      foregroundColor: CustomColors.lightOnSurface,
      centerTitle: false,
      titleTextStyle: CustomTextStyles.m3TitleLarge.copyWith(
        color: CustomColors.lightOnSurface,
      ),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: CustomColors.lightPrimary,
        foregroundColor: CustomColors.lightOnPrimary,
        surfaceTintColor: Colors.transparent,
        elevation: 8,
        shadowColor: CustomColors.lightPrimary,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        textStyle: CustomTextStyles.m3LabelLarge.copyWith(
          fontWeight: FontWeight.w700,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    ),

    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: CustomColors.lightPrimary,
        textStyle: CustomTextStyles.m3LabelLarge,
        side: BorderSide(color: CustomColors.lightOutline),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    ),

    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: CustomColors.lightPrimary,
        textStyle: CustomTextStyles.m3LabelLarge,
      ),
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: CustomColors.lightSurfaceBright,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),

      hintStyle: CustomTextStyles.m3BodyMedium.copyWith(
        color: CustomColors.lightOnSurfaceVariant,
      ),
      labelStyle: CustomTextStyles.m3BodyMedium.copyWith(
        color: CustomColors.lightOnSurfaceVariant,
      ),

      border: _lightInputBorder,
      enabledBorder: _lightInputBorder,
      focusedBorder: _lightFocusedBorder,
    ),

    cardTheme: CardThemeData(
      elevation: 0,
      color: CustomColors.lightSurfaceBright,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),

    iconTheme: IconThemeData(color: CustomColors.lightOnSurface, size: 24),

    textTheme: TextTheme(
      displayLarge: CustomTextStyles.m3DisplayLarge.copyWith(
        color: CustomColors.lightOnSurface,
      ),
      displayMedium: CustomTextStyles.m3DisplayMedium.copyWith(
        color: CustomColors.lightOnSurface,
      ),
      displaySmall: CustomTextStyles.m3DisplaySmall.copyWith(
        color: CustomColors.lightOnSurface,
      ),

      headlineLarge: CustomTextStyles.m3HeadlineMedium.copyWith(
        color: CustomColors.lightOnSurface,
      ),
      headlineMedium: CustomTextStyles.m3HeadlineMedium.copyWith(
        color: CustomColors.lightOnSurface,
      ),
      headlineSmall: CustomTextStyles.m3HeadlineSmall.copyWith(
        color: CustomColors.lightOnSurface,
      ),

      titleLarge: CustomTextStyles.m3TitleLarge.copyWith(
        color: CustomColors.lightOnSurface,
      ),
      titleMedium: CustomTextStyles.m3TitleMedium.copyWith(
        color: CustomColors.lightOnSurface,
      ),
      titleSmall: CustomTextStyles.m3TitleSmall.copyWith(
        color: CustomColors.lightOnSurfaceVariant,
      ),

      bodyLarge: CustomTextStyles.m3BodyLarge.copyWith(
        color: CustomColors.lightOnSurface,
      ),
      bodyMedium: CustomTextStyles.m3BodyMedium.copyWith(
        color: CustomColors.lightOnSurfaceVariant,
      ),
      bodySmall: CustomTextStyles.m3BodySmall.copyWith(
        color: CustomColors.lightOnSurfaceVariant,
      ),

      labelLarge: CustomTextStyles.m3LabelLarge.copyWith(
        color: CustomColors.lightOnSurface,
      ),
      labelMedium: CustomTextStyles.m3LabelMedium.copyWith(
        color: CustomColors.lightOnSurfaceVariant,
      ),
      labelSmall: CustomTextStyles.m3LabelSmall.copyWith(
        color: CustomColors.lightOnSurfaceVariant,
      ),
    ),
  );

  static final dark = ThemeData(
    brightness: Brightness.dark,
    useMaterial3: true,
    colorScheme: _darkColorScheme,

    scaffoldBackgroundColor: CustomColors.darkSurface,
    cardColor: CustomColors.darkSurfaceBright,

    appBarTheme: AppBarTheme(
      elevation: 0,
      backgroundColor: CustomColors.darkSurface,
      foregroundColor: CustomColors.darkOnSurface,
      centerTitle: false,
      titleTextStyle: CustomTextStyles.m3TitleLarge.copyWith(
        color: CustomColors.darkOnSurface,
      ),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: CustomColors.darkPrimary,
        foregroundColor: CustomColors.darkOnPrimary,
        elevation: 8,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        textStyle: CustomTextStyles.m3LabelLarge.copyWith(
          fontWeight: FontWeight.w700,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    ),

    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: CustomColors.darkPrimary,
        textStyle: CustomTextStyles.m3LabelLarge,
        side: BorderSide(color: CustomColors.darkOutline),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: CustomColors.darkSurfaceBright,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),

      hintStyle: CustomTextStyles.m3BodyMedium.copyWith(
        color: CustomColors.darkOnSurfaceVariant,
      ),
      labelStyle: CustomTextStyles.m3BodyMedium.copyWith(
        color: CustomColors.darkOnSurfaceVariant,
      ),

      border: _darkInputBorder,
      enabledBorder: _darkInputBorder,
      focusedBorder: _darkFocusedBorder,
    ),

    cardTheme: CardThemeData(
      elevation: 0,
      color: CustomColors.darkSurfaceBright,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    ),

    iconTheme: IconThemeData(color: CustomColors.darkOnSurface, size: 24),

    textTheme: TextTheme(
      bodyLarge: CustomTextStyles.m3BodyLarge.copyWith(
        color: CustomColors.darkOnSurface,
      ),
      bodyMedium: CustomTextStyles.m3BodyMedium.copyWith(
        color: CustomColors.darkOnSurfaceVariant,
      ),
      labelLarge: CustomTextStyles.m3LabelLarge.copyWith(
        color: CustomColors.darkOnSurface,
      ),
    ),
  );

  static final _lightInputBorder = OutlineInputBorder(
    borderRadius: BorderRadius.circular(14),
    borderSide: BorderSide(color: CustomColors.lightOutline),
  );

  static final _lightFocusedBorder = OutlineInputBorder(
    borderRadius: BorderRadius.circular(14),
    borderSide: BorderSide(color: CustomColors.lightPrimary, width: 2),
  );

  static final _darkInputBorder = OutlineInputBorder(
    borderRadius: BorderRadius.circular(16),
    borderSide: BorderSide(color: CustomColors.darkOutline),
  );

  static final _darkFocusedBorder = OutlineInputBorder(
    borderRadius: BorderRadius.circular(16),
    borderSide: BorderSide(color: CustomColors.darkPrimary, width: 2),
  );
  static final _lightColorScheme = ColorScheme(
    brightness: Brightness.light,

    primary: CustomColors.lightPrimary,
    onPrimary: CustomColors.lightOnPrimary,
    primaryContainer: CustomColors.lightPrimary,
    onPrimaryContainer: CustomColors.lightOnPrimary,

    secondary: CustomColors.lightSecondary,
    onSecondary: CustomColors.lightOnSecondary,
    secondaryContainer: CustomColors.lightSecondary,
    onSecondaryContainer: CustomColors.lightOnSecondary,

    tertiary: CustomColors.lightSecondary,
    onTertiary: CustomColors.lightOnSecondary,
    tertiaryContainer: CustomColors.lightSecondary,
    onTertiaryContainer: CustomColors.lightOnSecondary,

    surface: CustomColors.lightSurface,
    surfaceDim: CustomColors.lightSurfaceDim,
    surfaceBright: CustomColors.lightSurfaceBright,
    onSurfaceVariant: CustomColors.lightOnSurfaceVariant,
    surfaceContainerLowest: CustomColors.lightSurface,
    surfaceContainerLow: CustomColors.lightSurface,
    surfaceContainer: CustomColors.lightSurface,
    surfaceContainerHigh: CustomColors.lightSurface,
    surfaceContainerHighest: CustomColors.lightSurface,

    onSurface: CustomColors.lightOnSurface,

    outline: CustomColors.lightOnSurface,
    outlineVariant: CustomColors.lightOutline,

    error: CustomColors.lightError,
    onError: CustomColors.lightOnError,
    errorContainer: CustomColors.lightErrorContainer,
    onErrorContainer: CustomColors.lightOnError,

    shadow: const Color(0xFF000000),
    scrim: const Color(0xFF000000),

    inverseSurface: CustomColors.lightOnSurface,
    onInverseSurface: CustomColors.lightSurface,
    inversePrimary: CustomColors.lightPrimary,
  );

  static final _darkColorScheme = ColorScheme(
    brightness: Brightness.dark,

    primary: CustomColors.darkPrimary,
    onPrimary: CustomColors.darkOnPrimary,
    primaryContainer: CustomColors.darkPrimary,
    onPrimaryContainer: CustomColors.darkOnPrimary,

    secondary: CustomColors.darkSecondary,
    onSecondary: CustomColors.darkOnSecondary,
    secondaryContainer: CustomColors.darkSecondary,
    onSecondaryContainer: CustomColors.darkOnSecondary,

    tertiary: CustomColors.darkSecondary,
    onTertiary: CustomColors.darkOnSecondary,
    tertiaryContainer: CustomColors.darkSecondary,
    onTertiaryContainer: CustomColors.darkOnSecondary,

    surface: CustomColors.darkSurface,
    surfaceDim: CustomColors.darkSurfaceDim,
    surfaceBright: CustomColors.darkSurfaceBright,
    surfaceContainerLowest: CustomColors.darkSurface,
    surfaceContainerLow: CustomColors.darkSurfaceDim,
    surfaceContainer: CustomColors.darkSurfaceDim,
    surfaceContainerHigh: CustomColors.darkSurfaceBright,
    surfaceContainerHighest: CustomColors.darkSurfaceBright,

    onSurface: CustomColors.darkOnSurface,
    onSurfaceVariant: CustomColors.darkOnSurfaceVariant,

    outline: CustomColors.darkOutline,
    outlineVariant: CustomColors.darkOutlineVariant,

    error: CustomColors.darkError,
    onError: CustomColors.darkOnError,
    errorContainer: CustomColors.darkErrorContainer,
    onErrorContainer: CustomColors.darkOnError,

    shadow: const Color(0xFF000000),
    scrim: const Color(0xFF000000),

    inverseSurface: CustomColors.darkSurfaceBright,
    onInverseSurface: CustomColors.darkOnSurface,
    inversePrimary: CustomColors.darkPrimary,
  );
}

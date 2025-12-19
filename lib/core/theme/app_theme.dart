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
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: CustomColors.lightPrimary,
        foregroundColor: CustomColors.lightSurfaceBright,
        surfaceTintColor: Colors.transparent,
        elevation: 8,
        shadowColor: CustomColors.lightPrimary,

        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),

        textStyle: CustomTextStyles.m3BodyLarge.copyWith(
          fontWeight: FontWeight.w700,
        ),

        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    ),

    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: CustomColors.lightPrimary,
        side: BorderSide(color: CustomColors.lightOutline),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: CustomColors.lightPrimary),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: CustomColors.lightSurface,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: CustomColors.lightOutline),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: CustomColors.lightOutline),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: CustomColors.lightPrimary, width: 2),
      ),
      hintStyle: TextStyle(color: CustomColors.lightOnSurfaceVariant),
      labelStyle: TextStyle(color: CustomColors.lightOnSurfaceVariant),
    ),
    cardTheme: CardThemeData(
      elevation: 0,
      color: CustomColors.lightSurface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
    iconTheme: IconThemeData(color: CustomColors.lightOnSurface, size: 24),
    textTheme: TextTheme(
      headlineLarge: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.w800,
        color: CustomColors.lightOnSurface,
      ),
      bodyMedium: TextStyle(
        fontSize: 16,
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
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: CustomColors.darkPrimary,
        foregroundColor: CustomColors.darkOnPrimary,

        elevation: 8,
        shadowColor: CustomColors.lightPrimary,

        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),

        textStyle: CustomTextStyles.m3BodyLarge.copyWith(
          fontWeight: FontWeight.w700,
        ),

        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    ),

    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: CustomColors.darkPrimary,
        side: BorderSide(color: CustomColors.darkOutline),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: CustomColors.darkSurfaceBright,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: CustomColors.darkOutline),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: CustomColors.darkOutline),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: CustomColors.darkPrimary, width: 2),
      ),
      hintStyle: TextStyle(color: CustomColors.darkOnSurfaceVariant),
      labelStyle: TextStyle(color: CustomColors.darkOnSurfaceVariant),
    ),

    cardTheme: CardThemeData(
      elevation: 0,
      color: CustomColors.darkSurfaceBright,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    ),

    iconTheme: IconThemeData(color: CustomColors.darkOnSurface, size: 24),

    textTheme: TextTheme(
      headlineLarge: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.w800,
        color: CustomColors.darkOnSurface,
      ),
      bodyMedium: TextStyle(
        fontSize: 16,
        color: CustomColors.darkOnSurfaceVariant,
      ),
    ),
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
    surfaceDim: CustomColors.lightSurface,
    surfaceBright: CustomColors.lightSurface,
    surfaceContainerLowest: CustomColors.lightSurface,
    surfaceContainerLow: CustomColors.lightSurface,
    surfaceContainer: CustomColors.lightSurface,
    surfaceContainerHigh: CustomColors.lightSurface,
    surfaceContainerHighest: CustomColors.lightSurface,

    onSurface: CustomColors.lightOnSurface,
    onSurfaceVariant: CustomColors.lightOnSurfaceVariant,

    outline: CustomColors.lightOutline,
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

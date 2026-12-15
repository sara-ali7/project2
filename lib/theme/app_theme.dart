import 'package:flutter/material.dart';

class AppTheme {
  static const Color gold = Color(0xFFA68E68);
  static const Color goldDark = Color(0xFF8C734E);
  static const Color sand = Color(0xFFDFCEB5);
  static const Color cream = Color(0xFFF7F4EE);
  static const Color borderLight = Color(0xFFE8E2D6);
  static const Color backgroundLight = Color(0xFFFCFBF8);
  static const Color textDark = Color(0xFF1E1C1A);
  static const Color textMuted = Color(0xFF6E6962);

  static const Color goldLight = Color(0xFFCBB28C);
  static const Color backgroundDark = Color(0xFF171411);
  static const Color cardDark = Color(0xFF221E1A);
  static const Color sandDark = Color(0xFF3A3126);
  static const Color borderDark = Color(0xFF383129);

  static final ThemeData light = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: backgroundLight,
    colorScheme: const ColorScheme.light(
      primary: gold,
      onPrimary: Colors.white,
      primaryContainer: sand,
      onPrimaryContainer: textDark,
      secondaryContainer: cream,
      onSecondaryContainer: textDark,
      surface: backgroundLight,
      onSurface: textDark,
      surfaceContainerHighest: cream,
      outlineVariant: borderLight,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: backgroundLight,
      foregroundColor: textDark,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: true,
    ),
    cardTheme: CardThemeData(
      color: Colors.white,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: borderLight),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: gold,
        foregroundColor: Colors.white,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        shape: const StadiumBorder(),
      ),
    ),
  );

  static final ThemeData dark = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: backgroundDark,
    colorScheme: const ColorScheme.dark(
      primary: goldLight,
      onPrimary: Color(0xFF1E1A15),
      primaryContainer: sandDark,
      onPrimaryContainer: Color(0xFFF5EFE6),
      secondaryContainer: cardDark,
      onSecondaryContainer: Color(0xFFF5EFE6),
      surface: backgroundDark,
      onSurface: Color(0xFFF5EFE6),
      surfaceContainerHighest: cardDark,
      outlineVariant: borderDark,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: backgroundDark,
      foregroundColor: Color(0xFFF5EFE6),
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: true,
    ),
    cardTheme: CardThemeData(
      color: cardDark,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: borderDark),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: goldLight,
        foregroundColor: const Color(0xFF1E1A15),
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        shape: const StadiumBorder(),
      ),
    ),
  );
}


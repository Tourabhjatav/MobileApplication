import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Primary brand colors
  static const cyan400 = Color(0xFF22D3EE);
  static const cyan500 = Color(0xFF06B6D4);
  static const cyan600 = Color(0xFF0891B2);
  static const cyan700 = Color(0xFF0E7490);

  // Accent colors
  static const purple400 = Color(0xFFA78BFA);
  static const purple500 = Color(0xFF8B5CF6);
  static const green400 = Color(0xFF4ADE80);
  static const green500 = Color(0xFF22C55E);
  static const orange400 = Color(0xFFFB923C);
  static const orange500 = Color(0xFFF97316);
  static const red400 = Color(0xFFF87171);
  static const red500 = Color(0xFFEF4444);
  static const yellow400 = Color(0xFFFACC15);

  // Background & surface colors
  static const darkBg = Color(0xFF0A0E1A);
  static const darkSurface = Color(0xFF111827);
  static const darkSurfaceLight = Color(0xFF1F2937);
  static const darkSurfaceLighter = Color(0xFF374151);
  static const darkCard = Color(0xFF161E2E);

  // Text colors
  static const textPrimary = Color(0xFFF9FAFB);
  static const textSecondary = Color(0xFF9CA3AF);
  static const textTertiary = Color(0xFF6B7280);

  // Category colors
  static const chestColor = Color(0xFFEF4444);
  static const backColor = Color(0xFF3B82F6);
  static const shoulderColor = Color(0xFFF97316);
  static const armColor = Color(0xFF8B5CF6);
  static const legColor = Color(0xFF22C55E);
  static const coreColor = Color(0xFFEAB308);
  static const stretchColor = Color(0xFF06B6D4);
  static const restColor = Color(0xFF6B7280);

  static Color getCategoryColor(String category) {
    switch (category.toLowerCase()) {
      case 'chest':
        return chestColor;
      case 'back':
        return backColor;
      case 'shoulders':
        return shoulderColor;
      case 'arms':
        return armColor;
      case 'legs':
        return legColor;
      case 'core':
        return coreColor;
      case 'stretching':
      case 'stretch':
        return stretchColor;
      case 'rest':
        return restColor;
      case 'full body':
        return cyan500;
      case 'push':
        return chestColor;
      case 'pull':
        return backColor;
      default:
        return cyan500;
    }
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: darkBg,
      colorScheme: const ColorScheme.dark(
        primary: cyan500,
        onPrimary: darkBg,
        secondary: purple500,
        onSecondary: darkBg,
        tertiary: green500,
        surface: darkSurface,
        onSurface: textPrimary,
        error: red500,
        outline: darkSurfaceLighter,
      ),
      textTheme: GoogleFonts.interTextTheme(
        const TextTheme(
          displayLarge: TextStyle(
            fontWeight: FontWeight.w900,
            fontSize: 36,
            color: textPrimary,
          ),
          displayMedium: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 28,
            color: textPrimary,
          ),
          displaySmall: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 24,
            color: textPrimary,
          ),
          headlineLarge: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 22,
            color: textPrimary,
          ),
          headlineMedium: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 20,
            color: textPrimary,
          ),
          headlineSmall: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 18,
            color: textPrimary,
          ),
          titleLarge: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 16,
            color: textPrimary,
          ),
          titleMedium: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 14,
            color: textPrimary,
          ),
          bodyLarge: TextStyle(
            fontWeight: FontWeight.w400,
            fontSize: 16,
            color: textPrimary,
          ),
          bodyMedium: TextStyle(
            fontWeight: FontWeight.w400,
            fontSize: 14,
            color: textSecondary,
          ),
          bodySmall: TextStyle(
            fontWeight: FontWeight.w400,
            fontSize: 12,
            color: textTertiary,
          ),
          labelLarge: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 14,
            color: textPrimary,
          ),
          labelMedium: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 12,
            color: textSecondary,
          ),
          labelSmall: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 10,
            color: textTertiary,
          ),
        ),
      ),
      cardTheme: CardThemeData(
        color: darkCard,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: Colors.white.withOpacity(0.05)),
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
      ),
    );
  }
}

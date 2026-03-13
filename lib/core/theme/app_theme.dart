// lib/core/theme/app_theme.dart

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  AppColors._();
  static const Color bg0         = Color(0xFF060810);
  static const Color bg1         = Color(0xFF0D1117);
  static const Color bg2         = Color(0xFF161B22);
  static const Color bg3         = Color(0xFF1C2333);
  static const Color teal        = Color(0xFF00FFD1);
  static const Color tealDim     = Color(0xFF00C9A7);
  static const Color tealGlow    = Color(0x3300FFD1);
  static const Color tealGlowMid = Color(0x5500FFD1);
  static const Color purple      = Color(0xFF7C3AED);
  static const Color purpleLight = Color(0xFFA78BFA);
  static const Color purpleGlow  = Color(0x337C3AED);
  static const Color blue        = Color(0xFF3B82F6);
  static const Color blueGlow    = Color(0x333B82F6);
  static const Color green       = Color(0xFF25D366);
  static const Color textPrimary = Color(0xFFF0F6FC);
  static const Color textSecond  = Color(0xFF8B949E);
  static const Color textMuted   = Color(0xFF484F58);
  static const Color border      = Color(0xFF21262D);
  static const Color borderHover = Color(0xFF30363D);
}

class AppTheme {
  AppTheme._();
  static ThemeData get dark => ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.bg0,
    colorScheme: const ColorScheme.dark(
      surface: AppColors.bg1,
      primary: AppColors.teal,
      secondary: AppColors.purple,
      onSurface: AppColors.textPrimary,
      onPrimary: AppColors.bg0,
    ),
    textTheme: _tt(),
    useMaterial3: true,
  );

  static TextTheme _tt() => GoogleFonts.interTextTheme(
    ThemeData.dark().textTheme,
  ).copyWith(
    displayLarge: GoogleFonts.spaceGrotesk(
      fontSize: 72, fontWeight: FontWeight.w800,
      color: AppColors.textPrimary, letterSpacing: -3, height: 1.0,
    ),
    displayMedium: GoogleFonts.spaceGrotesk(
      fontSize: 48, fontWeight: FontWeight.w700,
      color: AppColors.textPrimary, letterSpacing: -2, height: 1.05,
    ),
    displaySmall: GoogleFonts.spaceGrotesk(
      fontSize: 36, fontWeight: FontWeight.w700,
      color: AppColors.textPrimary, letterSpacing: -1,
    ),
    headlineLarge: GoogleFonts.spaceGrotesk(
      fontSize: 28, fontWeight: FontWeight.w600, color: AppColors.textPrimary,
    ),
    headlineMedium: GoogleFonts.spaceGrotesk(
      fontSize: 22, fontWeight: FontWeight.w600, color: AppColors.textPrimary,
    ),
    titleLarge: GoogleFonts.inter(
      fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.textPrimary,
    ),
    titleMedium: GoogleFonts.inter(
      fontSize: 15, fontWeight: FontWeight.w500, color: AppColors.textPrimary,
    ),
    bodyLarge: GoogleFonts.inter(
      fontSize: 16, color: AppColors.textSecond, height: 1.75,
    ),
    bodyMedium: GoogleFonts.inter(
      fontSize: 14, color: AppColors.textSecond, height: 1.65,
    ),
    labelLarge: GoogleFonts.inter(
      fontSize: 13, fontWeight: FontWeight.w600,
      letterSpacing: 0.4, color: AppColors.textPrimary,
    ),
    labelMedium: GoogleFonts.inter(
      fontSize: 11, fontWeight: FontWeight.w500,
      letterSpacing: 1.2, color: AppColors.textSecond,
    ),
  );
}

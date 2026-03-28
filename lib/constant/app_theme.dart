import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTheme {
  static ThemeData get lightTheme {
    final base = ThemeData.light(useMaterial3: true);
    return base.copyWith(
      colorScheme: const ColorScheme.light(
        primary: AppColors.primary,
        onPrimary: Colors.white,
        secondary: AppColors.accent,
        onSecondary: Colors.white,
        surface: AppColors.surface,
        onSurface: AppColors.textPrimary,
        error: AppColors.error,
        onError: Colors.white,
        outline: AppColors.border,
      ),
      scaffoldBackgroundColor: AppColors.background,
      textTheme: GoogleFonts.kanitTextTheme(base.textTheme).copyWith(
        displayLarge: GoogleFonts.kanit(
          color: AppColors.textPrimary,
          fontWeight: FontWeight.bold,
          fontSize: 32.0,
        ),
        displayMedium: GoogleFonts.kanit(
          color: AppColors.textPrimary,
          fontWeight: FontWeight.bold,
          fontSize: 28.0,
        ),
        headlineLarge: GoogleFonts.kanit(
          color: AppColors.textPrimary,
          fontWeight: FontWeight.bold,
          fontSize: 24.0,
        ),
        headlineMedium: GoogleFonts.kanit(
          color: AppColors.textPrimary,
          fontWeight: FontWeight.w600,
          fontSize: 20.0,
        ),
        headlineSmall: GoogleFonts.kanit(
          color: AppColors.textPrimary,
          fontWeight: FontWeight.w600,
          fontSize: 18.0,
        ),
        titleLarge: GoogleFonts.kanit(
          color: AppColors.textPrimary,
          fontWeight: FontWeight.w600,
          fontSize: 16.0,
        ),
        titleMedium: GoogleFonts.kanit(
          color: AppColors.textPrimary,
          fontWeight: FontWeight.w500,
          fontSize: 14.0,
        ),
        bodyLarge: GoogleFonts.kanit(
          color: AppColors.textPrimary,
          fontSize: 14.0,
        ),
        bodyMedium: GoogleFonts.kanit(
          color: AppColors.textSecondary,
          fontSize: 13.0,
        ),
        bodySmall: GoogleFonts.kanit(
          color: AppColors.textHint,
          fontSize: 12.0,
        ),
        labelLarge: GoogleFonts.kanit(
          color: AppColors.textPrimary,
          fontWeight: FontWeight.w600,
          fontSize: 14.0,
        ),
      ),
      cardTheme: CardThemeData(
        color: AppColors.card,
        elevation: 2.0,
        shadowColor: AppColors.shadow,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.0),
          side: const BorderSide(color: AppColors.border, width: 1.0),
        ),
        margin: EdgeInsets.zero,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0.0,
        scrolledUnderElevation: 0,
        iconTheme: const IconThemeData(color: AppColors.textPrimary),
        titleTextStyle: GoogleFonts.kanit(
          color: AppColors.textPrimary,
          fontSize: 18.0,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.5,
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.border,
        thickness: 1,
      ),
      iconTheme: const IconThemeData(color: AppColors.textSecondary),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.surfaceVariant,
        contentTextStyle: GoogleFonts.kanit(
          color: AppColors.textPrimary,
          fontSize: 13.0,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}

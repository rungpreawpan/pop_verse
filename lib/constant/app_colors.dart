import 'package:flutter/material.dart';

class AppColors {
  // Brand — Primary Pink
  static const Color primary = Color(0xFFFF8C87);
  static const Color primaryLight = Color(0xFFFFB3B0);
  static const Color primaryDark = Color(0xFFE55F5A);
  static const Color accent = Color(0xFFFF5252);
  static const Color accentLight = Color(0xFFFF8A80);
  static const Color gold = Color(0xFFFFB347);
  static const Color goldDark = Color(0xFFFF9800);

  // Background — Clean White
  static const Color background = Color(0xFFFFFFFF);
  static const Color surface = Color(0xFFFFF8F7);
  static const Color surfaceVariant = Color(0xFFFFF0EF);
  static const Color card = Color(0xFFFFFFFF);
  static const Color cardHighlight = Color(0xFFFFF5F5);

  // Text — High contrast on white
  static const Color textPrimary = Color(0xFF2D2D2D);
  static const Color textSecondary = Color(0xFF757575);
  static const Color textHint = Color(0xFFBDBDBD);
  static const Color textDisabled = Color(0xFFDDDDDD);
  static const Color textOnPrimary = Color(0xFFFFFFFF);

  // Status
  static const Color success = Color(0xFF43A047);
  static const Color error = Color(0xFFE53935);
  static const Color warning = Color(0xFFFF9800);
  static const Color info = Color(0xFF1E88E5);

  // Borders
  static const Color border = Color(0xFFFFE0DE);
  static const Color borderHighlight = Color(0xFFFFB3AF);
  static const Color divider = Color(0xFFF5F5F5);

  // Shadows
  static const Color shadow = Color(0x1AFF8C87);
  static const Color shadowDeep = Color(0x33FF8C87);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFFFF8C87), Color(0xFFFF5252)],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  static const LinearGradient primarySoftGradient = LinearGradient(
    colors: [Color(0xFFFF8C87), Color(0xFFFFB3B0)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient premiumGradient = LinearGradient(
    colors: [Color(0xFFFFB347), Color(0xFFFF9800)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient cardGradient = LinearGradient(
    colors: [Color(0xFFFFFFFF), Color(0xFFFFF8F7)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient activeGradient = LinearGradient(
    colors: [Color(0xFFF1FFF1), Color(0xFFE8F5E9)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient bgGradient = LinearGradient(
    colors: [Color(0xFFFFFFFF), Color(0xFFFFF0EF)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient headerGradient = LinearGradient(
    colors: [Color(0xFFFF8C87), Color(0xFFFF6B65)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}

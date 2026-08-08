import 'package:flutter/material.dart';

/// Colour palette taken from the Nirvana Espresso design.
class AppColors {
  const AppColors._();

  /// Brand terracotta used for the splash background, buttons and accents.
  static const Color primary = Color(0xFFC67C4E);
  static const Color primaryDark = Color(0xFFA9613A);

  /// Light backgrounds.
  static const Color scaffoldLight = Color(0xFFF9F9F9);
  static const Color fieldFill = Color(0xFFFCEEE3);
  static const Color fieldBorder = Color(0xFFE3B896);

  /// Dark backgrounds used by the home screen.
  static const Color scaffoldDark = Color(0xFF0C0F14);
  static const Color darkTop = Color(0xFF313131);
  static const Color darkField = Color(0xFF2A2A2A);

  /// Text.
  static const Color textPrimary = Color(0xFF2F2D2C);
  static const Color textSecondary = Color(0xFF9B9B9B);
  static const Color textOnDark = Color(0xFFFFFFFF);
  static const Color textMuted = Color(0xFFA2A2A2);

  /// Misc.
  static const Color star = Color(0xFFFBBE21);
  static const Color promo = Color(0xFFED5151);
  static const Color divider = Color(0xFFE3E3E3);
}

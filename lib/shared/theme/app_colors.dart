import 'package:flutter/material.dart';

abstract class AppColors {
  // Primary brand
  static const Color primary = Color(0xFF6C63FF);
  static const Color primaryLight = Color(0xFF9D97FF);
  static const Color primaryDark = Color(0xFF3D35CC);

  // Background
  static const Color background = Color(0xFF0D0D1A);
  static const Color surface = Color(0xFF1A1A2E);
  static const Color surfaceElevated = Color(0xFF252540);

  // Text
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFB0AECB);
  static const Color textHint = Color(0xFF6B6987);

  // Status
  static const Color success = Color(0xFF4CAF50);
  static const Color error = Color(0xFFFF5C7A);
  static const Color warning = Color(0xFFFFB74D);

  // Gradient stops
  static const List<Color> backgroundGradient = [
    Color(0xFF0D0D1A),
    Color(0xFF1A1040),
  ];

  static const List<Color> primaryGradient = [
    Color(0xFF6C63FF),
    Color(0xFF9D54FF),
  ];

  // Glass card
  static const Color glassBackground = Color(0x1AFFFFFF);
  static const Color glassBorder = Color(0x33FFFFFF);
}

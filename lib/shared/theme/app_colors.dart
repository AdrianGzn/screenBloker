import 'package:flutter/material.dart';

abstract class AppColors {
  // Primary brand
  static const Color primary = Color(0xFF1976D2);
  static const Color primaryLight = Color(0xFF42A5F5);
  static const Color primaryDark = Color(0xFF0D47A1);

  // Background
  static const Color background = Color(0xFF040A14);
  static const Color surface = Color(0xFF0B1421);
  static const Color surfaceElevated = Color(0xFF131F30);

  // Text
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFB0BEC5);
  static const Color textHint = Color(0xFF78909C);

  // Status
  static const Color success = Color(0xFF4CAF50);
  static const Color error = Color(0xFFFF5C7A);
  static const Color warning = Color(0xFFFFB74D);

  // Gradient stops
  static const List<Color> backgroundGradient = [
    Color(0xFF040A14),
    Color(0xFF0A1B35),
  ];

  static const List<Color> primaryGradient = [
    Color(0xFF1E88E5),
    Color(0xFF1565C0),
  ];

  // Glass card
  static const Color glassBackground = Color(0x1AFFFFFF);
  static const Color glassBorder = Color(0x33FFFFFF);
}

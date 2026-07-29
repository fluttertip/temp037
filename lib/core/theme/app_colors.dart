import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Primary palette
  static const Color primary = Color(0xFF6C3CC8);
  static const Color primaryLight = Color(0xFF9B6EE8);
  static const Color primaryDark = Color(0xFF4A2A8E);

  // Surface & background
  static const Color background = Color(0xFFF5F5F7);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceDark = Color(0xFF1E1E2C);

  // Text
  static const Color textPrimary = Color(0xFF1A1A2E);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color textOnPrimary = Color(0xFFFFFFFF);

  // Feedback
  static const Color success = Color(0xFF10B981);
  static const Color error = Color(0xFFEF4444);
  static const Color warning = Color(0xFFF59E0B);

  // Gradient
  static const List<Color> primaryGradient = [
    Color(0xFF6C3CC8),
    Color(0xFF4A2A8E),
  ];

  static const List<Color> accentGradient = [
    Color(0xFF9B6EE8),
    Color(0xFF6C3CC8),
  ];
}
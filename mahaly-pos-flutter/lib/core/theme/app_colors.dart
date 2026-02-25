/// ==================== App Colors ====================
/// All color definitions matching the Electron app exactly.
/// Colors are defined using HSL for consistency.

import 'package:flutter/material.dart';

/// Color scheme types
enum AppColorScheme { green, blue, purple, orange, red }

/// App Colors - All colors must be accessed through this class
class AppColors {
  AppColors._();

  // ==================== Brand Colors ====================

  /// Primary Green - Main brand color
  /// HSL(152, 65%, 25%) = #1a6644
  static const Color primaryGreen = Color(0xFF1A6644);
  static const Color primaryGreenLight = Color(0xFF2D8F5E);
  static const Color primaryGreenDark = Color(0xFF134D33);

  /// Secondary Blue
  /// HSL(215, 85%, 55%) = #3b82f6
  static const Color secondaryBlue = Color(0xFF3B82F6);
  static const Color secondaryBlueLight = Color(0xFF60A5FA);
  static const Color secondaryBlueDark = Color(0xFF2563EB);

  // ==================== Semantic Colors ====================

  /// Success - Green tones
  static const Color success = Color(0xFF22C55E);
  static const Color successLight = Color(0xFFBBF7D0);
  static const Color successDark = Color(0xFF16A34A);

  /// Warning - Orange/Yellow
  static const Color warning = Color(0xFFF59E0B);
  static const Color warningLight = Color(0xFFFDE68A);
  static const Color warningDark = Color(0xFFD97706);

  /// Error/Destructive - Red
  static const Color error = Color(0xFFEF4444);
  static const Color errorLight = Color(0xFFFECACA);
  static const Color errorDark = Color(0xFFDC2626);

  /// Info - Blue
  static const Color info = Color(0xFF3B82F6);
  static const Color infoLight = Color(0xFFBFDBFE);
  static const Color infoDark = Color(0xFF2563EB);

  // ==================== Neutral Colors ====================

  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);

  /// Gray Scale
  static const Color gray50 = Color(0xFFF9FAFB);
  static const Color gray100 = Color(0xFFF3F4F6);
  static const Color gray200 = Color(0xFFE5E7EB);
  static const Color gray300 = Color(0xFFD1D5DB);
  static const Color gray400 = Color(0xFF9CA3AF);
  static const Color gray500 = Color(0xFF6B7280);
  static const Color gray600 = Color(0xFF4B5563);
  static const Color gray700 = Color(0xFF374151);
  static const Color gray800 = Color(0xFF1F2937);
  static const Color gray900 = Color(0xFF111827);

  // ==================== Theme Specific ====================

  /// Light Theme
  static const Color backgroundLight = Color(0xFFFFFFFF);
  static const Color surfaceLight = Color(0xFFF9FAFB);
  static const Color cardLight = Color(0xFFFFFFFF);
  static const Color borderLight = Color(0xFFE5E7EB);
  static const Color textPrimaryLight = Color(0xFF111827);
  static const Color textSecondaryLight = Color(0xFF6B7280);
  static const Color textMutedLight = Color(0xFF9CA3AF);

  /// Dark Theme
  static const Color backgroundDark = Color(0xFF111827);
  static const Color surfaceDark = Color(0xFF1F2937);
  static const Color cardDark = Color(0xFF374151);
  static const Color borderDark = Color(0xFF4B5563);
  static const Color textPrimaryDark = Color(0xFFF9FAFB);
  static const Color textSecondaryDark = Color(0xFFD1D5DB);
  static const Color textMutedDark = Color(0xFF9CA3AF);

  // ==================== Chart Colors ====================

  static const List<Color> chartColorsLight = [
    Color(0xFF1A6644), // Primary Green
    Color(0xFF3B82F6), // Blue
    Color(0xFFF59E0B), // Orange
    Color(0xFFEF4444), // Red
    Color(0xFF8B5CF6), // Purple
    Color(0xFF06B6D4), // Cyan
    Color(0xFFEC4899), // Pink
    Color(0xFF84CC16), // Lime
  ];

  static const List<Color> chartColorsDark = [
    Color(0xFF22C55E), // Green
    Color(0xFF60A5FA), // Blue
    Color(0xFFFBBF24), // Amber
    Color(0xFFF87171), // Red
    Color(0xFFA78BFA), // Purple
    Color(0xFF22D3EE), // Cyan
    Color(0xFFF472B6), // Pink
    Color(0xFFA3E635), // Lime
  ];

  // ==================== Overlay Colors ====================

  static const Color overlayLight = Color(0x0A000000); // 4% black
  static const Color overlayMedium = Color(0x1A000000); // 10% black
  static const Color overlayDark = Color(0x33000000); // 20% black
  static const Color overlayHeavy = Color(0x80000000); // 50% black

  // ==================== Shadows ====================

  static const Color shadowLight = Color(0x0F000000);
  static const Color shadowMedium = Color(0x1A000000);
  static const Color shadowDark = Color(0x26000000);
}

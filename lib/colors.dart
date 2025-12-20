import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controllers/theme_controller.dart';

/// Dark Mode Renkleri
class DarkColors {
  static const scaffoldBgColor = Color(0xFF0B1220);
  static const surface = Color(0xFF111827);
  static const surfaceHigh = Color(0xFF1F2937);
  static const primary = Color(0xFF8B5CF6);
  static const secondary = Color(0xFF22D3EE);
  static const ratingColor = Color(0xFFFFC107);
  static const textPrimary = Color(0xFFE5E7EB);
  static const textSecondary = Color(0xFF9CA3AF);
  static const border = Color(0xFF2D3648);
  static const success = Color(0xFF22C55E);
  static const warning = Color(0xFFF59E0B);
  static const danger = Color(0xFFEF4444);
}

/// Light Mode Renkleri
class LightColors {
  static const scaffoldBgColor = Color(0xFFF9FAFB);
  static const surface = Color(0xFFFFFFFF);
  static const surfaceHigh = Color(0xFFF3F4F6);
  static const primary = Color(0xFF8B5CF6);
  static const secondary = Color(0xFF22D3EE);
  static const ratingColor = Color(0xFFFFC107);
  static const textPrimary = Color(0xFF1F2937);
  static const textSecondary = Color(0xFF6B7280);
  static const border = Color(0xFFE5E7EB);
  static const success = Color(0xFF22C55E);
  static const warning = Color(0xFFF59E0B);
  static const danger = Color(0xFFEF4444);
}

/// Dinamik renk paleti - aktif temaya göre renkleri döndürür
class ProjectColors {
  static bool get _isDarkMode {
    try {
      final themeController = Get.find<ThemeController>();
      return themeController.isDarkMode.value;
    } catch (e) {
      return true; // Varsayılan dark mode
    }
  }

  static Color get scaffoldBgColor =>
      _isDarkMode ? DarkColors.scaffoldBgColor : LightColors.scaffoldBgColor;
  static Color get surface => _isDarkMode ? DarkColors.surface : LightColors.surface;
  static Color get surfaceHigh => _isDarkMode ? DarkColors.surfaceHigh : LightColors.surfaceHigh;
  static Color get primary => _isDarkMode ? DarkColors.primary : LightColors.primary;
  static Color get secondary => _isDarkMode ? DarkColors.secondary : LightColors.secondary;
  static Color get ratingColor => _isDarkMode ? DarkColors.ratingColor : LightColors.ratingColor;
  static Color get textPrimary => _isDarkMode ? DarkColors.textPrimary : LightColors.textPrimary;
  static Color get textSecondary =>
      _isDarkMode ? DarkColors.textSecondary : LightColors.textSecondary;
  static Color get border => _isDarkMode ? DarkColors.border : LightColors.border;
  static Color get success => _isDarkMode ? DarkColors.success : LightColors.success;
  static Color get warning => _isDarkMode ? DarkColors.warning : LightColors.warning;
  static Color get danger => _isDarkMode ? DarkColors.danger : LightColors.danger;

  /// YouTube renkleri (tema bağımsız)
  static const youtubeRed = Color(0xFFFF0000);
  static const youtubeDark = Color(0xFF282828);
  static const youtubeWhite = Color(0xFFFFFFFF);

  /// Eski adlarla geriye dönük kullanım
  static Color get cardColor => surface;
  static Color get cardBorderColor => border;
  static Color get cardTextColor => textPrimary;
  static const blackColor = Colors.black38;
  static Color get lightThemeColor => textPrimary;
}

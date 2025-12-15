import 'package:flutter/material.dart';

/// Merkezî renk paleti. Tüm ekranda aynı modern koyu tema kullanılacak.
class ProjectColors {
  /// Ana arka plan
  static const scaffoldBgColor = Color(0xFF0B1220);

  /// Kart/surface renkleri
  static const surface = Color(0xFF111827);
  static const surfaceHigh = Color(0xFF1F2937);

  /// Vurgu renkleri
  static const primary = Color(0xFF8B5CF6); // mor
  static const secondary = Color(0xFF22D3EE); // camgöbeği
  static const ratingColor = Color(0xFFFFC107);

  /// Metin renkleri
  static const textPrimary = Color(0xFFE5E7EB);
  static const textSecondary = Color(0xFF9CA3AF);

  /// Çizgi/ayraç
  static const border = Color(0xFF2D3648);

  /// Durum renkleri
  static const success = Color(0xFF22C55E);
  static const warning = Color(0xFFF59E0B);
  static const danger = Color(0xFFEF4444);

  /// YouTube renkleri
  static const youtubeRed = Color(0xFFFF0000);
  static const youtubeDark = Color(0xFF282828);
  static const youtubeWhite = Color(0xFFFFFFFF);

  /// Eski adlarla geriye dönük kullanım
  static const cardColor = surface;
  static const cardBorderColor = border;
  static const cardTextColor = textPrimary;
  static const blackColor = Colors.black38;
  static const lightThemeColor = textPrimary;
}

import 'package:flutter/material.dart';

/// Marka ve tema renk paleti.
abstract final class AppColors {
  // Marka
  static const Color primary = Color(0xFF8B5CF6);
  static const Color secondary = Color(0xFF22D3EE);
  static const Color rating = Color(0xFFFFC107);
  static const Color success = Color(0xFF22C55E);
  static const Color danger = Color(0xFFEF4444);

  static const LinearGradient brandGradient = LinearGradient(
    colors: [primary, secondary],
  );

  // Koyu tema
  static const Color darkBackground = Color(0xFF090D17);
  static const Color darkSurface = Color(0xFF111827);
  static const Color darkSurfaceHigh = Color(0xFF1C2433);
  static const Color darkOnSurface = Color(0xFFE5E7EB);
  static const Color darkOnSurfaceMuted = Color(0xFF9CA3AF);
  static const Color darkOutline = Color(0xFF2A3344);

  // Açık tema
  static const Color lightBackground = Color(0xFFF7F7FB);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceHigh = Color(0xFFEFEFF6);
  static const Color lightOnSurface = Color(0xFF1F2937);
  static const Color lightOnSurfaceMuted = Color(0xFF6B7280);
  static const Color lightOutline = Color(0xFFE2E4EC);
}

import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const Color primary = Color(0xFF0E9E5B);
  static const Color primaryDark = Color(0xFF0A7F48);
  static const Color ink = Color(0xFF111413);

  static const Color bgTop = Color(0xFFE6F0EB);
  static const Color bgBottom = Color(0xFFF7FAF8);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color glass = Color(0xB3FFFFFF);
  static const Color glassBorder = Color(0x66FFFFFF);

  static const Color textPrimary = Color(0xFF1A1D1C);
  static const Color textBody = Color(0xFF4A4F4D);
  static const Color textSecondary = Color(0xFF8A9490);
  static const Color textOnDark = Color(0xFFFFFFFF);

  static const Color star = Color(0xFFF5A623);
  static const Color heart = Color(0xFFF0383C);
  static const Color notificationDot = Color(0xFFFF3B30);

  static const Color sliderStart = Color(0xFFC5E04A);
  static const Color sliderEnd = Color(0xFF2FAE5A);

  static const Color chipBg = Color(0xFFF1F5F3);
  static const Color divider = Color(0xFFE3EAE6);

  static const LinearGradient pageGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [bgTop, bgBottom],
  );
}
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTextStyles {
  AppTextStyles._();

  static TextStyle _outfit(
      double size,
      FontWeight weight,
      Color color, {
        double? height,
        double? spacing,
      }) {
    return GoogleFonts.outfit(
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: height,
      letterSpacing: spacing,
    );
  }

  static TextStyle get display =>
      _outfit(38, FontWeight.w400, AppColors.textPrimary, height: 1.1, spacing: -0.8);

  static TextStyle get headline =>
      _outfit(38, FontWeight.w400, AppColors.textPrimary, height: 1.1, spacing: -0.8);

  static TextStyle get cardTitle =>
      _outfit(20, FontWeight.w400, AppColors.textPrimary, height: 1.25, spacing: -0.3);

  static TextStyle get title =>
      _outfit(20, FontWeight.w400, AppColors.textPrimary, height: 1.3, spacing: -0.2);

  static TextStyle get body =>
      _outfit(13, FontWeight.w400, AppColors.textPrimary);

  static TextStyle get caption =>
      _outfit(12, FontWeight.w400, const Color(0xFF6B7672), height: 1.25);

  static TextStyle get label =>
      _outfit(11, FontWeight.w500, AppColors.textPrimary);

  static TextStyle get tab =>
      _outfit(11.5, FontWeight.w400, AppColors.textSecondary);

  static TextStyle get button =>
      _outfit(12, FontWeight.w400, AppColors.textOnDark);

  static TextStyle get onDarkLabel =>
      _outfit(11, FontWeight.w400, AppColors.textOnDark);
}
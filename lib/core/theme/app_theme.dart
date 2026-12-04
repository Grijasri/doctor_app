import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Bundles colors into Flutter's ThemeData so built-in widgets
/// (ripples, text selection, etc.) match the design too.
class AppTheme {
  AppTheme._();

  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        primary: AppColors.primary,
        surface: AppColors.surface,
        brightness: Brightness.light,
      ),
      // Transparent so each screen can draw its own gradient behind it
      scaffoldBackgroundColor: Colors.transparent,
      // Removes the grey Material ripple; the design is clean and flat
      splashFactory: NoSplash.splashFactory,
      highlightColor: Colors.transparent,
      dividerColor: AppColors.divider,
    );
  }
}
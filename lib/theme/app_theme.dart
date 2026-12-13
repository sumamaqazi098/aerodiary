import 'package:flutter/material.dart';

/// Central place for every colour, size and text style (Assignment 1 style guide).
class AppColors {
  static const navy = Color(0xFF0B3C5D);
  static const orange = Color(0xFFF28C28);
  static const background = Color(0xFFF5F8FA);
  static const text = Color(0xFF1B2A33);
  static const mutedText = Color(0xFF4A5A66);
  static const border = Color(0xFFC9D3DA);
  static const error = Color(0xFFB3261E);
}

class AppSpacing {
  static const double s = 8;
  static const double m = 16;
  static const double l = 24;
  static const double radius = 12;
  static const double minTouch = 48;
}

class AppTextStyles {
  static const heading = TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.navy);
  static const title = TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.navy);
  static const body = TextStyle(fontSize: 14, color: AppColors.text);
  static const caption = TextStyle(fontSize: 12, color: AppColors.mutedText);
}

class AppTheme {
  static ThemeData light() {
    final scheme = ColorScheme.fromSeed(seedColor: AppColors.navy).copyWith(
      primary: AppColors.navy,
      onPrimary: Colors.white,
      secondary: AppColors.orange,
      onSecondary: AppColors.text,
      surface: Colors.white,
      error: AppColors.error,
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: AppColors.background,
      fontFamily: 'Roboto',
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.navy,
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
      ),
      iconTheme: const IconThemeData(size: 24, color: AppColors.navy),
      navigationBarTheme: const NavigationBarThemeData(
        backgroundColor: Colors.white,
        indicatorColor: AppColors.orange,
      ),
    );
  }
}

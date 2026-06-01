import 'package:flutter/material.dart';

class AppColors {
  static const brand = Color(0xFFF7941D); // IKA POLBAN orange
  static const brandBlue = Color(0xFF1B23B5); // IKA POLBAN blue
  static const brandSoft = Color(0xFFFFEEDB); // soft orange tint
  static const brandBlueSoft = Color(0xFFE5E7FB); // soft blue tint
  static const ink = Color(0xFF1A1A1A);
  static const bg = Color(0xFFF7F7F8);
  static const muted = Color(0xFF6B7280);
}

ThemeData buildTheme() {
  final base = ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.bg,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.brand,
      primary: AppColors.brand,
      secondary: AppColors.brandBlue,
      brightness: Brightness.light,
    ),
  );
  return base.copyWith(
    textTheme: base.textTheme.apply(
      bodyColor: AppColors.ink,
      displayColor: AppColors.ink,
    ),
  );
}

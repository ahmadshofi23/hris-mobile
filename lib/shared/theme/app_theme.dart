import 'package:flutter/material.dart';
import 'package:hris_mobile/shared/theme/app_color.dart';
import 'package:hris_mobile/shared/theme/app_typography.dart';

class AppTheme {
  AppTheme._();

  static ThemeData light = ThemeData(
    useMaterial3: true,

    /// FONT GLOBAL
    fontFamily: AppThemeTypography.fontFamily,

    /// WARNA (Material 3)
    colorScheme: ColorScheme.light(
      primary: AppColors.primary500,
      secondary: AppColors.primary400,
      background: AppColors.backgroundPrimary,
      surface: AppColors.backgroundSecondary,
      error: AppColors.error500,
      onPrimary: AppColors.white,
      onBackground: AppColors.textPrimary,
      onSurface: AppColors.textPrimary,
      onError: AppColors.white,
    ),

    /// TYPOGRAPHY MASUK DI SINI
    textTheme: AppThemeTypography.textTheme.apply(
      bodyColor: AppColors.textPrimary,
      displayColor: AppColors.textPrimary,
    ),

    /// APPBAR
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.backgroundPrimary,
      foregroundColor: AppColors.textPrimary,
      elevation: 0,
    ),

    /// SCAFFOLD
    scaffoldBackgroundColor: AppColors.backgroundPrimary,
  );
}

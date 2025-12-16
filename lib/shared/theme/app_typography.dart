import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppThemeTypography {
  static const String fontFamily = 'Inter';

  static TextTheme textTheme = TextTheme(
    /// DISPLAY
    displayLarge: TextStyle(
      fontSize: 57.sp,
      height: 64 / 57,
      letterSpacing: -0.25,
      fontWeight: FontWeight.w600,
      fontFamily: fontFamily,
    ),
    displayMedium: TextStyle(
      fontSize: 45.sp,
      height: 52 / 45,
      fontWeight: FontWeight.w600,
      fontFamily: fontFamily,
    ),
    displaySmall: TextStyle(
      fontSize: 36.sp,
      height: 44 / 36,
      fontWeight: FontWeight.w600,
      fontFamily: fontFamily,
    ),

    /// HEADLINE
    headlineLarge: TextStyle(
      fontSize: 32.sp,
      height: 40 / 32,
      fontWeight: FontWeight.w600,
      fontFamily: fontFamily,
    ),
    headlineMedium: TextStyle(
      fontSize: 28.sp,
      height: 36 / 28,
      fontWeight: FontWeight.w600,
      fontFamily: fontFamily,
    ),
    headlineSmall: TextStyle(
      fontSize: 24.sp,
      height: 32 / 24,
      fontWeight: FontWeight.w600,
      fontFamily: fontFamily,
    ),

    /// TITLE
    titleLarge: TextStyle(
      fontSize: 22.sp,
      height: 28 / 22,
      fontWeight: FontWeight.w500,
      fontFamily: fontFamily,
    ),
    titleMedium: TextStyle(
      fontSize: 16.sp,
      height: 24 / 16,
      fontWeight: FontWeight.w500,
      fontFamily: fontFamily,
    ),
    titleSmall: TextStyle(
      fontSize: 14.sp,
      height: 20 / 14,
      fontWeight: FontWeight.w500,
      fontFamily: fontFamily,
    ),

    /// BODY
    bodyLarge: TextStyle(
      fontSize: 16.sp,
      height: 24 / 16,
      fontWeight: FontWeight.w400,
      fontFamily: fontFamily,
    ),
    bodyMedium: TextStyle(
      fontSize: 14.sp,
      height: 20 / 14,
      fontWeight: FontWeight.w400,
      fontFamily: fontFamily,
    ),
    bodySmall: TextStyle(
      fontSize: 12.sp,
      height: 16 / 12,
      fontWeight: FontWeight.w400,
      fontFamily: fontFamily,
    ),

    /// LABEL
    labelLarge: TextStyle(
      fontSize: 14.sp,
      height: 20 / 14,
      fontWeight: FontWeight.w500,
      fontFamily: fontFamily,
    ),
    labelMedium: TextStyle(
      fontSize: 12.sp,
      height: 16 / 12,
      fontWeight: FontWeight.w500,
      fontFamily: fontFamily,
    ),
    labelSmall: TextStyle(
      fontSize: 11.sp,
      height: 16 / 11,
      fontWeight: FontWeight.w500,
      fontFamily: fontFamily,
    ),
  );
}

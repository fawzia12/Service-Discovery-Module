import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Theme configuration aligned with the Chill Ghar Figma specification.
abstract final class AppTheme {
  static const String fontFamily = 'Poppins';

  static ThemeData light() {
    const baseTextStyle = TextStyle(
      fontFamily: fontFamily,
      color: AppColors.darkNavy,
    );

    return ThemeData(
      useMaterial3: true,
      fontFamily: fontFamily,
      scaffoldBackgroundColor: AppColors.white,
      colorScheme: const ColorScheme.light(
        primary: AppColors.primaryPurple,
        onPrimary: AppColors.white,
        secondary: AppColors.lightPurple,
        onSecondary: AppColors.primaryPurple,
        surface: AppColors.white,
        onSurface: AppColors.darkNavy,
        outline: AppColors.border,
      ),
      textTheme: TextTheme(
        headlineMedium: baseTextStyle.copyWith(
          fontSize: 26,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.5,
        ),
        headlineSmall: baseTextStyle.copyWith(
          fontSize: 22,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.45,
        ),
        titleLarge: baseTextStyle.copyWith(
          fontSize: 18,
          fontWeight: FontWeight.w700,
        ),
        titleMedium: baseTextStyle.copyWith(
          fontSize: 15,
          fontWeight: FontWeight.w600,
        ),
        titleSmall: baseTextStyle.copyWith(
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
        bodyMedium: baseTextStyle.copyWith(
          fontSize: 13,
          fontWeight: FontWeight.w400,
        ),
        bodySmall: baseTextStyle.copyWith(
          fontSize: 12,
          fontWeight: FontWeight.w400,
          color: AppColors.secondaryText,
        ),
        labelMedium: baseTextStyle.copyWith(
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.white,
        foregroundColor: AppColors.darkNavy,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          fontFamily: fontFamily,
          fontSize: 17,
          fontWeight: FontWeight.w600,
          color: AppColors.darkNavy,
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.darkNavy,
        contentTextStyle: const TextStyle(
          fontFamily: fontFamily,
          fontSize: 13,
          fontWeight: FontWeight.w500,
          color: AppColors.white,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}

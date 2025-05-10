import 'package:flutter/material.dart';
import 'package:gym_crm/core/theme/shapes.dart';
import 'package:gym_crm/core/theme/text/app_text_theme.dart';

import 'colors/app_colors.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      // Color Scheme
      colorScheme: ColorScheme.light(
        primary: AppColors.primaryBackground,
        secondary: AppColors.primaryGreyLight,
        surface: AppColors.primaryBackground,
        error: AppColors.primaryRedLight,
      ),

      // Text Theme
      textTheme: AppTextTheme.textTheme,

      // Component Themes
      appBarTheme: AppBarTheme(
        elevation: 0,
        centerTitle: true,
        titleTextStyle: AppTextTheme.textTheme.headlineSmall!.copyWith(
          color: AppColors.primaryBackground,
        ),
        iconTheme: const IconThemeData(color: AppColors.primaryGreenLight),
      ),

      // Button Themes
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryGreyLight,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.extraLarge),
          ),
          textStyle: AppTextTheme.button,
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          textStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
        ),
      ),

      // Input Decoration
      inputDecorationTheme: InputDecorationTheme(
        floatingLabelStyle: TextStyle(
          color: AppColors.primaryGreyLight,
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.small),
          borderSide: BorderSide(color: AppColors.primaryRedLight),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.small),
          borderSide: BorderSide(
            color: AppColors.primaryGreyLight.withValues(alpha: 0.5),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.small),
          borderSide: BorderSide(color: AppColors.primaryGreyLight, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.small),
          borderSide: BorderSide(color: AppColors.primaryRedLight),
        ),
        contentPadding: const EdgeInsets.all(16),
      ),

      // Card Theme
      cardTheme: CardTheme(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.medium),
        ),
        margin: const EdgeInsets.all(8),
      ),

      // Add other component themes as needed
    );
  }

  static ThemeData get darkTheme {
    return lightTheme.copyWith(
      colorScheme: ColorScheme.dark(
        primary: AppColors.primaryBackground,
        secondary: AppColors.primaryGreyLight,
        surface: AppColors.primaryBackground,
        error: AppColors.primaryRedLight,
      ),
      // Override other properties for dark theme
    );
  }
}

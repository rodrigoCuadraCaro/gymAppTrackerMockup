import 'package:flutter/material.dart';
import 'package:gym_crm/core/theme/shapes.dart';
import 'package:gym_crm/core/theme/text/app_text_theme.dart';

import 'colors/app_colors.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      // Color Scheme
      colorScheme: ColorScheme.light(
        primary: AppColors.textBlack,
        secondary: AppColors.textBlack,
        surface: AppColors.backgroundLight,
        error: AppColors.coralRed,
      ),

      // Text Theme
      textTheme: AppTextTheme.textTheme,

      // Component Themes
      appBarTheme: AppBarTheme(
        elevation: 0,
        centerTitle: true,
        titleTextStyle: AppTextTheme.textTheme.headlineSmall!.copyWith(
          color: AppColors.backgroundLight,
        ),
        iconTheme: const IconThemeData(color: AppColors.textBlack),
      ),

      // Button Themes
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.darkMediumGray,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.extraLarge),
          ),
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.darkMediumGray,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          textStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
        ),
      ),

      // Input Decoration
      inputDecorationTheme: InputDecorationTheme(
        floatingLabelStyle: TextStyle(
          color: AppColors.textBlack,
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.small),
          borderSide: BorderSide(color: AppColors.backgroundDark),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.small),
          borderSide: BorderSide(
            color: AppColors.backgroundDark.withValues(alpha: 0.5),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.small),
          borderSide: BorderSide(color: AppColors.backgroundDark, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.small),
          borderSide: BorderSide(color: AppColors.coralRed),
        ),
        contentPadding: const EdgeInsets.all(16),
      ),

      // Card Theme
      cardTheme: CardTheme(
        color: AppColors.backgroundLight,
        surfaceTintColor: AppColors.lightGray,
        elevation: 5,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.medium),
        ),
        margin: const EdgeInsets.all(5),
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      colorScheme: ColorScheme.dark(
        primary: AppColors.textBlack,
        secondary: AppColors.backgroundLight,
        surface: AppColors.backgroundDark,
        error: AppColors.coralRed,
      ),

      // Text Theme
      textTheme: AppTextThemeDark.textTheme,

      // Component Themes
      appBarTheme: AppBarTheme(
        elevation: 0,
        centerTitle: true,
        titleTextStyle: AppTextTheme.textTheme.headlineSmall!.copyWith(
          color: AppColors.backgroundLight,
        ),
        iconTheme: const IconThemeData(color: AppColors.textBlack),
      ),

      iconTheme: IconThemeData(color: AppColors.backgroundLight),

      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          foregroundColor: AppColors.backgroundLight,
          iconSize: 24,
          padding: const EdgeInsets.all(8),
        ),
      ),

      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: AppColors.backgroundDark,
        selectedItemColor: AppColors.backgroundLight,
        unselectedItemColor: AppColors.darkMediumGray,
        selectedLabelStyle: TextStyle(
          color: AppColors.backgroundLight,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
        unselectedLabelStyle: TextStyle(
          color: AppColors.darkMediumGray,
          fontSize: 14,
          fontWeight: FontWeight.w400,
        ),
      ),

      // Button Themes
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.darkMediumGray,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.extraLarge),
          ),
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.darkMediumGray,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          textStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
        ),
      ),

      // Input Decoration
      inputDecorationTheme: InputDecorationTheme(
        floatingLabelStyle: TextStyle(
          color: AppColors.backgroundLight,
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.small),
          borderSide: BorderSide(color: AppColors.backgroundLight),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.small),
          borderSide: BorderSide(
            color: AppColors.backgroundLight.withValues(alpha: 0.5),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.small),
          borderSide: BorderSide(color: AppColors.backgroundLight, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.small),
          borderSide: BorderSide(color: AppColors.coralRed),
        ),
        contentPadding: const EdgeInsets.all(16),
      ),

      // Card Theme
      cardTheme: CardTheme(
        color: AppColors.backgroundDark,
        surfaceTintColor: AppColors.lightGray,
        elevation: 5,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.medium),
        ),
        margin: const EdgeInsets.all(5),
      ),
    );
  }
}

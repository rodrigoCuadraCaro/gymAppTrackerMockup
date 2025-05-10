import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gym_crm/core/theme/colors/app_colors.dart';

class AppTextTheme {
  // Base Text Style
  static final TextStyle _baseTextStyle = GoogleFonts.robotoSlab(
    fontWeight: FontWeight.normal,
    color: AppColors.primaryGreyLight,
  );

  // Text Theme
  static TextTheme get textTheme {
    return TextTheme(
      displayLarge: _baseTextStyle.copyWith(
        fontSize: 57,
        fontWeight: FontWeight.w400,
      ),
      displayMedium: _baseTextStyle.copyWith(
        fontSize: 45,
        fontWeight: FontWeight.w400,
      ),
      displaySmall: _baseTextStyle.copyWith(
        fontSize: 36,
        fontWeight: FontWeight.w400,
      ),
      headlineLarge: _baseTextStyle.copyWith(
        fontSize: 32,
        fontWeight: FontWeight.w400,
      ),
      headlineMedium: _baseTextStyle.copyWith(
        fontSize: 28,
        fontWeight: FontWeight.w400,
      ),
      headlineSmall: _baseTextStyle.copyWith(
        fontSize: 24,
        fontWeight: FontWeight.w400,
      ),
      titleLarge: _baseTextStyle.copyWith(
        fontSize: 22,
        fontWeight: FontWeight.w500,
      ),
      titleMedium: _baseTextStyle.copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.15,
      ),
      titleSmall: _baseTextStyle.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.1,
      ),
      bodyLarge: _baseTextStyle.copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.5,
      ),
      bodyMedium: _baseTextStyle.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.25,
      ),
      bodySmall: _baseTextStyle.copyWith(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.4,
      ),
      labelLarge: _baseTextStyle.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.1,
      ),
      labelMedium: _baseTextStyle.copyWith(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.5,
      ),
      labelSmall: _baseTextStyle.copyWith(
        fontSize: 11,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.5,
      ),
    );
  }

  // Shortcuts for commonly used styles
  static TextStyle get headline => AppTextTheme.textTheme.headlineSmall!
      .copyWith(fontWeight: FontWeight.bold, fontSize: 30);
  static TextStyle get subhead => AppTextTheme.textTheme.titleMedium!.copyWith(
    color: AppColors.primaryGreyLight,
    fontSize: 25,
  );
  static TextStyle get button =>
      AppTextTheme.textTheme.labelLarge!.copyWith(fontWeight: FontWeight.w600);

  static TextStyle get caption => AppTextTheme.textTheme.bodySmall!.copyWith(
    color: AppColors.primaryGreyLight,
  );
}

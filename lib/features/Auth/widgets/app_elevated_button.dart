import 'package:flutter/material.dart';
import 'package:gym_crm/core/theme/colors/app_colors.dart';

enum AppButtonVariant { primary, secondary }

class AppButton extends StatelessWidget {
  final String? text;
  final Widget? child;
  final VoidCallback onPressed;
  final AppButtonVariant variant;
  final ButtonStyle? style;

  const AppButton({
    super.key,
    required this.onPressed,
    this.text,
    this.child,
    this.variant = AppButtonVariant.primary,
    this.style,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Default color scheme
    Color background;
    Color foreground;

    switch (variant) {
      case AppButtonVariant.primary:
        background = isDark ? AppColors.backgroundLight : AppColors.textBlack;
        foreground = isDark ? AppColors.textBlack : AppColors.backgroundLight;
        break;
      case AppButtonVariant.secondary:
        background = isDark ? AppColors.darkGray : AppColors.lightGray;
        foreground = isDark ? AppColors.backgroundLight : AppColors.textBlack;
        break;
    }

    final baseStyle = ElevatedButton.styleFrom(
      backgroundColor: background,
      foregroundColor: foreground,
      padding: const EdgeInsets.symmetric(vertical: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
      textStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
    );

    return text != null
        ? ElevatedButton(
          onPressed: onPressed,
          style: style?.merge(baseStyle) ?? baseStyle,
          child: Text(text ?? ''),
        )
        : ElevatedButton(
          onPressed: onPressed,
          style: style?.merge(baseStyle) ?? baseStyle,
          child: child ?? const SizedBox.shrink(),
        );
  }
}

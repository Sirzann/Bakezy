import 'package:flutter/material.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text_styles.dart';

enum ButtonVariant { primary, secondary, outline, destructive }

class CustomButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final bool isLoading;
  final bool isEnabled;
  final ButtonVariant variant;
  final double? width;
  final double? height;

  const CustomButton({
    super.key,
    required this.label,
    required this.onTap,
    this.isLoading = false,
    this.isEnabled = true,
    this.variant = ButtonVariant.primary,
    this.width,
    this.height = 56,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? double.infinity,
      height: height,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isEnabled && !isLoading ? onTap : null,
          borderRadius: BorderRadius.circular(18),
          child: Ink(
            decoration: BoxDecoration(
              gradient: _getGradient(),
              color: _getColor(),
              borderRadius: BorderRadius.circular(18),
              border: _getBorder(),
            ),
            child: Center(
              child: isLoading
                  ? SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(
                        color: _getTextColor(),
                        strokeWidth: 2,
                      ),
                    )
                  : Text(
                      label,
                      style: AppTextStyles.labelLarge.copyWith(
                        color: _getTextColor(),
                      ),
                    ),
            ),
          ),
        ),
      ),
    );
  }

  Gradient? _getGradient() {
    if (!isEnabled) return null;
    if (variant == ButtonVariant.primary) {
      return const LinearGradient(
        colors: [AppColors.darkBrown, AppColors.softBrown],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );
    }
    return null;
  }

  Color? _getColor() {
    if (!isEnabled) return AppColors.textLight.withOpacity(0.3);
    switch (variant) {
      case ButtonVariant.primary:
        return null; // Uses gradient
      case ButtonVariant.secondary:
        return AppColors.beige;
      case ButtonVariant.outline:
        return Colors.transparent;
      case ButtonVariant.destructive:
        return AppColors.terracotta;
    }
  }

  Border? _getBorder() {
    if (variant == ButtonVariant.outline) {
      return Border.all(
        color: isEnabled ? AppColors.darkBrown : AppColors.textLight.withOpacity(0.3),
        width: 1.5,
      );
    }
    return null;
  }

  Color _getTextColor() {
    if (!isEnabled) return AppColors.white;
    switch (variant) {
      case ButtonVariant.primary:
      case ButtonVariant.destructive:
        return AppColors.white;
      case ButtonVariant.secondary:
        return AppColors.darkBrown;
      case ButtonVariant.outline:
        return AppColors.darkBrown;
    }
  }
}

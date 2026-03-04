import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

enum AppButtonVariant { primary, secondary, success, warning, danger, outline, ghost }
enum AppButtonSize { small, medium, large }

class AppButton extends StatelessWidget {
  final String label;
  final AppButtonVariant variant;
  final AppButtonSize size;
  final IconData? icon;
  final bool iconTrailing;
  final bool isLoading;
  final bool disabled;
  final VoidCallback? onPressed;

  const AppButton({
    super.key,
    required this.label,
    this.variant = AppButtonVariant.primary,
    this.size = AppButtonSize.medium,
    this.icon,
    this.iconTrailing = false,
    this.isLoading = false,
    this.disabled = false,
    this.onPressed,
  });

  Color get _bg {
    switch (variant) {
      case AppButtonVariant.secondary:
        return AppColors.gray100;
      case AppButtonVariant.success:
        return AppColors.success;
      case AppButtonVariant.warning:
        return AppColors.warning;
      case AppButtonVariant.danger:
        return AppColors.danger;
      case AppButtonVariant.outline:
      case AppButtonVariant.ghost:
        return Colors.transparent;
      case AppButtonVariant.primary:
        return AppColors.primary;
    }
  }

  Color get _fg {
    switch (variant) {
      case AppButtonVariant.secondary:
        return AppColors.gray700;
      case AppButtonVariant.outline:
        return AppColors.primary;
      case AppButtonVariant.ghost:
        return AppColors.gray700;
      case AppButtonVariant.primary:
      case AppButtonVariant.success:
      case AppButtonVariant.warning:
      case AppButtonVariant.danger:
        return Colors.white;
    }
  }

  EdgeInsets get _padding {
    switch (size) {
      case AppButtonSize.small:
        return const EdgeInsets.symmetric(horizontal: 12, vertical: 7);
      case AppButtonSize.large:
        return const EdgeInsets.symmetric(horizontal: 24, vertical: 14);
      case AppButtonSize.medium:
        return const EdgeInsets.symmetric(horizontal: 18, vertical: 10);
    }
  }

  double get _fontSize {
    switch (size) {
      case AppButtonSize.small:
        return 12;
      case AppButtonSize.large:
        return 16;
      case AppButtonSize.medium:
        return 14;
    }
  }

  @override
  Widget build(BuildContext context) {
    final content = isLoading
        ? SizedBox(
            width: _fontSize,
            height: _fontSize,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(_fg),
            ),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null && !iconTrailing) ...[
                Icon(icon, size: _fontSize + 2, color: _fg),
                const SizedBox(width: 6),
              ],
              Text(
                label,
                style: TextStyle(
                  fontSize: _fontSize,
                  fontWeight: FontWeight.w600,
                  color: _fg,
                ),
              ),
              if (icon != null && iconTrailing) ...[
                const SizedBox(width: 6),
                Icon(icon, size: _fontSize + 2, color: _fg),
              ],
            ],
          );

    final isOutlineOrGhost =
        variant == AppButtonVariant.outline || variant == AppButtonVariant.ghost;

    if (isOutlineOrGhost) {
      return OutlinedButton(
        onPressed: (disabled || isLoading) ? null : onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: _fg,
          backgroundColor: Colors.transparent,
          side: variant == AppButtonVariant.outline
              ? const BorderSide(color: AppColors.primary)
              : BorderSide.none,
          padding: _padding,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        child: content,
      );
    }

    return ElevatedButton(
      onPressed: (disabled || isLoading) ? null : onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: _bg,
        foregroundColor: _fg,
        disabledBackgroundColor: AppColors.gray200,
        elevation: 0,
        padding: _padding,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      child: content,
    );
  }
}

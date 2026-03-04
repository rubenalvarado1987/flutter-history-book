import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

enum BadgeVariant { primary, success, warning, danger, info, neutral }
enum BadgeSize { small, medium, large }

class BadgeWidget extends StatelessWidget {
  final String label;
  final BadgeVariant variant;
  final BadgeSize size;
  final IconData? icon;
  final bool dot;

  const BadgeWidget({
    super.key,
    required this.label,
    this.variant = BadgeVariant.primary,
    this.size = BadgeSize.medium,
    this.icon,
    this.dot = false,
  });

  Color get _bgColor {
    switch (variant) {
      case BadgeVariant.success:
        return AppColors.successBg;
      case BadgeVariant.warning:
        return AppColors.warningBg;
      case BadgeVariant.danger:
        return AppColors.dangerBg;
      case BadgeVariant.info:
        return AppColors.infoBg;
      case BadgeVariant.neutral:
        return AppColors.gray100;
      case BadgeVariant.primary:
        return const Color(0xFFede9fe);
    }
  }

  Color get _textColor {
    switch (variant) {
      case BadgeVariant.success:
        return AppColors.success;
      case BadgeVariant.warning:
        return AppColors.warning;
      case BadgeVariant.danger:
        return AppColors.danger;
      case BadgeVariant.info:
        return AppColors.info;
      case BadgeVariant.neutral:
        return AppColors.gray600;
      case BadgeVariant.primary:
        return AppColors.primary;
    }
  }

  double get _fontSize {
    switch (size) {
      case BadgeSize.small:
        return 10;
      case BadgeSize.large:
        return 13;
      case BadgeSize.medium:
        return 11;
    }
  }

  EdgeInsets get _padding {
    switch (size) {
      case BadgeSize.small:
        return const EdgeInsets.symmetric(horizontal: 6, vertical: 2);
      case BadgeSize.large:
        return const EdgeInsets.symmetric(horizontal: 12, vertical: 5);
      case BadgeSize.medium:
        return const EdgeInsets.symmetric(horizontal: 8, vertical: 3);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: _padding,
      decoration: BoxDecoration(
        color: _bgColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (dot) ...[
            Container(
              width: 6,
              height: 6,
              decoration: BoxDecoration(
                color: _textColor,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 5),
          ],
          if (icon != null && !dot) ...[
            Icon(icon, size: _fontSize + 2, color: _textColor),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: TextStyle(
              fontSize: _fontSize,
              fontWeight: FontWeight.w600,
              color: _textColor,
            ),
          ),
        ],
      ),
    );
  }
}

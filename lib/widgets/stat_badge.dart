import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

enum StatBadgeVariant { primary, success, warning, danger }

class StatBadge extends StatelessWidget {
  final String label;
  final String number;
  final IconData icon;
  final StatBadgeVariant variant;
  final String? trend;
  final bool trendPositive;

  const StatBadge({
    super.key,
    required this.label,
    required this.number,
    required this.icon,
    this.variant = StatBadgeVariant.primary,
    this.trend,
    this.trendPositive = true,
  });

  Color get _color {
    switch (variant) {
      case StatBadgeVariant.success:
        return AppColors.success;
      case StatBadgeVariant.warning:
        return AppColors.warning;
      case StatBadgeVariant.danger:
        return AppColors.danger;
      case StatBadgeVariant.primary:
        return AppColors.primary;
    }
  }

  Color get _bgLight {
    switch (variant) {
      case StatBadgeVariant.success:
        return AppColors.successBg;
      case StatBadgeVariant.warning:
        return AppColors.warningBg;
      case StatBadgeVariant.danger:
        return AppColors.dangerBg;
      case StatBadgeVariant.primary:
        return const Color(0xFFede9fe);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.gray200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: _bgLight,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: _color, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  number,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: AppColors.gray900,
                  ),
                ),
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.gray500,
                  ),
                ),
              ],
            ),
          ),
          if (trend != null)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
              decoration: BoxDecoration(
                color: trendPositive ? AppColors.successBg : AppColors.dangerBg,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    trendPositive ? Icons.arrow_upward : Icons.arrow_downward,
                    size: 10,
                    color: trendPositive ? AppColors.success : AppColors.danger,
                  ),
                  const SizedBox(width: 2),
                  Text(
                    trend!,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: trendPositive ? AppColors.success : AppColors.danger,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

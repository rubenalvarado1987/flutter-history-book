import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

enum StatsCardVariant { primary, success, warning, danger }

class StatsCard extends StatelessWidget {
  final String title;
  final String value;
  final double changePercent;
  final bool isPositive;
  final IconData icon;
  final StatsCardVariant variant;

  const StatsCard({
    super.key,
    required this.title,
    required this.value,
    required this.changePercent,
    required this.isPositive,
    required this.icon,
    this.variant = StatsCardVariant.primary,
  });

  Color get _accentColor {
    switch (variant) {
      case StatsCardVariant.success:
        return AppColors.success;
      case StatsCardVariant.warning:
        return AppColors.warning;
      case StatsCardVariant.danger:
        return AppColors.danger;
      case StatsCardVariant.primary:
        return AppColors.primary;
    }
  }

  Color get _bgColor {
    switch (variant) {
      case StatsCardVariant.success:
        return AppColors.successBg;
      case StatsCardVariant.warning:
        return AppColors.warningBg;
      case StatsCardVariant.danger:
        return AppColors.dangerBg;
      case StatsCardVariant.primary:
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: AppColors.gray500,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Container(
                padding: const EdgeInsets.all(7),
                decoration: BoxDecoration(
                  color: _bgColor,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, size: 15, color: _accentColor),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            value,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: AppColors.gray900,
            ),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Icon(
                isPositive ? Icons.trending_up : Icons.trending_down,
                size: 13,
                color: isPositive ? AppColors.success : AppColors.danger,
              ),
              const SizedBox(width: 3),
              Text(
                '${isPositive ? '+' : ''}${changePercent.toStringAsFixed(1)}%',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: isPositive ? AppColors.success : AppColors.danger,
                ),
              ),
              const SizedBox(width: 3),
              const Flexible(
                child: Text(
                  'vs mes ant.',
                  style: TextStyle(
                    fontSize: 11,
                    color: AppColors.gray500,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

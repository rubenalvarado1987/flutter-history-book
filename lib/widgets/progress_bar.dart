import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

enum ProgressVariant { primary, success, warning, danger, info }
enum ProgressShape { rounded, flat, striped }

class ProgressBar extends StatelessWidget {
  final double percentage;
  final ProgressVariant variant;
  final ProgressShape shape;
  final bool showLabel;
  final String? label;
  final double height;

  const ProgressBar({
    super.key,
    required this.percentage,
    this.variant = ProgressVariant.primary,
    this.shape = ProgressShape.rounded,
    this.showLabel = true,
    this.label,
    this.height = 10,
  });

  Color get _color {
    switch (variant) {
      case ProgressVariant.success:
        return AppColors.success;
      case ProgressVariant.warning:
        return AppColors.warning;
      case ProgressVariant.danger:
        return AppColors.danger;
      case ProgressVariant.info:
        return AppColors.info;
      case ProgressVariant.primary:
        return AppColors.primary;
    }
  }

  @override
  Widget build(BuildContext context) {
    final clampedPercent = percentage.clamp(0.0, 100.0);
    final radius = shape == ProgressShape.flat ? 0.0 : height / 2;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (showLabel)
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (label != null)
                  Text(
                    label!,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: AppColors.gray700,
                    ),
                  ),
                Text(
                  '${clampedPercent.toInt()}%',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.gray600,
                  ),
                ),
              ],
            ),
          ),
        Container(
          height: height,
          decoration: BoxDecoration(
            color: AppColors.gray100,
            borderRadius: BorderRadius.circular(radius),
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              return Stack(
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 600),
                    curve: Curves.easeOut,
                    width: constraints.maxWidth * clampedPercent / 100,
                    height: height,
                    decoration: BoxDecoration(
                      color: _color,
                      borderRadius: BorderRadius.circular(radius),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}

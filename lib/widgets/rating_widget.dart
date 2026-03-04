import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class RatingWidget extends StatefulWidget {
  final double value;
  final int max;
  final bool interactive;
  final double size;
  final Color? activeColor;
  final ValueChanged<double>? onChanged;
  final int? totalReviews;

  const RatingWidget({
    super.key,
    this.value = 0,
    this.max = 5,
    this.interactive = false,
    this.size = 20,
    this.activeColor,
    this.onChanged,
    this.totalReviews,
  });

  @override
  State<RatingWidget> createState() => _RatingWidgetState();
}

class _RatingWidgetState extends State<RatingWidget> {
  late double _currentValue;

  @override
  void initState() {
    super.initState();
    _currentValue = widget.value;
  }

  @override
  Widget build(BuildContext context) {
    final starColor = widget.activeColor ?? const Color(0xFFf59e0b);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(widget.max, (index) {
            final isFullStar = index < _currentValue.floor();
            final isHalfStar = !isFullStar &&
                index < _currentValue &&
                _currentValue - index > 0;

            Widget star;
            if (isFullStar) {
              star = Icon(Icons.star_rounded, color: starColor, size: widget.size);
            } else if (isHalfStar) {
              star = Icon(Icons.star_half_rounded, color: starColor, size: widget.size);
            } else {
              star = Icon(Icons.star_outline_rounded, color: AppColors.gray300, size: widget.size);
            }

            if (widget.interactive) {
              return GestureDetector(
                onTap: () {
                  setState(() => _currentValue = (index + 1).toDouble());
                  widget.onChanged?.call(_currentValue);
                },
                child: star,
              );
            }
            return star;
          }),
        ),
        const SizedBox(width: 6),
        Text(
          _currentValue.toStringAsFixed(1),
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: AppColors.gray800,
          ),
        ),
        if (widget.totalReviews != null) ...[
          const SizedBox(width: 4),
          Text(
            '(${widget.totalReviews})',
            style: const TextStyle(fontSize: 12, color: AppColors.gray500),
          ),
        ],
      ],
    );
  }
}

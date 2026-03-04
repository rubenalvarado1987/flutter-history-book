import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

enum AlertSeverity { success, warning, danger, info }

class AlertBanner extends StatefulWidget {
  final String title;
  final String message;
  final AlertSeverity severity;
  final bool dismissible;
  final VoidCallback? onAction;
  final String? actionLabel;

  const AlertBanner({
    super.key,
    required this.title,
    required this.message,
    this.severity = AlertSeverity.info,
    this.dismissible = true,
    this.onAction,
    this.actionLabel,
  });

  @override
  State<AlertBanner> createState() => _AlertBannerState();
}

class _AlertBannerState extends State<AlertBanner> {
  bool _visible = true;

  IconData get _icon {
    switch (widget.severity) {
      case AlertSeverity.success:
        return Icons.check_circle_outline;
      case AlertSeverity.warning:
        return Icons.warning_amber_outlined;
      case AlertSeverity.danger:
        return Icons.error_outline;
      case AlertSeverity.info:
        return Icons.info_outline;
    }
  }

  Color get _color {
    switch (widget.severity) {
      case AlertSeverity.success:
        return AppColors.success;
      case AlertSeverity.warning:
        return AppColors.warning;
      case AlertSeverity.danger:
        return AppColors.danger;
      case AlertSeverity.info:
        return AppColors.info;
    }
  }

  Color get _bgColor {
    switch (widget.severity) {
      case AlertSeverity.success:
        return AppColors.successBg;
      case AlertSeverity.warning:
        return AppColors.warningBg;
      case AlertSeverity.danger:
        return AppColors.dangerBg;
      case AlertSeverity.info:
        return AppColors.infoBg;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_visible) return const SizedBox.shrink();

    return AnimatedOpacity(
      opacity: _visible ? 1.0 : 0.0,
      duration: const Duration(milliseconds: 300),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: _bgColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: _color.withOpacity(0.3)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(_icon, size: 20, color: _color),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.title,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: _color,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    widget.message,
                    style: const TextStyle(fontSize: 13, color: AppColors.gray700),
                  ),
                  if (widget.actionLabel != null) ...[
                    const SizedBox(height: 8),
                    GestureDetector(
                      onTap: widget.onAction,
                      child: Text(
                        widget.actionLabel!,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: _color,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            if (widget.dismissible)
              GestureDetector(
                onTap: () => setState(() => _visible = false),
                child: Icon(Icons.close, size: 18, color: _color.withOpacity(0.7)),
              ),
          ],
        ),
      ),
    );
  }
}

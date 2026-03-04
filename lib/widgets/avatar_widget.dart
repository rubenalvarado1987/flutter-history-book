import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

enum AvatarSize { xs, small, medium, large, xl }
enum AvatarStyle { initials, icon, image }

class AvatarWidget extends StatelessWidget {
  final AvatarSize size;
  final AvatarStyle style;
  final String? initials;
  final IconData? icon;
  final String? imageUrl;
  final Color backgroundColor;
  final bool showBorder;
  final Color? statusColor;

  const AvatarWidget({
    super.key,
    this.size = AvatarSize.medium,
    this.style = AvatarStyle.initials,
    this.initials,
    this.icon,
    this.imageUrl,
    this.backgroundColor = AppColors.primary,
    this.showBorder = false,
    this.statusColor,
  });

  double get _radius {
    switch (size) {
      case AvatarSize.xs:
        return 14;
      case AvatarSize.small:
        return 18;
      case AvatarSize.large:
        return 28;
      case AvatarSize.xl:
        return 36;
      case AvatarSize.medium:
        return 22;
    }
  }

  double get _fontSize {
    switch (size) {
      case AvatarSize.xs:
        return 10;
      case AvatarSize.small:
        return 12;
      case AvatarSize.large:
        return 16;
      case AvatarSize.xl:
        return 20;
      case AvatarSize.medium:
        return 14;
    }
  }

  @override
  Widget build(BuildContext context) {
    Widget avatar;
    if (style == AvatarStyle.image && imageUrl != null) {
      avatar = CircleAvatar(
        radius: _radius,
        backgroundImage: NetworkImage(imageUrl!),
        backgroundColor: backgroundColor,
      );
    } else if (style == AvatarStyle.icon) {
      avatar = CircleAvatar(
        radius: _radius,
        backgroundColor: backgroundColor,
        child: Icon(icon ?? Icons.person, color: Colors.white, size: _fontSize + 4),
      );
    } else {
      avatar = CircleAvatar(
        radius: _radius,
        backgroundColor: backgroundColor,
        child: Text(
          initials ?? '?',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w700,
            fontSize: _fontSize,
          ),
        ),
      );
    }

    if (!showBorder && statusColor == null) return avatar;

    return Stack(
      children: [
        if (showBorder)
          Container(
            width: _radius * 2 + 4,
            height: _radius * 2 + 4,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.primary, width: 2),
            ),
            child: Center(child: avatar),
          )
        else
          avatar,
        if (statusColor != null)
          Positioned(
            right: 0,
            bottom: 0,
            child: Container(
              width: _radius * 0.45,
              height: _radius * 0.45,
              decoration: BoxDecoration(
                color: statusColor,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.white, width: 1.5),
              ),
            ),
          ),
      ],
    );
  }
}

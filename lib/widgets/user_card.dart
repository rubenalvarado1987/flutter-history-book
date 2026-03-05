import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

enum UserCardVariant { default_, compact, detailed }

class UserCard extends StatelessWidget {
  final String name;
  final String role;
  final String? email;
  final String? location;
  final String initials;
  final Color avatarColor;
  final String status;
  final int? followers;
  final int? following;
  final int? posts;
  final UserCardVariant variant;

  const UserCard({
    super.key,
    required this.name,
    required this.role,
    this.email,
    this.location,
    required this.initials,
    this.avatarColor = AppColors.primary,
    this.status = 'active',
    this.followers,
    this.following,
    this.posts,
    this.variant = UserCardVariant.default_,
  });

  Color get _statusColor {
    switch (status.toLowerCase()) {
      case 'active':
        return AppColors.success;
      case 'away':
        return AppColors.warning;
      case 'inactive':
      default:
        return AppColors.gray400;
    }
  }

  String get _statusLabel {
    switch (status.toLowerCase()) {
      case 'active':
        return 'Activo';
      case 'away':
        return 'Ausente';
      default:
        return 'Inactivo';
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
        children: [
          // Avatar + status
          Stack(
            children: [
              CircleAvatar(
                radius: variant == UserCardVariant.compact ? 22 : 28,
                backgroundColor: avatarColor,
                child: Text(
                  initials,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: variant == UserCardVariant.compact ? 13 : 15,
                  ),
                ),
              ),
              Positioned(
                right: 0,
                bottom: 0,
                child: Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: _statusColor,
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.white, width: 2),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            name,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColors.gray900,
            ),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 2),
          Text(
            role,
            style: const TextStyle(fontSize: 12, color: AppColors.gray500),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
            decoration: BoxDecoration(
              color: _statusColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              _statusLabel,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: _statusColor,
              ),
            ),
          ),
          if (email != null || location != null) ...[
            const SizedBox(height: 10),
            const Divider(color: AppColors.gray100),
            const SizedBox(height: 6),
            if (email != null)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.email_outlined, size: 13, color: AppColors.gray400),
                  const SizedBox(width: 4),
                  Flexible(
                    child: Text(
                      email!,
                      style: const TextStyle(fontSize: 12, color: AppColors.gray500),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            if (location != null) ...[
              const SizedBox(height: 4),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.location_on_outlined, size: 13, color: AppColors.gray400),
                  const SizedBox(width: 4),
                  Flexible(
                    child: Text(
                      location!,
                      style: const TextStyle(fontSize: 12, color: AppColors.gray500),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ],
          ],
          if (followers != null) ...[
            const SizedBox(height: 10),
            const Divider(color: AppColors.gray100),
            const SizedBox(height: 6),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStat('Seguidores', followers!),
                _buildStat('Siguiendo', following ?? 0),
                _buildStat('Posts', posts ?? 0),
              ],
            ),
          ],
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.gray700,
                    side: const BorderSide(color: AppColors.gray300),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 7),
                  ),
                  child: const Text('Mensaje', style: TextStyle(fontSize: 12)),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 7),
                  ),
                  child: const Text('Seguir', style: TextStyle(fontSize: 12)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStat(String label, int value) {
    return Column(
      children: [
        Text(
          value > 999 ? '${(value / 1000).toStringAsFixed(1)}k' : value.toString(),
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: AppColors.gray900,
          ),
        ),
        Text(
          label,
          style: const TextStyle(fontSize: 11, color: AppColors.gray500),
        ),
      ],
    );
  }
}

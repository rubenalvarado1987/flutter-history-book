import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class FeatureCardMeta {
  final IconData icon;
  final String label;
  const FeatureCardMeta({required this.icon, required this.label});
}

class FeatureCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String description;
  final List<FeatureCardMeta> meta;
  final VoidCallback? onTap;

  const FeatureCard({
    super.key,
    required this.icon,
    this.iconColor = AppColors.primary,
    required this.title,
    required this.description,
    this.meta = const [],
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.gray200),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: iconColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: iconColor, size: 22),
            ),
            const SizedBox(height: 14),
            Text(
              title,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: AppColors.gray900,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              description,
              style: const TextStyle(fontSize: 13, color: AppColors.gray500, height: 1.5),
            ),
            if (meta.isNotEmpty) ...[
              const SizedBox(height: 14),
              const Divider(color: AppColors.gray100),
              const SizedBox(height: 10),
              Wrap(
                spacing: 12,
                runSpacing: 6,
                children: meta.map((m) {
                  return Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(m.icon, size: 13, color: AppColors.gray400),
                      const SizedBox(width: 4),
                      Text(
                        m.label,
                        style: const TextStyle(fontSize: 12, color: AppColors.gray500),
                      ),
                    ],
                  );
                }).toList(),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

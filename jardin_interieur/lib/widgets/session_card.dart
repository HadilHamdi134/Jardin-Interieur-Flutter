import 'package:flutter/material.dart';

import '../theme/app_text_styles.dart';

/// Petite carte pastel « Continuer ton parcours » : pastille d'icône, titre, durée.
class SessionCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback? onTap;
  final double width;

  const SessionCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    this.onTap,
    this.width = 118,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: Material(
        color: color,
        borderRadius: BorderRadius.circular(20),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.55),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, size: 20),
                ),
                const SizedBox(height: 22),
                Text(title, style: AppText.sans(13, weight: FontWeight.w600, height: 1.3)),
                const SizedBox(height: 4),
                Text(subtitle, style: AppText.sans(12)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

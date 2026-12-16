import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

/// Onglet pas encore refait : sera remplacé par son écran à l'étape suivante.
class TabPlaceholder extends StatelessWidget {
  final String title;
  const TabPlaceholder({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(title, style: AppText.serif(30)),
              const SizedBox(height: 8),
              Text('Bientôt disponible',
                  style: AppText.sans(14, color: AppColors.muted)),
            ],
          ),
        ),
      ),
    );
  }
}

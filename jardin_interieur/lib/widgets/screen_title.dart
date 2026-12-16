import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import 'circle_icon_button.dart';

/// En-tête des écrans « journal » : retour facultatif + titre en majuscules espacées.
class ScreenTitle extends StatelessWidget {
  final String label;
  final bool showBack;
  final Widget? trailing;

  /// Couleur du texte (blanc sur un fond sombre, comme la boîte à tempêtes).
  final Color color;

  const ScreenTitle({
    super.key,
    required this.label,
    this.showBack = false,
    this.trailing,
    this.color = AppColors.forest,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
      child: Row(
        children: [
          SizedBox(
            width: 48,
            child: showBack
                ? CircleIconButton(
                    icon: Icons.chevron_left,
                    tooltip: 'Retour',
                    background: Colors.white.withValues(alpha: 0.6),
                    onPressed: () => Navigator.of(context).maybePop(),
                  )
                : null,
          ),
          Expanded(
            child: Text(
              label.toUpperCase(),
              textAlign: TextAlign.center,
              style: AppText.sans(
                14,
                weight: FontWeight.w600,
                color: color,
                letterSpacing: 1.6,
              ),
            ),
          ),
          SizedBox(width: 48, child: trailing),
        ],
      ),
    );
  }
}

/// Fond vert sauge pleine page des écrans « journal » (maquette 2).
class GreenPage extends StatelessWidget {
  final Widget child;
  const GreenPage({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.journalBg,
      child: SafeArea(bottom: false, child: child),
    );
  }
}

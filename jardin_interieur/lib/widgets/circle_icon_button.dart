import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Bouton rond à icône fine (retour, favori, cloche, « … »).
/// La zone tactile fait 48 px même si le rond visible est plus petit.
class CircleIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPressed;
  final String tooltip;
  final Color background;
  final Color? borderColor;

  const CircleIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    required this.tooltip,
    this.background = Colors.white,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: InkResponse(
        onTap: onPressed,
        radius: 26,
        child: SizedBox(
          width: 48,
          height: 48,
          child: Center(
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: background,
                shape: BoxShape.circle,
                border: borderColor == null ? null : Border.all(color: borderColor!),
              ),
              child: Icon(icon, size: 20, color: AppColors.ink),
            ),
          ),
        ),
      ),
    );
  }
}

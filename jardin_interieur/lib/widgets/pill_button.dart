import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

/// Bouton en forme de pilule : vert foncé (par défaut) ou blanc (`light`).
class PillButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final IconData? leadingIcon;
  final IconData? trailingIcon;

  /// Pastille blanche à droite contenant une icône (style « Play Session »).
  final IconData? trailingBadge;
  final bool light;
  final bool expand;
  final double height;

  const PillButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.leadingIcon,
    this.trailingIcon,
    this.trailingBadge,
    this.light = false,
    this.expand = true,
    this.height = 56,
  });

  @override
  Widget build(BuildContext context) {
    final bg = light ? Colors.white : AppColors.forest;
    final fg = light ? AppColors.forest : Colors.white;
    final fontSize = height < 48 ? 13.0 : 15.0;

    final text = Text(
      label,
      style: AppText.sans(fontSize, weight: FontWeight.w600, color: fg),
    );

    final children = <Widget>[
      if (leadingIcon != null) ...[
        Icon(leadingIcon, size: 18, color: fg),
        const SizedBox(width: 6),
      ],
      Flexible(child: text),
      if (trailingIcon != null) ...[
        const SizedBox(width: 10),
        Icon(trailingIcon, size: 20, color: fg),
      ],
    ];

    Widget content;
    if (trailingBadge != null) {
      // Texte à gauche, pastille ronde à droite
      content = Row(
        children: [
          const SizedBox(width: 8),
          Expanded(child: Center(child: text)),
          Container(
            width: 36,
            height: 36,
            decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
            child: Icon(trailingBadge, size: 20, color: AppColors.forest),
          ),
        ],
      );
    } else {
      content = Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: children,
      );
    }

    final button = Material(
      color: bg,
      shape: const StadiumBorder(),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onPressed,
        child: SizedBox(
          height: height,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: trailingBadge != null ? 10 : (height < 48 ? 18 : 24),
            ),
            child: content,
          ),
        ),
      ),
    );

    return expand ? SizedBox(width: double.infinity, child: button) : button;
  }
}

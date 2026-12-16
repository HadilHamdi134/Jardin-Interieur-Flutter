import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Sur grand écran (Edge, ordinateur), centre l'app dans une colonne de
/// largeur « téléphone ». Sur mobile, ne change rien.
class PhoneFrame extends StatelessWidget {
  final Widget child;
  static const double maxWidth = 430;

  const PhoneFrame({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth <= maxWidth + 40) return child;
        return ColoredBox(
          color: AppColors.creamDeep,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: maxWidth),
              child: ClipRect(
                child: DecoratedBox(
                  decoration: const BoxDecoration(
                    color: AppColors.cream,
                    border: Border.symmetric(
                      vertical: BorderSide(color: AppColors.line),
                    ),
                  ),
                  child: child,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

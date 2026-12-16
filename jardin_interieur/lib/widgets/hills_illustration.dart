import 'package:flutter/material.dart';

import 'hills_painter.dart';

/// Illustration de collines et de soleil, en cercle ou en rectangle arrondi.
/// Elle prend la taille que lui donne son parent.
class HillsIllustration extends StatelessWidget {
  final HillsTone tone;
  final bool circle;
  final BorderRadius borderRadius;
  final Offset sun;
  final double sunRadius;
  final bool showSun;
  final Widget? child;

  const HillsIllustration({
    super.key,
    this.tone = HillsTone.deep,
    this.circle = false,
    this.borderRadius = BorderRadius.zero,
    this.sun = const Offset(0.68, 0.34),
    this.sunRadius = 0.11,
    this.showSun = true,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    final paint = CustomPaint(
      painter: HillsPainter(
        tone: tone,
        sun: sun,
        sunRadius: sunRadius,
        showSun: showSun,
      ),
      child: child ?? const SizedBox.expand(),
    );
    // Purement décoratif : ignoré par les lecteurs d'écran.
    return ExcludeSemantics(
      child: circle
          ? ClipOval(child: paint)
          : ClipRRect(borderRadius: borderRadius, child: paint),
    );
  }
}

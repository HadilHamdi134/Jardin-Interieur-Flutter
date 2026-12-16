import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Dessine une branche de feuilles vert foncé (illustration de l'onboarding).
class LeafBranchPainter extends CustomPainter {
  final Color color;

  const LeafBranchPainter({this.color = AppColors.forest});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Tige : courbe de Bézier du bas vers le haut, légèrement penchée.
    final p0 = Offset(w * 0.22, h);
    final p1 = Offset(w * 0.30, h * 0.45);
    final p2 = Offset(w * 0.78, h * 0.02);

    Offset at(double t) {
      final u = 1 - t;
      return p0 * (u * u) + p1 * (2 * u * t) + p2 * (t * t);
    }

    double angleAt(double t) {
      final u = 1 - t;
      final d = (p1 - p0) * (2 * u) + (p2 - p1) * (2 * t);
      return math.atan2(d.dy, d.dx);
    }

    final stem = Path()..moveTo(p0.dx, p0.dy);
    stem.quadraticBezierTo(p1.dx, p1.dy, p2.dx, p2.dy);
    canvas.drawPath(
      stem,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = math.max(1.5, w * 0.012)
        ..strokeCap = StrokeCap.round,
    );

    // Feuilles alternées de chaque côté, de plus en plus petites vers la pointe.
    const pairs = 7;
    for (var i = 0; i < pairs; i++) {
      final t = 0.18 + i * (0.72 / pairs);
      final base = at(t);
      final a = angleAt(t);
      final len = w * (0.34 - i * 0.032);
      final side = i.isEven ? 1.0 : -1.0;
      _leaf(canvas, base, a - side * 0.85, len, color.withValues(alpha: 0.95));
      if (i > 0) {
        _leaf(canvas, base, a + side * 0.85, len * 0.85, color.withValues(alpha: 0.85));
      }
    }
    // Feuille de pointe
    _leaf(canvas, p2, angleAt(1), w * 0.2, color);
  }

  void _leaf(Canvas canvas, Offset origin, double angle, double length, Color c) {
    final width = length * 0.34;
    canvas.save();
    canvas.translate(origin.dx, origin.dy);
    canvas.rotate(angle);
    final leaf = Path()
      ..moveTo(0, 0)
      ..quadraticBezierTo(length * 0.5, -width * 1.2, length, 0)
      ..quadraticBezierTo(length * 0.5, width * 1.2, 0, 0);
    canvas.drawPath(leaf, Paint()..color = c);
    // Nervure centrale très discrète
    canvas.drawLine(
      Offset.zero,
      Offset(length * 0.9, 0),
      Paint()
        ..color = Colors.white.withValues(alpha: 0.18)
        ..strokeWidth = 0.8,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(LeafBranchPainter old) => old.color != color;
}

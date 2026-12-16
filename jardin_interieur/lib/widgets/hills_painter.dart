import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Deux ambiances pour les collines : très claire (onboarding) ou plus profonde
/// (bannières et lecteur).
enum HillsTone { soft, deep }

class _Palette {
  final List<Color> sky;
  final Color sun;
  final List<Color> hills; // du plus lointain au plus proche

  const _Palette(this.sky, this.sun, this.hills);
}

const _palettes = {
  HillsTone.soft: _Palette(
    [Color(0xFFEAEFE4), Color(0xFFDDE5D6)],
    Color(0xFFF2E8D4),
    [Color(0xFFD3DCCC), Color(0xFFC3CFBC), Color(0xFFB2C0AB)],
  ),
  HillsTone.deep: _Palette(
    [Color(0xFFD5DDCD), Color(0xFFE9E8DA)],
    Color(0xFFF1E4C9),
    [Color(0xFFBAC6B3), Color(0xFFA2B19C), Color(0xFF8A9C85)],
  ),
};

/// Dessine un ciel doux, un soleil pâle et trois collines superposées.
class HillsPainter extends CustomPainter {
  final HillsTone tone;

  /// Position du soleil en fraction de la largeur / hauteur.
  final Offset sun;

  /// Rayon du soleil en fraction de la plus petite dimension.
  final double sunRadius;
  final bool showSun;

  const HillsPainter({
    this.tone = HillsTone.deep,
    this.sun = const Offset(0.68, 0.34),
    this.sunRadius = 0.11,
    this.showSun = true,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final p = _palettes[tone]!;
    final rect = Offset.zero & size;

    // Ciel
    canvas.drawRect(
      rect,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: p.sky,
        ).createShader(rect),
    );

    // Soleil et son halo
    if (showSun) {
      final c = Offset(size.width * sun.dx, size.height * sun.dy);
      final r = math.min(size.width, size.height) * sunRadius;
      canvas.drawCircle(
        c,
        r * 2.2,
        Paint()
          ..shader = RadialGradient(colors: [
            p.sun.withValues(alpha: 0.55),
            p.sun.withValues(alpha: 0),
          ]).createShader(Rect.fromCircle(center: c, radius: r * 2.2)),
      );
      canvas.drawCircle(c, r, Paint()..color = p.sun);
    }

    // Collines (de la plus lointaine à la plus proche)
    _hill(canvas, size, color: p.hills[0], base: 0.50, amp: 0.07, phase: 0.10, mist: p.sky.last);
    _hill(canvas, size, color: p.hills[1], base: 0.64, amp: 0.08, phase: 0.55, mist: p.sky.last);
    _hill(canvas, size, color: p.hills[2], base: 0.80, amp: 0.07, phase: 0.90, mist: p.sky.last);
  }

  void _hill(
    Canvas canvas,
    Size size, {
    required Color color,
    required double base,
    required double amp,
    required double phase,
    required Color mist,
  }) {
    final w = size.width;
    final h = size.height;
    final path = Path()..moveTo(0, h);
    const steps = 40;
    for (var i = 0; i <= steps; i++) {
      final t = i / steps;
      final y = h * base +
          h * amp * math.sin(2 * math.pi * (t * 0.9 + phase)) +
          h * amp * 0.35 * math.sin(2 * math.pi * (t * 1.9 + phase * 2));
      path.lineTo(w * t, y);
    }
    path
      ..lineTo(w, h)
      ..close();

    final top = h * (base - amp * 1.4);
    canvas.drawPath(
      path,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color.lerp(color, mist, 0.35)!, color],
        ).createShader(Rect.fromLTWH(0, top, w, h - top)),
    );
  }

  @override
  bool shouldRepaint(HillsPainter old) =>
      old.tone != tone ||
      old.sun != sun ||
      old.sunRadius != sunRadius ||
      old.showSun != showSun;
}

/// Bandes de collines pleine largeur, posées sous l'illustration de l'onboarding.
class WavesPainter extends CustomPainter {
  const WavesPainter();

  @override
  void paint(Canvas canvas, Size size) {
    void wave(Color color, double base, double amp, double phase) {
      final path = Path()..moveTo(0, size.height);
      for (var i = 0; i <= 40; i++) {
        final t = i / 40;
        path.lineTo(
          size.width * t,
          size.height * base + size.height * amp * math.sin(2 * math.pi * (t * 0.8 + phase)),
        );
      }
      path
        ..lineTo(size.width, size.height)
        ..close();
      canvas.drawPath(path, Paint()..color = color);
    }

    wave(const Color(0xFFD3DCCC), 0.45, 0.22, 0.05);
    wave(const Color(0xFFC1CDBA), 0.68, 0.18, 0.45);
    // Dernière vague de la couleur du fond : les collines se fondent dans la page.
    wave(AppColors.cream, 0.80, 0.07, 0.85);
  }

  @override
  bool shouldRepaint(WavesPainter old) => false;
}

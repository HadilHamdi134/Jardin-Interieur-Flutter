import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../widgets/hills_illustration.dart';
import '../widgets/hills_painter.dart';
import '../widgets/leaf_painter.dart';
import '../widgets/pill_button.dart';
import 'main_shell.dart';

/// Écran 1 : onboarding. Grande illustration, nom de l'app, slogan, bouton.
class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  void _start(BuildContext context) {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 500),
        pageBuilder: (_, __, ___) => const MainShell(),
        transitionsBuilder: (_, animation, __, child) =>
            FadeTransition(opacity: animation, child: child),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, c) {
            // Petit écran ou paysage : l'illustration a une hauteur fixe et la page défile.
            final compact = c.maxHeight < 620;
            final illustration = _Illustration(height: compact ? 300 : null);
            final content = _Content(onStart: () => _start(context));

            if (compact) {
              return SingleChildScrollView(
                child: Column(children: [illustration, content]),
              );
            }
            return Column(children: [Expanded(child: illustration), content]);
          },
        ),
      ),
    );
  }
}

class _Illustration extends StatelessWidget {
  final double? height;
  const _Illustration({this.height});

  @override
  Widget build(BuildContext context) {
    final child = LayoutBuilder(
      builder: (context, c) {
        final h = c.maxHeight;
        final circle = (c.maxWidth * 0.78).clamp(0.0, h * 0.92);
        final top = (h - circle) * 0.12 + 8;
        return Stack(
          children: [
            // Vagues pleine largeur sous le cercle
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: h * 0.36,
              child: const ExcludeSemantics(
                child: CustomPaint(painter: WavesPainter()),
              ),
            ),
            // Cercle d'illustration
            Positioned(
              top: top,
              left: (c.maxWidth - circle) / 2 - c.maxWidth * 0.02,
              width: circle,
              height: circle,
              child: Stack(
                children: [
                  HillsIllustration(
                    tone: HillsTone.soft,
                    circle: true,
                    showSun: false,
                    child: Stack(
                      children: [
                        Positioned(
                          left: circle * 0.16,
                          right: circle * 0.12,
                          top: circle * 0.14,
                          bottom: 0,
                          child: const ExcludeSemantics(
                            child: CustomPaint(painter: LeafBranchPainter()),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            // Petit soleil pâle, hors du cercle
            Positioned(
              top: top - 2,
              right: c.maxWidth * 0.07,
              child: Container(
                width: c.maxWidth * 0.1,
                height: c.maxWidth * 0.1,
                decoration: const BoxDecoration(
                  color: AppColors.sun,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ],
        );
      },
    );

    return height == null ? child : SizedBox(height: height, child: child);
  }
}

class _Content extends StatelessWidget {
  final VoidCallback onStart;
  const _Content({required this.onStart});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 4, 24, 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Petit logo : cercle fin + feuille
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.forest, width: 1.2),
            ),
            child: const Icon(Icons.spa_outlined, size: 16, color: AppColors.forest),
          ),
          const SizedBox(height: 10),
          Text(
            appName,
            textAlign: TextAlign.center,
            style: AppText.serif(32, letterSpacing: 1.2),
          ),
          const SizedBox(height: 10),
          Text(
            'VIVRE EN PLEINE CONSCIENCE, SIMPLEMENT.',
            textAlign: TextAlign.center,
            style: AppText.label(size: 10.5),
          ),
          const SizedBox(height: 18),
          Text(
            'Méditations guidées, routines apaisantes et outils pour te sentir au mieux, chaque jour.',
            textAlign: TextAlign.center,
            style: AppText.sans(13, color: AppColors.muted, height: 1.55),
          ),
          const SizedBox(height: 18),
          const _PageDots(count: 3, current: 0),
          const SizedBox(height: 22),
          PillButton(
            label: 'Commencer le voyage',
            trailingIcon: Icons.arrow_forward,
            onPressed: onStart,
          ),
        ],
      ),
    );
  }
}

class _PageDots extends StatelessWidget {
  final int count;
  final int current;
  const _PageDots({required this.count, required this.current});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (var i = 0; i < count; i++)
          Container(
            width: 6,
            height: 6,
            margin: const EdgeInsets.symmetric(horizontal: 4),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: i == current ? AppColors.forest : AppColors.line,
            ),
          ),
      ],
    );
  }
}

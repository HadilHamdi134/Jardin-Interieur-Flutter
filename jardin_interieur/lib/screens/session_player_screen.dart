import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../widgets/circle_icon_button.dart';
import '../widgets/hills_illustration.dart';
import '../widgets/pill_button.dart';
import 'breathing_screen.dart';

/// Écran 4 : lecteur de séance. Le bouton « play » ouvre l'exercice de
/// respiration réel de l'app.
class SessionPlayerScreen extends StatelessWidget {
  const SessionPlayerScreen({super.key});

  void _play(BuildContext context) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => const BreathingScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CircleIconButton(
                    icon: Icons.chevron_left,
                    tooltip: 'Retour',
                    onPressed: () => Navigator.of(context).maybePop(),
                  ),
                  CircleIconButton(
                    icon: Icons.more_horiz,
                    tooltip: 'Plus d\'options',
                    onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Tout reste sur ton téléphone, même hors ligne 🌿')),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: LayoutBuilder(
                builder: (context, c) => SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minHeight: c.maxHeight),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _PlayCircle(
                          size: (c.maxWidth * 0.62).clamp(160.0, 250.0),
                          onTap: () => _play(context),
                        ),
                        const SizedBox(height: 26),
                        Text(
                          sessionTitle,
                          textAlign: TextAlign.center,
                          style: AppText.serif(32, height: 1.1),
                        ),
                        const SizedBox(height: 12),
                        Text(sessionMeta.toUpperCase(), style: AppText.label(size: 10.5)),
                        const SizedBox(height: 14),
                        Text(
                          sessionDescription,
                          textAlign: TextAlign.center,
                          style: AppText.sans(13, color: AppColors.muted, height: 1.55),
                        ),
                        const SizedBox(height: 22),
                        Text('À quoi s\'attendre',
                            style: AppText.sans(14, weight: FontWeight.w600)),
                        const SizedBox(height: 14),
                        Row(
                          children: [
                            for (final e in sessionExpectations)
                              Expanded(child: _Expectation(item: e)),
                          ],
                        ),
                        const SizedBox(height: 16),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 8),
              child: Column(
                children: [
                  PillButton(
                    label: 'Lancer la séance',
                    trailingBadge: Icons.play_arrow,
                    onPressed: () => _play(context),
                  ),
                  TextButton.icon(
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.muted,
                      minimumSize: const Size(48, 48),
                    ),
                    onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Déjà disponible hors ligne sur ton téléphone 🌿')),
                    ),
                    icon: const Icon(Icons.file_download_outlined, size: 18),
                    label: Text('Télécharger', style: AppText.sans(12.5, color: AppColors.muted)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PlayCircle extends StatelessWidget {
  final double size;
  final VoidCallback onTap;
  const _PlayCircle({required this.size, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          const Positioned.fill(
            child: HillsIllustration(circle: true, sun: Offset(0.66, 0.3), sunRadius: 0.1),
          ),
          Semantics(
            button: true,
            label: 'Lancer la séance',
            child: Material(
              color: Colors.white,
              shape: const CircleBorder(),
              elevation: 0,
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: onTap,
                child: const SizedBox(
                  width: 68,
                  height: 68,
                  child: Icon(Icons.play_arrow_rounded, size: 36, color: AppColors.forest),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Expectation extends StatelessWidget {
  final Expectation item;
  const _Expectation({required this.item});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            color: AppColors.sage.withValues(alpha: 0.7),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(item.icon, size: 22, color: AppColors.forest),
        ),
        const SizedBox(height: 8),
        Text(
          item.label,
          textAlign: TextAlign.center,
          style: AppText.sans(11.5, color: AppColors.muted, height: 1.3),
        ),
      ],
    );
  }
}

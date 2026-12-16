import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../widgets/hills_illustration.dart';
import '../widgets/soft_card.dart';
import 'breathing_screen.dart';
import 'garden_screen.dart';
import 'habits_screen.dart';
import 'new_entry_screen.dart';
import 'personality_screen.dart';
import 'program_detail_screen.dart';
import 'storm_box_screen.dart';
import 'stress_screen.dart';

/// Une fonctionnalité de l'app, présentée comme une carte dans Explorer.
class _Feature {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final Widget Function() page;

  const _Feature(this.title, this.subtitle, this.icon, this.color, this.page);
}

/// Onglet Explorer : une grille de cartes vers toutes les fonctionnalités.
class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  static final List<_Feature> _features = [
    _Feature('Mon humeur', 'Noter ma journée', Icons.sentiment_satisfied_outlined,
        AppColors.lavender, () => const NewEntryScreen()),
    _Feature('Mon jardin', 'Voir pousser mes humeurs', Icons.local_florist_outlined,
        AppColors.sage, () => const GardenScreen()),
    _Feature('Boîte à tempêtes', 'Vider ses soucis', Icons.thunderstorm_outlined,
        AppColors.peach, () => const StormBoxScreen()),
    _Feature('Respiration', 'Cercle guidé, 1 à 5 min', Icons.air, AppColors.sage,
        () => const BreathingScreen()),
    _Feature('Gestion du stress', 'Exercice 5-4-3-2-1', Icons.self_improvement_outlined,
        AppColors.peach, () => const StressScreen()),
    _Feature('Habitudes', 'Gratitude, sommeil, sport…', Icons.checklist,
        AppColors.lavender, () => const HabitsScreen()),
    _Feature('Qui es-tu au fond ?', 'Test de personnalité', Icons.auto_awesome_outlined,
        AppColors.sage, () => const PersonalityScreen()),
  ];

  void _open(BuildContext context, Widget page) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
        children: [
          Text('Explorer', style: AppText.serif(38, height: 1.1)),
          const SizedBox(height: 4),
          Text('Tout ce qui t\'aide à te sentir bien.',
              style: AppText.sans(13, color: AppColors.muted)),
          const SizedBox(height: 20),
          _ProgramBanner(
            onTap: () => _open(context, const ProgramDetailScreen()),
          ),
          const SizedBox(height: 22),
          Text('Mes outils', style: AppText.sans(15, weight: FontWeight.w600)),
          const SizedBox(height: 12),
          LayoutBuilder(
            builder: (context, c) {
              const gap = 12.0;
              final w = (c.maxWidth - gap) / 2;
              return Wrap(
                spacing: gap,
                runSpacing: gap,
                children: [
                  for (final f in _features)
                    SizedBox(
                      width: w,
                      child: _FeatureCard(
                        feature: f,
                        onTap: () => _open(context, f.page()),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  final _Feature feature;
  final VoidCallback onTap;
  const _FeatureCard({required this.feature, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SoftCard(
      color: feature.color,
      onTap: onTap,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.55),
              shape: BoxShape.circle,
            ),
            child: Icon(feature.icon, size: 22),
          ),
          const SizedBox(height: 22),
          Text(feature.title,
              style: AppText.sans(14, weight: FontWeight.w600, height: 1.3)),
          const SizedBox(height: 3),
          Text(feature.subtitle, style: AppText.sans(12, height: 1.35)),
        ],
      ),
    );
  }
}

class _ProgramBanner extends StatelessWidget {
  final VoidCallback onTap;
  const _ProgramBanner({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Programme : réduire le stress et se recentrer',
      child: Material(
        borderRadius: BorderRadius.circular(24),
        clipBehavior: Clip.antiAlias,
        color: AppColors.forest,
        child: InkWell(
          onTap: onTap,
          child: SizedBox(
            height: 200,
            child: Stack(
              children: [
                const Positioned.fill(
                  child: HillsIllustration(sun: Offset(0.8, 0.3), sunRadius: 0.1),
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: Container(
                    padding: const EdgeInsets.fromLTRB(18, 12, 18, 14),
                    color: AppColors.forest,
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('PROGRAMME • 7 SÉANCES',
                                  style: AppText.label(
                                      color: Colors.white.withValues(alpha: 0.65), size: 10)),
                              const SizedBox(height: 4),
                              Text('Réduire le stress & se recentrer',
                                  style: AppText.serif(18, color: Colors.white, height: 1.2)),
                            ],
                          ),
                        ),
                        const Icon(Icons.arrow_forward, color: Colors.white),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../services/storage.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../widgets/circle_icon_button.dart';
import '../widgets/hills_illustration.dart';
import '../widgets/info_row.dart';
import '../widgets/pill_button.dart';
import '../widgets/session_card.dart';
import 'breathing_screen.dart';
import 'garden_screen.dart';
import 'new_entry_screen.dart';
import 'notifications_screen.dart';
import 'program_detail_screen.dart';
import 'storm_box_screen.dart';

/// Écran 2 : accueil. Salut, carte « Objectif du jour », parcours, « Pour toi ».
class HomeScreen extends StatefulWidget {
  /// Permet de changer d'onglet depuis l'accueil (« Voir tout »).
  final ValueChanged<int> onGoToTab;

  const HomeScreen({super.key, required this.onGoToTab});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _name = Storage.defaultName;

  ValueChanged<int> get onGoToTab => widget.onGoToTab;

  @override
  void initState() {
    super.initState();
    Storage.loadName().then((n) {
      if (mounted) setState(() => _name = n);
    });
  }

  void _open(BuildContext context, Widget page) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 12, 16, 0),
              child: _Header(
                name: _name,
                onBell: () => _open(context, const NotificationsScreen()),
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: _DailyFocusCard(
                onStart: () => _open(context, const ProgramDetailScreen()),
              ),
            ),
            const SizedBox(height: 26),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 16, 0),
              child: SectionHeader(
                title: 'Continuer ton parcours',
                actionLabel: 'Voir tout',
                onAction: () => onGoToTab(1),
              ),
            ),
            const SizedBox(height: 6),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SessionCard(
                      title: 'Respiration matinale',
                      subtitle: '1 à 5 min',
                      icon: Icons.eco_outlined,
                      color: AppColors.sage,
                      onTap: () => _open(context, const BreathingScreen()),
                    ),
                    const SizedBox(width: 12),
                    SessionCard(
                      title: 'Bien dormir',
                      subtitle: 'Boîte à tempêtes',
                      icon: Icons.nightlight_outlined,
                      color: AppColors.peach,
                      onTap: () => _open(context, const StormBoxScreen()),
                    ),
                    const SizedBox(width: 12),
                    SessionCard(
                      title: 'Doux avec soi',
                      subtitle: 'Mon humeur',
                      icon: Icons.favorite_border,
                      color: AppColors.lavender,
                      onTap: () => _open(context, const NewEntryScreen()),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 22),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 16, 0),
              child: SectionHeader(
                title: 'Pour toi',
                actionLabel: 'Voir tout',
                onAction: () => onGoToTab(1),
              ),
            ),
            const SizedBox(height: 6),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: _ForYouCard(
                onTap: () => _open(context, const GardenScreen()),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  final String name;
  final VoidCallback onBell;
  const _Header({required this.name, required this.onBell});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Bonjour,', style: AppText.sans(13, color: AppColors.muted)),
              const SizedBox(height: 2),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Flexible(
                    child: Text(
                      name,
                      overflow: TextOverflow.ellipsis,
                      style: AppText.serif(38, height: 1.1),
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Padding(
                    padding: EdgeInsets.only(top: 6),
                    child: Icon(Icons.eco_outlined, size: 17, color: AppColors.muted),
                  ),
                ],
              ),
            ],
          ),
        ),
        CircleIconButton(
          icon: Icons.notifications_none,
          tooltip: 'Rappels de pause',
          borderColor: AppColors.line,
          onPressed: onBell,
        ),
      ],
    );
  }
}

class _DailyFocusCard extends StatelessWidget {
  final VoidCallback onStart;
  const _DailyFocusCard({required this.onStart});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: Container(
        width: double.infinity,
        color: AppColors.forest,
        child: Stack(
          children: [
            // Illustration ronde à droite, rognée par le bord de la carte
            Positioned(
              right: -34,
              top: 0,
              bottom: 0,
              child: Center(
                child: SizedBox(
                  width: 150,
                  height: 150,
                  child: const HillsIllustration(
                    circle: true,
                    sun: Offset(0.62, 0.36),
                    sunRadius: 0.05,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'OBJECTIF DU JOUR',
                    style: AppText.label(color: Colors.white.withValues(alpha: 0.65), size: 10),
                  ),
                  const SizedBox(height: 12),
                  FractionallySizedBox(
                    widthFactor: 0.62,
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Trouver le calme dans le chaos',
                      style: AppText.serif(24, color: Colors.white, height: 1.18),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '10 min  •  Méditation',
                    style: AppText.sans(12, color: Colors.white.withValues(alpha: 0.7)),
                  ),
                  const SizedBox(height: 16),
                  PillButton(
                    label: 'Commencer',
                    leadingIcon: Icons.play_arrow,
                    light: true,
                    expand: false,
                    height: 44,
                    onPressed: onStart,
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

class _ForYouCard extends StatelessWidget {
  final VoidCallback onTap;
  const _ForYouCard({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.beige,
      borderRadius: BorderRadius.circular(20),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: AppColors.forest,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(Icons.auto_awesome_outlined, color: Colors.white, size: 24),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Mon jardin intérieur',
                        style: AppText.sans(14, weight: FontWeight.w600)),
                    const SizedBox(height: 3),
                    Text(
                      'Vois pousser tes humeurs, jour après jour.',
                      style: AppText.sans(12, color: AppColors.muted, height: 1.35),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: AppColors.ink),
            ],
          ),
        ),
      ),
    );
  }
}

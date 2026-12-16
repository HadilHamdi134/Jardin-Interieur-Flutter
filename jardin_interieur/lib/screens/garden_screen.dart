import 'package:flutter/material.dart';

import '../models/mood.dart';
import '../services/storage.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../utils/dates.dart';
import '../utils/garden_story.dart';
import '../widgets/hills_illustration.dart';
import '../widgets/screen_title.dart';
import '../widgets/soft_card.dart';

/// Le jardin du mois : une case par jour, une plante par humeur notée.
/// Aucun chiffre ni mot sur le jardin lui-même.
class GardenScreen extends StatefulWidget {
  const GardenScreen({super.key});

  @override
  State<GardenScreen> createState() => _GardenScreenState();
}

class _GardenScreenState extends State<GardenScreen> {
  Map<String, MoodEntry> _entries = {};
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final list = await Storage.loadMoods();
    _entries = {for (final e in list) e.date: e};
    if (mounted) setState(() => _loading = false);
  }

  void _showEntry(MoodEntry entry, Mood mood) {
    final note = entry.note ?? 'Pas de note ce jour-là.';
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('${mood.emoji} ${mood.label}', style: AppText.serif(24)),
        content: Text('${prettyKey(entry.date)}\n\n$note',
            style: AppText.sans(14, height: 1.5)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Fermer'),
          ),
        ],
      ),
    );
  }

  // Une case du jardin = un jour (sans numéro, sans jugement).
  Widget _buildDay(int day, DateTime now) {
    final date = DateTime(now.year, now.month, day);
    final entry = _entries[dateKey(date)];
    final isFuture = date.isAfter(DateTime(now.year, now.month, now.day));

    if (entry == null) {
      return Container(
        margin: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: isFuture
              ? Colors.transparent
              : const Color(0xFF8A7B66).withValues(alpha: 0.16),
          borderRadius: BorderRadius.circular(14),
        ),
      );
    }

    final mood = moodByKey(entry.moodKey);
    return Semantics(
      button: true,
      label: '${mood.label}, ${prettyKey(entry.date)}',
      child: GestureDetector(
        onTap: () => _showEntry(entry, mood),
        child: Container(
          margin: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.6),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Text(mood.plant, style: const TextStyle(fontSize: 28)),
              Positioned(
                top: 2,
                right: 3,
                child: Text(mood.weather, style: const TextStyle(fontSize: 13)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final daysInMonth = DateTime(now.year, now.month + 1, 0).day;

    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            ScreenTitle(label: 'Jardin de ${monthNames[now.month - 1]}', showBack: true),
            Expanded(
              child: _loading
                  ? const Center(child: CircularProgressIndicator())
                  : ListView(
                      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                      children: [
                        // Décor : ciel et collines derrière la grille de plantes
                        ClipRRect(
                          borderRadius: BorderRadius.circular(24),
                          child: Stack(
                            children: [
                              const Positioned.fill(
                                child: HillsIllustration(
                                  sun: Offset(0.85, 0.12),
                                  sunRadius: 0.06,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(10),
                                child: GridView.count(
                                  crossAxisCount: 5,
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  children: List.generate(
                                      daysInMonth, (i) => _buildDay(i + 1, now)),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          '☀️ joie · 🌸 gratitude · 🍃 calme · 🌧️ tristesse · ☁️ inquiétude\n'
                          'Touche une plante pour revoir ta note.',
                          textAlign: TextAlign.center,
                          style: AppText.sans(12.5, color: AppColors.muted, height: 1.5),
                        ),
                        const SizedBox(height: 16),
                        SoftCard(
                          color: AppColors.beige,
                          padding: const EdgeInsets.all(18),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Le récit de ton mois', style: AppText.serif(22)),
                              const SizedBox(height: 8),
                              Text(
                                gardenStory(_entries.values, now),
                                style: AppText.sans(14, height: 1.55),
                              ),
                            ],
                          ),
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

import 'package:flutter/material.dart';

import '../services/storage.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../utils/dates.dart';
import '../widgets/screen_title.dart';
import '../widgets/soft_card.dart';

class Habit {
  final String key;
  final String label;
  final String emoji;

  const Habit(this.key, this.label, this.emoji);
}

const List<Habit> habits = [
  Habit('gratitude', 'Gratitude', '🙏'),
  Habit('sommeil', 'Bon sommeil', '😴'),
  Habit('coran', 'Lecture du Coran', '📖'),
  Habit('priere', 'Prière', '🤲'),
  Habit('sport', 'Sport', '🏃‍♀️'),
  Habit('vie_saine', 'Vie saine (eau, repas, air frais)', '🥗'),
];

/// Écran « Habitudes » en page complète (ouvert depuis Explorer).
class HabitsScreen extends StatelessWidget {
  const HabitsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: AppColors.journalBg,
      body: GreenPage(
        child: Column(
          children: [
            ScreenTitle(label: 'Habitudes positives', showBack: true),
            Expanded(child: HabitsView()),
          ],
        ),
      ),
    );
  }
}

/// Contenu des habitudes du jour (réutilisé dans l'onglet Routines).
class HabitsView extends StatefulWidget {
  const HabitsView({super.key});

  @override
  State<HabitsView> createState() => _HabitsViewState();
}

class _HabitsViewState extends State<HabitsView> {
  Map<String, List<String>> _done = {};
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    _done = await Storage.loadHabits();
    if (mounted) setState(() => _loading = false);
  }

  bool _isDone(String habitKey, DateTime day) {
    final list = _done[dateKey(day)];
    return list != null && list.contains(habitKey);
  }

  Future<void> _toggle(String habitKey, bool value) async {
    final today = dateKey(DateTime.now());
    final list = _done[today] ?? <String>[];
    if (value) {
      if (!list.contains(habitKey)) list.add(habitKey);
    } else {
      list.remove(habitKey);
    }
    setState(() => _done[today] = list);
    await Storage.saveHabits(_done);
  }

  // 7 derniers jours : rond plein = fait, rond vide = pas coché (sans jugement).
  Widget _weekRow(Habit habit) {
    final now = DateTime.now();
    return Row(
      children: [
        for (int i = 6; i >= 0; i--)
          Padding(
            padding: const EdgeInsets.only(right: 6),
            child: Icon(
              _isDone(habit.key, now.subtract(Duration(days: i)))
                  ? Icons.circle
                  : Icons.circle_outlined,
              size: 13,
              color: AppColors.forest,
            ),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) return const Center(child: CircularProgressIndicator());
    final today = DateTime.now();

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
      children: [
        Text(
          "Coche ce que tu as fait aujourd'hui. Aucune pression : "
          'chaque petit pas compte 💚',
          style: AppText.sans(13.5, color: AppColors.forest, height: 1.5),
        ),
        const SizedBox(height: 14),
        for (final habit in habits)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: SoftCard(
              color: AppColors.journalCard,
              padding: const EdgeInsets.fromLTRB(4, 4, 16, 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CheckboxListTile(
                    value: _isDone(habit.key, today),
                    controlAffinity: ListTileControlAffinity.trailing,
                    title: Text(
                      '${habit.emoji}  ${habit.label}',
                      style: AppText.sans(14.5, weight: FontWeight.w600, color: AppColors.forest),
                    ),
                    onChanged: (value) => _toggle(habit.key, value ?? false),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 16),
                    child: _weekRow(habit),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

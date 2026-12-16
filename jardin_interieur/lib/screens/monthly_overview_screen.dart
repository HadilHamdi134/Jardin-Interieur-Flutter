import 'package:flutter/material.dart';

import '../models/mood.dart';
import '../services/storage.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../utils/dates.dart';
import '../utils/garden_story.dart';
import '../widgets/pill_button.dart';
import '../widgets/screen_title.dart';
import '../widgets/soft_card.dart';
import 'garden_screen.dart';
import 'new_entry_screen.dart';

/// Écran 6 : vue mensuelle (onglet Progrès). Calendrier avec les jours notés,
/// suivi des humeurs du mois et « Points forts ». Toucher un jour ouvre son entrée.
class MonthlyOverviewScreen extends StatefulWidget {
  const MonthlyOverviewScreen({super.key});

  @override
  State<MonthlyOverviewScreen> createState() => _MonthlyOverviewScreenState();
}

class _MonthlyOverviewScreenState extends State<MonthlyOverviewScreen> {
  static const _weekdays = ['L', 'M', 'M', 'J', 'V', 'S', 'D'];

  late DateTime _month = DateTime(DateTime.now().year, DateTime.now().month);
  Map<String, MoodEntry> _entries = {};
  Map<String, List<String>> _habits = {};
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final list = await Storage.loadMoods();
    final habits = await Storage.loadHabits();
    if (!mounted) return;
    setState(() {
      _entries = {for (final e in list) e.date: e};
      _habits = habits;
      _loading = false;
    });
  }

  bool get _isCurrentMonth {
    final now = DateTime.now();
    return _month.year == now.year && _month.month == now.month;
  }

  void _shiftMonth(int delta) =>
      setState(() => _month = DateTime(_month.year, _month.month + delta));

  Future<void> _openDay(DateTime day) async {
    await Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => NewEntryScreen(date: day)),
    );
    _load();
  }

  // Habitudes cochées sur les 7 derniers jours.
  int _habitsThisWeek() {
    final now = DateTime.now();
    var total = 0;
    for (var i = 0; i < 7; i++) {
      total += _habits[dateKey(now.subtract(Duration(days: i)))]?.length ?? 0;
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return GreenPage(
      child: Column(
        children: [
          const ScreenTitle(label: 'Vue mensuelle'),
          Expanded(
            child: _loading
                ? const Center(child: CircularProgressIndicator())
                : ListView(
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                    children: [
                      _monthHeader(),
                      const SizedBox(height: 8),
                      _calendar(),
                      const SizedBox(height: 18),
                      _moodTracker(),
                      const SizedBox(height: 18),
                      _highlights(),
                      const SizedBox(height: 16),
                      PillButton(
                        label: 'Voir mon jardin du mois',
                        trailingIcon: Icons.arrow_forward,
                        onPressed: () => Navigator.of(context).push(
                          MaterialPageRoute(builder: (_) => const GardenScreen()),
                        ),
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  Widget _monthHeader() {
    return Row(
      children: [
        IconButton(
          tooltip: 'Mois précédent',
          onPressed: () => _shiftMonth(-1),
          icon: const Icon(Icons.chevron_left, color: AppColors.forest),
          constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
        ),
        Expanded(
          child: Text(
            '${monthNames[_month.month - 1]} ${_month.year}',
            textAlign: TextAlign.center,
            style: AppText.serif(24, color: AppColors.forest),
          ),
        ),
        IconButton(
          tooltip: 'Mois suivant',
          onPressed: _isCurrentMonth ? null : () => _shiftMonth(1),
          icon: Icon(
            Icons.chevron_right,
            color: _isCurrentMonth ? AppColors.forest.withValues(alpha: 0.25) : AppColors.forest,
          ),
          constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
        ),
      ],
    );
  }

  Widget _calendar() {
    final daysInMonth = DateTime(_month.year, _month.month + 1, 0).day;
    final leading = DateTime(_month.year, _month.month, 1).weekday - 1; // lundi = 0
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    final cells = <Widget>[
      for (final d in _weekdays)
        Center(
          child: Text(d,
              style: AppText.sans(13, weight: FontWeight.w600, color: AppColors.forest)),
        ),
      for (var i = 0; i < leading; i++) const SizedBox.shrink(),
      for (var day = 1; day <= daysInMonth; day++)
        _dayCell(DateTime(_month.year, _month.month, day), today),
    ];

    return GridView.count(
      crossAxisCount: 7,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 4,
      children: cells,
    );
  }

  Widget _dayCell(DateTime day, DateTime today) {
    final entry = _entries[dateKey(day)];
    final isFuture = day.isAfter(today);
    final isToday = day == today;
    final noted = entry != null;

    final Color bg = noted
        ? AppColors.forest
        : isToday
            ? AppColors.journalCard
            : Colors.transparent;
    final Color fg = noted
        ? Colors.white
        : isFuture
            ? AppColors.forest.withValues(alpha: 0.35)
            : AppColors.forest;

    return Semantics(
      button: !isFuture,
      label: '${day.day} ${monthNames[day.month - 1]}'
          '${noted ? ', humeur notée' : ''}',
      child: InkResponse(
        onTap: isFuture ? null : () => _openDay(day),
        radius: 24,
        child: Center(
          child: Container(
            width: 38,
            height: 38,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
            child: Text(
              '${day.day}',
              style: AppText.sans(
                14,
                weight: noted || isToday ? FontWeight.w600 : FontWeight.w400,
                color: fg,
                height: 1,
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Suivi d'humeur : combien de fois chaque humeur est venue ce mois-ci.
  Widget _moodTracker() {
    final counts = moodCounts(_entries.values, _month);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('HUMEURS DU MOIS',
            style: AppText.sans(12.5,
                weight: FontWeight.w600, color: AppColors.forest, letterSpacing: 1.2)),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final m in moods)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: (counts[m.key] ?? 0) > 0
                      ? AppColors.journalCard
                      : Colors.white.withValues(alpha: 0.35),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '${m.emoji}  ${counts[m.key] ?? 0}',
                  style: AppText.sans(14, weight: FontWeight.w600, color: AppColors.forest),
                ),
              ),
          ],
        ),
      ],
    );
  }

  Widget _highlights() {
    final entries = _entries.values;
    final counts = moodCounts(entries, _month);
    final dominant = dominantMood(entries, _month);
    final noted = counts.values.fold<int>(0, (a, b) => a + b);

    final bullets = <String>[
      if (dominant != null)
        'Humeur la plus présente : ${moodByKey(dominant).emoji} ${moodByKey(dominant).label}',
      noted == 0
          ? "Aucune entrée ce mois-ci, ton jardin t'attend 🌱"
          : '$noted ${noted == 1 ? 'jour noté' : 'jours notés'} ce mois-ci',
      '${_habitsThisWeek()} habitudes positives cochées ces 7 derniers jours',
      'Chaque petit pas compte, sans pression 💚',
    ];

    return SoftCard(
      color: AppColors.journalCard,
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('POINTS FORTS',
              style: AppText.sans(13,
                  weight: FontWeight.w700, color: AppColors.forest, letterSpacing: 1.2)),
          const SizedBox(height: 10),
          for (final b in bullets)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('•  ', style: AppText.sans(14, color: AppColors.forest)),
                  Expanded(
                    child: Text(b, style: AppText.sans(13.5, color: AppColors.forest, height: 1.4)),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

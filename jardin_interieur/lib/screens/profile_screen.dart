import 'package:flutter/material.dart';

import '../services/storage.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../utils/dates.dart';
import '../widgets/confirm_dialog.dart';
import '../widgets/screen_title.dart';
import '../widgets/soft_card.dart';
import 'about_screen.dart';
import 'notifications_screen.dart';
import 'preferences_screen.dart';

/// Écran 8 : profil et paramètres (onglet Profil).
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  static const _dayInitials = ['L', 'M', 'M', 'J', 'V', 'S', 'D'];

  String _name = Storage.defaultName;
  // 7 derniers jours : (initiale du jour, nombre d'habitudes cochées)
  List<(String, int)> _week = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final name = await Storage.loadName();
    final habits = await Storage.loadHabits();
    final now = DateTime.now();
    final week = <(String, int)>[
      for (var i = 6; i >= 0; i--)
        (
          _dayInitials[now.subtract(Duration(days: i)).weekday - 1],
          habits[dateKey(now.subtract(Duration(days: i)))]?.length ?? 0,
        ),
    ];
    if (!mounted) return;
    setState(() {
      _name = name;
      _week = week;
      _loading = false;
    });
  }

  Future<void> _push(Widget page) async {
    await Navigator.of(context).push(MaterialPageRoute(builder: (_) => page));
    _load();
  }

  Future<void> _resetGarden() async {
    final ok = await confirmDialog(
      context,
      title: 'Recommencer mon jardin ?',
      message: 'Toutes tes entrées d\'humeur seront effacées pour repartir '
          "d'un jardin vide. Tes habitudes et tes réglages sont conservés.",
      confirmLabel: 'Tout remettre à zéro',
    );
    if (!ok) return;
    await Storage.clearMoods();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Ton jardin est prêt à refleurir 🌱')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GreenPage(
      child: Column(
        children: [
          const ScreenTitle(label: 'Profil et réglages'),
          Expanded(
            child: _loading
                ? const Center(child: CircularProgressIndicator())
                : ListView(
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                    children: [
                      _avatar(),
                      const SizedBox(height: 18),
                      _statistics(),
                      const SizedBox(height: 14),
                      _row(Icons.tune, 'Préférences', () => _push(const PreferencesScreen())),
                      _row(Icons.notifications_none, 'Notifications',
                          () => _push(const NotificationsScreen())),
                      _row(Icons.info_outline, 'À propos et bien-être',
                          () => _push(const AboutScreen())),
                      _row(Icons.refresh, 'Recommencer mon jardin', _resetGarden),
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  Widget _avatar() {
    final initial = _name.isEmpty ? '?' : _name.characters.first.toUpperCase();
    return Column(
      children: [
        Container(
          width: 76,
          height: 76,
          alignment: Alignment.center,
          decoration: const BoxDecoration(color: AppColors.forest, shape: BoxShape.circle),
          child: Text(initial, style: AppText.serif(34, color: Colors.white, height: 1)),
        ),
        const SizedBox(height: 10),
        Text(_name, style: AppText.serif(24, color: AppColors.forest)),
      ],
    );
  }

  // Graphique en barres : habitudes cochées par jour, sans aucun chiffre ni score.
  Widget _statistics() {
    final maxCount = _week.fold<int>(1, (m, d) => d.$2 > m ? d.$2 : m);
    return SoftCard(
      color: AppColors.journalCard,
      padding: const EdgeInsets.fromLTRB(18, 16, 18, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Tes 7 derniers jours',
              style: AppText.sans(15, weight: FontWeight.w600, color: AppColors.forest)),
          Text('Habitudes positives cochées',
              style: AppText.sans(12, color: AppColors.forest.withValues(alpha: 0.7))),
          const SizedBox(height: 14),
          SizedBox(
            height: 96,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                for (final (label, count) in _week)
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Container(
                          width: 18,
                          height: 6 + 62 * (count / maxCount),
                          decoration: BoxDecoration(
                            color: count == 0
                                ? AppColors.forest.withValues(alpha: 0.28)
                                : AppColors.forest,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(label,
                            style: AppText.sans(11.5, color: AppColors.forest, height: 1)),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _row(IconData icon, String label, VoidCallback onTap) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          child: SizedBox(
            height: 56,
            child: Row(
              children: [
                Icon(icon, size: 22, color: AppColors.forest),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(label,
                      style: AppText.sans(15, weight: FontWeight.w500, color: AppColors.forest)),
                ),
                const Icon(Icons.chevron_right, color: AppColors.forest),
              ],
            ),
          ),
        ),
        Divider(color: AppColors.forest.withValues(alpha: 0.15)),
      ],
    );
  }
}

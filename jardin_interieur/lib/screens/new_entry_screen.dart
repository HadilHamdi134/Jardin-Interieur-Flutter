import 'package:flutter/material.dart';

import '../models/mood.dart';
import '../services/storage.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../utils/dates.dart';
import '../widgets/screen_title.dart';
import '../widgets/soft_card.dart';
import 'garden_screen.dart';

/// Écran 7 : nouvelle entrée du journal (humeur + note facultative).
/// Une seule entrée par jour : enregistrer remplace celle du jour.
class NewEntryScreen extends StatefulWidget {
  /// Jour concerné (aujourd'hui par défaut).
  final DateTime? date;

  /// Appelé après l'enregistrement. Par défaut, l'écran se ferme.
  final VoidCallback? onSaved;

  const NewEntryScreen({super.key, this.date, this.onSaved});

  @override
  State<NewEntryScreen> createState() => _NewEntryScreenState();
}

class _NewEntryScreenState extends State<NewEntryScreen> {
  final TextEditingController _note = TextEditingController();
  late final DateTime _day = widget.date ?? DateTime.now();
  String? _moodKey;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadExisting();
  }

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  // Si une humeur existe déjà ce jour-là, on la réaffiche pour la modifier.
  Future<void> _loadExisting() async {
    final entries = await Storage.loadMoods();
    final key = dateKey(_day);
    for (final e in entries) {
      if (e.date == key) {
        _moodKey = e.moodKey;
        _note.text = e.note ?? '';
      }
    }
    if (mounted) setState(() => _loading = false);
  }

  Future<void> _pickMood() async {
    final picked = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: AppColors.cream,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (context) => SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Comment te sens-tu ?", style: AppText.serif(26)),
              const SizedBox(height: 16),
              for (final m in moods)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: SoftCard(
                    color: m.key == _moodKey ? AppColors.sage : AppColors.surface,
                    onTap: () => Navigator.pop(context, m.key),
                    child: Row(
                      children: [
                        Text(m.emoji, style: const TextStyle(fontSize: 30)),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Text(m.label,
                              style: AppText.sans(16, weight: FontWeight.w600)),
                        ),
                        if (m.key == _moodKey)
                          const Icon(Icons.check, color: AppColors.forest),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
    if (picked != null) setState(() => _moodKey = picked);
  }

  Future<void> _save() async {
    if (_moodKey == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Choisis d'abord une humeur 🙂")),
      );
      await _pickMood();
      return;
    }
    final note = _note.text.trim();
    await Storage.saveMood(MoodEntry(
      date: dateKey(_day),
      moodKey: _moodKey!,
      note: note.isEmpty ? null : note,
    ));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Une plante a poussé dans ton jardin 🌱')),
    );
    if (widget.onSaved != null) {
      widget.onSaved!();
    } else {
      Navigator.of(context).pop(true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final mood = _moodKey == null ? null : moodByKey(_moodKey!);

    return Scaffold(
      backgroundColor: AppColors.journalBg,
      body: GreenPage(
        child: _loading
            ? const Center(child: CircularProgressIndicator())
            : Column(
                children: [
                  const ScreenTitle(label: 'Nouvelle entrée', showBack: true),
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
                      children: [
                        Text(
                          prettyDate(_day),
                          style: AppText.sans(13, color: AppColors.forest.withValues(alpha: 0.7)),
                        ),
                        const SizedBox(height: 14),
                        Text('PENSÉES DU JOUR',
                            style: AppText.sans(13,
                                weight: FontWeight.w600,
                                color: AppColors.forest,
                                letterSpacing: 1.2)),
                        const SizedBox(height: 10),
                        TextField(
                          controller: _note,
                          maxLines: 6,
                          maxLength: 200,
                          style: AppText.sans(15),
                          decoration: InputDecoration(
                            hintText: 'Écris quelque chose…',
                            hintStyle: AppText.sans(15, color: AppColors.muted),
                            fillColor: Colors.white.withValues(alpha: 0.35),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(14),
                              borderSide: const BorderSide(color: AppColors.forest),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(14),
                              borderSide: BorderSide(
                                  color: AppColors.forest.withValues(alpha: 0.7)),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Expanded(
                              child: _SquareButton(
                                label: mood?.label ?? 'Humeur',
                                emoji: mood?.emoji,
                                icon: Icons.sentiment_satisfied_outlined,
                                onTap: _pickMood,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _SquareButton(
                                label: 'Jardin',
                                icon: Icons.local_florist_outlined,
                                onTap: () => Navigator.of(context).push(
                                  MaterialPageRoute(
                                      builder: (_) => const GardenScreen()),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _SquareButton(
                                label: 'Enregistrer',
                                icon: Icons.save_outlined,
                                onTap: _save,
                                filled: true,
                              ),
                            ),
                          ],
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

/// Bouton carré (maquette : Mood / Weather / Save).
class _SquareButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final String? emoji;
  final VoidCallback onTap;
  final bool filled;

  const _SquareButton({
    required this.label,
    required this.icon,
    required this.onTap,
    this.emoji,
    this.filled = false,
  });

  @override
  Widget build(BuildContext context) {
    final fg = filled ? Colors.white : AppColors.forest;
    return Semantics(
      button: true,
      label: label,
      child: Material(
        color: filled ? AppColors.forest : AppColors.journalCard,
        borderRadius: BorderRadius.circular(16),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: AspectRatio(
            aspectRatio: 1,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (emoji != null)
                  Text(emoji!, style: const TextStyle(fontSize: 28))
                else
                  Icon(icon, size: 28, color: fg),
                const SizedBox(height: 6),
                Text(label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppText.sans(12.5, weight: FontWeight.w600, color: fg)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../models/mood.dart';
import '../services/storage.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../utils/dates.dart';
import '../widgets/confirm_dialog.dart';
import '../widgets/pill_button.dart';
import '../widgets/soft_card.dart';
import 'new_entry_screen.dart';

/// Écran 5 : journal quotidien. Bouton « Ajouter une entrée » + liste des entrées
/// (les plus récentes d'abord). Toucher une entrée l'ouvre, la modifie ou la supprime.
class JournalView extends StatefulWidget {
  const JournalView({super.key});

  @override
  State<JournalView> createState() => _JournalViewState();
}

class _JournalViewState extends State<JournalView> {
  List<MoodEntry> _entries = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final list = await Storage.loadMoods();
    list.sort((a, b) => b.date.compareTo(a.date));
    if (!mounted) return;
    setState(() {
      _entries = list;
      _loading = false;
    });
  }

  Future<void> _openEditor([DateTime? date]) async {
    await Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => NewEntryScreen(date: date)),
    );
    _load();
  }

  Future<void> _openEntry(MoodEntry entry) async {
    final mood = moodByKey(entry.moodKey);
    final action = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: AppColors.cream,
      isScrollControlled: true,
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
              Text('${mood.emoji}  ${mood.label}', style: AppText.serif(28)),
              const SizedBox(height: 6),
              Text(prettyKey(entry.date), style: AppText.sans(13, color: AppColors.muted)),
              const SizedBox(height: 16),
              Text(
                entry.note ?? 'Pas de note ce jour-là.',
                style: AppText.sans(15, height: 1.5),
              ),
              const SizedBox(height: 24),
              PillButton(
                label: 'Modifier',
                leadingIcon: Icons.edit_outlined,
                onPressed: () => Navigator.pop(context, 'edit'),
              ),
              const SizedBox(height: 4),
              TextButton.icon(
                style: TextButton.styleFrom(
                  foregroundColor: Colors.red.shade700,
                  minimumSize: const Size(double.infinity, 48),
                ),
                onPressed: () => Navigator.pop(context, 'delete'),
                icon: const Icon(Icons.delete_outline, size: 18),
                label: const Text('Supprimer cette entrée'),
              ),
            ],
          ),
        ),
      ),
    );
    if (!mounted || action == null) return;

    if (action == 'edit') {
      final p = entry.date.split('-').map(int.parse).toList();
      await _openEditor(DateTime(p[0], p[1], p[2]));
    } else if (action == 'delete') {
      final ok = await confirmDialog(
        context,
        title: 'Supprimer cette entrée ?',
        message: 'La plante de ce jour disparaîtra de ton jardin.',
        confirmLabel: 'Supprimer',
      );
      if (ok) {
        await Storage.deleteMood(entry.date);
        _load();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) return const Center(child: CircularProgressIndicator());

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
      children: [
        PillButton(
          label: 'Ajouter une entrée',
          trailingIcon: Icons.add,
          onPressed: () => _openEditor(),
        ),
        const SizedBox(height: 16),
        if (_entries.isEmpty)
          SoftCard(
            color: AppColors.journalCard,
            padding: const EdgeInsets.all(22),
            child: Text(
              "Ton journal est encore vide. Touche « Ajouter une entrée » pour "
              'planter ta première graine 🌱',
              style: AppText.sans(14, color: AppColors.forest, height: 1.5),
            ),
          ),
        for (final e in _entries) _EntryCard(entry: e, onTap: () => _openEntry(e)),
      ],
    );
  }
}

class _EntryCard extends StatelessWidget {
  final MoodEntry entry;
  final VoidCallback onTap;
  const _EntryCard({required this.entry, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final mood = moodByKey(entry.moodKey);
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: SoftCard(
        color: AppColors.journalCard,
        onTap: onTap,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(mood.emoji, style: const TextStyle(fontSize: 30)),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(mood.label,
                      style: AppText.sans(15, weight: FontWeight.w600, color: AppColors.forest)),
                  const SizedBox(height: 2),
                  Text(prettyKey(entry.date),
                      style: AppText.sans(12, color: AppColors.forest.withValues(alpha: 0.7))),
                  if (entry.note != null) ...[
                    const SizedBox(height: 6),
                    Text(
                      entry.note!,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppText.sans(13, color: AppColors.forest, height: 1.4),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

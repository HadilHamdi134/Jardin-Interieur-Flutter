import 'package:flutter/material.dart';

import '../services/reminder_service.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import 'soft_card.dart';

/// Réglage des rappels de pause (interrupteur + intervalle).
/// Utilisé par « Gestion du stress » et par « Notifications ».
class ReminderSettings extends StatefulWidget {
  const ReminderSettings({super.key});

  @override
  State<ReminderSettings> createState() => _ReminderSettingsState();
}

class _ReminderSettingsState extends State<ReminderSettings> {
  @override
  Widget build(BuildContext context) {
    return SoftCard(
      padding: const EdgeInsets.fromLTRB(8, 8, 8, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SwitchListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 12),
            title: Text('Me rappeler de faire une pause',
                style: AppText.sans(14, weight: FontWeight.w600)),
            subtitle: Text(
              "Le rappel s'affiche quand l'application est ouverte.",
              style: AppText.sans(12, color: AppColors.muted),
            ),
            value: ReminderService.enabled,
            onChanged: (value) => setState(() => ReminderService.setEnabled(value)),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Wrap(
              spacing: 8,
              runSpacing: 4,
              children: [
                for (final m in const [1, 15, 30, 45, 60])
                  ChoiceChip(
                    label: Text(m == 1 ? '1 min (démo)' : '$m min'),
                    selected: ReminderService.minutes == m,
                    onSelected: (_) => setState(() => ReminderService.setInterval(m)),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

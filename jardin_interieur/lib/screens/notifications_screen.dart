import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../widgets/reminder_settings.dart';
import '../widgets/screen_title.dart';

/// Notifications : rappels de pause.
class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.journalBg,
      body: GreenPage(
        child: Column(
          children: [
            const ScreenTitle(label: 'Notifications', showBack: true),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
                children: [
                  Text(
                    'Un petit message doux pour penser à souffler. '
                    'Choisis la fréquence qui te convient.',
                    style: AppText.sans(13.5, color: AppColors.forest, height: 1.5),
                  ),
                  const SizedBox(height: 16),
                  const ReminderSettings(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

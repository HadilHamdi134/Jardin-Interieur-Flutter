import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../widgets/pill_button.dart';
import '../widgets/reminder_settings.dart';
import '../widgets/screen_title.dart';
import '../widgets/soft_card.dart';

class StressScreen extends StatefulWidget {
  const StressScreen({super.key});

  @override
  State<StressScreen> createState() => _StressScreenState();
}

class _StressScreenState extends State<StressScreen> {
  // Exercice 5-4-3-2-1 : ramène l'attention dans le moment présent.
  static const List<String> _steps = [
    'Nomme 5 choses que tu vois 👀',
    'Nomme 4 choses que tu peux toucher ✋',
    'Nomme 3 sons que tu entends 👂',
    'Nomme 2 odeurs que tu sens 👃',
    'Nomme 1 chose que tu goûtes 👅',
    'Bravo. Respire doucement… tu es là, maintenant 🌿',
  ];
  int _step = 0;

  @override
  Widget build(BuildContext context) {
    final isLast = _step == _steps.length - 1;

    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        child: Column(
          children: [
            const ScreenTitle(label: 'Gestion du stress', showBack: true),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
                children: [
                  Text('Exercice rapide\n5-4-3-2-1', style: AppText.serif(30, height: 1.12)),
                  const SizedBox(height: 10),
                  Text(
                    "Quand tout s'emballe, on utilise ses 5 sens pour revenir "
                    'au moment présent. Prends ton temps pour chaque étape.',
                    style: AppText.sans(13.5, color: AppColors.muted, height: 1.55),
                  ),
                  const SizedBox(height: 16),
                  SoftCard(
                    color: AppColors.sage,
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      children: [
                        Text(
                          _steps[_step],
                          textAlign: TextAlign.center,
                          style: AppText.serif(22, height: 1.3),
                        ),
                        const SizedBox(height: 20),
                        PillButton(
                          label: isLast ? 'Recommencer' : 'Suivant',
                          trailingIcon: isLast ? Icons.replay : Icons.arrow_forward,
                          onPressed: () => setState(() => _step = isLast ? 0 : _step + 1),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 28),
                  Text('Rappels de pause', style: AppText.serif(24)),
                  const SizedBox(height: 12),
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

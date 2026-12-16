import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../widgets/screen_title.dart';
import '../widgets/soft_card.dart';

/// À propos : avertissement bien-être exigé par le cahier des charges.
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.journalBg,
      body: GreenPage(
        child: Column(
          children: [
            const ScreenTitle(label: 'À propos', showBack: true),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
                children: [
                  Text(appName, style: AppText.serif(30, color: AppColors.forest)),
                  const SizedBox(height: 4),
                  Text('Version 1.0.0',
                      style: AppText.sans(12.5, color: AppColors.forest.withValues(alpha: 0.7))),
                  const SizedBox(height: 16),
                  _card(
                    'Un espace doux et privé',
                    'Jardin Intérieur t\'aide à relâcher le stress de la journée, '
                        'sans chiffres ni jugement. Tout reste sur ton téléphone : '
                        'aucun compte, aucune connexion Internet.',
                  ),
                  _card(
                    'Un outil de bien-être',
                    "L'application ne remplace jamais un suivi médical ou psychologique. "
                        'Les tests sont des jeux pour mieux te connaître, jamais des outils '
                        'professionnels.',
                  ),
                  _card(
                    "Si tu vas vraiment mal",
                    'En cas de détresse importante, parle à un proche de confiance '
                        'ou à un professionnel de santé. Tu n\'es pas seul(e) 💚',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _card(String title, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: SoftCard(
        color: AppColors.journalCard,
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: AppText.sans(15, weight: FontWeight.w600, color: AppColors.forest)),
            const SizedBox(height: 6),
            Text(text, style: AppText.sans(13.5, color: AppColors.forest, height: 1.5)),
          ],
        ),
      ),
    );
  }
}

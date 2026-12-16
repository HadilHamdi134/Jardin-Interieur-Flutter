import 'package:flutter/material.dart';

import '../services/storage.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../widgets/pill_button.dart';
import '../widgets/screen_title.dart';
import 'onboarding_screen.dart';

/// Préférences : prénom affiché dans l'app + retour à l'introduction.
class PreferencesScreen extends StatefulWidget {
  const PreferencesScreen({super.key});

  @override
  State<PreferencesScreen> createState() => _PreferencesScreenState();
}

class _PreferencesScreenState extends State<PreferencesScreen> {
  final TextEditingController _name = TextEditingController();

  @override
  void initState() {
    super.initState();
    Storage.loadName().then((n) {
      if (mounted) _name.text = n;
    });
  }

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    await Storage.saveName(_name.text);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Prénom enregistré 🌿')),
    );
    Navigator.of(context).pop();
  }

  void _replayIntro() {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const OnboardingScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.journalBg,
      body: GreenPage(
        child: Column(
          children: [
            const ScreenTitle(label: 'Préférences', showBack: true),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
                children: [
                  Text('TON PRÉNOM',
                      style: AppText.sans(13,
                          weight: FontWeight.w600,
                          color: AppColors.forest,
                          letterSpacing: 1.2)),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _name,
                    maxLength: 20,
                    textInputAction: TextInputAction.done,
                    onSubmitted: (_) => _save(),
                    style: AppText.sans(16),
                    decoration: InputDecoration(
                      hintText: 'Comment veux-tu qu\'on t\'appelle ?',
                      fillColor: Colors.white.withValues(alpha: 0.45),
                    ),
                  ),
                  const SizedBox(height: 12),
                  PillButton(label: 'Enregistrer', onPressed: _save),
                  const SizedBox(height: 28),
                  Text('INTRODUCTION',
                      style: AppText.sans(13,
                          weight: FontWeight.w600,
                          color: AppColors.forest,
                          letterSpacing: 1.2)),
                  const SizedBox(height: 10),
                  OutlinedButton.icon(
                    onPressed: _replayIntro,
                    icon: const Icon(Icons.replay, size: 18),
                    label: const Text("Revoir l'introduction"),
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

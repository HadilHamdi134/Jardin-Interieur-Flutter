import 'package:flutter/material.dart';

import '../data/personality_data.dart';
import '../services/storage.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../widgets/pill_button.dart';
import '../widgets/screen_title.dart';
import '../widgets/soft_card.dart';

/// Avertissement obligatoire sur chaque test (cahier des charges, section 2.7).
const String testDisclaimer =
    "Ce test n'est pas un outil professionnel. Il sert uniquement à mieux "
    'te connaître et à te détendre.';

class PersonalityScreen extends StatefulWidget {
  const PersonalityScreen({super.key});

  @override
  State<PersonalityScreen> createState() => _PersonalityScreenState();
}

class _PersonalityScreenState extends State<PersonalityScreen> {
  int _current = 0;
  bool _started = false;
  String? _resultKey;
  bool _loading = true;
  final Map<String, int> _scores = {
    for (final p in profiles) p.key: 0,
  };

  @override
  void initState() {
    super.initState();
    _loadSaved();
  }

  Future<void> _loadSaved() async {
    _resultKey = await Storage.loadPersonality();
    if (mounted) {
      setState(() {
        _loading = false;
      });
    }
  }

  void _answer(Answer answer) {
    _scores[answer.profile] = _scores[answer.profile]! + 1;
    if (_current < questions.length - 1) {
      setState(() {
        _current++;
      });
    } else {
      _finish();
    }
  }

  Future<void> _finish() async {
    String best = profiles.first.key;
    for (final p in profiles) {
      if (_scores[p.key]! > _scores[best]!) best = p.key;
    }
    await Storage.savePersonality(best);
    if (!mounted) return;
    setState(() {
      _resultKey = best;
      _started = false;
    });
  }

  void _restart() {
    setState(() {
      _current = 0;
      _started = true;
      _resultKey = null;
      for (final p in profiles) {
        _scores[p.key] = 0;
      }
    });
  }

  Widget _disclaimer() => Text(
        testDisclaimer,
        textAlign: TextAlign.center,
        style: AppText.sans(12, color: AppColors.muted, height: 1.5),
      );

  Widget _intro() {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('✨', style: TextStyle(fontSize: 56)),
            const SizedBox(height: 14),
            Text('Qui es-tu au fond ?', style: AppText.serif(30)),
            const SizedBox(height: 10),
            Text(
              'Réponds à quelques questions simples, sans réfléchir trop longtemps. '
              "Il n'y a ni bonne ni mauvaise réponse.",
              textAlign: TextAlign.center,
              style: AppText.sans(14, color: AppColors.muted, height: 1.55),
            ),
            const SizedBox(height: 24),
            PillButton(label: 'Commencer', trailingIcon: Icons.arrow_forward, onPressed: _restart),
            const SizedBox(height: 18),
            _disclaimer(),
          ],
        ),
      ),
    );
  }

  Widget _quiz() {
    final q = questions[_current];
    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: _current / questions.length,
            minHeight: 8,
            backgroundColor: AppColors.line,
            color: AppColors.forest,
          ),
        ),
        const SizedBox(height: 28),
        Text(q.text, style: AppText.serif(26, height: 1.2)),
        const SizedBox(height: 18),
        for (final a in q.answers)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: SoftCard(
              color: AppColors.sage,
              onTap: () => _answer(a),
              child: Text(a.text, style: AppText.sans(14.5, weight: FontWeight.w500)),
            ),
          ),
      ],
    );
  }

  Widget _result(String key) {
    final p = profileByKey(key);
    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
      children: [
        Center(child: Text(p.emoji, style: const TextStyle(fontSize: 64))),
        const SizedBox(height: 8),
        Center(
          child: Text('Tu es ${p.title}',
              textAlign: TextAlign.center, style: AppText.serif(30, height: 1.15)),
        ),
        const SizedBox(height: 16),
        Text(p.summary, style: AppText.sans(14.5, height: 1.55)),
        const SizedBox(height: 16),
        _infoCard(Icons.star_outline, 'Tes forces', p.strengths, AppColors.sage),
        _infoCard(Icons.favorite_border, 'Ton conseil bien-être', p.advice, AppColors.peach),
        const SizedBox(height: 8),
        _disclaimer(),
        const SizedBox(height: 18),
        PillButton(label: 'Refaire le test', leadingIcon: Icons.replay, onPressed: _restart),
      ],
    );
  }

  Widget _infoCard(IconData icon, String title, String text, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: SoftCard(
        color: color,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: AppColors.forest),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: AppText.sans(14, weight: FontWeight.w600)),
                  const SizedBox(height: 4),
                  Text(text, style: AppText.sans(13.5, height: 1.5)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    Widget body;
    if (_loading) {
      body = const Center(child: CircularProgressIndicator());
    } else if (_started) {
      body = _quiz();
    } else if (_resultKey != null) {
      body = _result(_resultKey!);
    } else {
      body = _intro();
    }
    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        child: Column(
          children: [
            const ScreenTitle(label: 'Test de personnalité', showBack: true),
            Expanded(child: body),
          ],
        ),
      ),
    );
  }
}

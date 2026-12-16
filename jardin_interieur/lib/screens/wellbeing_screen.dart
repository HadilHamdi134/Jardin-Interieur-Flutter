import 'package:flutter/material.dart';

import 'breathing_screen.dart';
import 'habits_screen.dart';
import 'personality_screen.dart';
import 'stress_screen.dart';

class WellbeingScreen extends StatelessWidget {
  const WellbeingScreen({super.key});

  Widget _tile(
    BuildContext context,
    IconData icon,
    String title,
    String subtitle,
    Widget page,
  ) {
    return Card(
      child: ListTile(
        leading: Icon(icon, size: 32),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => page));
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bien-être')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _tile(context, Icons.air, 'Respiration',
              'Cercle animé avec minuteur', const BreathingScreen()),
          _tile(context, Icons.self_improvement, 'Gestion du stress',
              'Exercice rapide et rappels de pause', const StressScreen()),
          _tile(context, Icons.checklist, 'Habitudes positives',
              'Gratitude, sommeil, sport…', const HabitsScreen()),
          _tile(context, Icons.auto_awesome, 'Qui es-tu au fond ?',
              'Test de personnalité', const PersonalityScreen()),
          const SizedBox(height: 16),
          const Text(
            "Cette application est un compagnon de bien-être. Elle ne remplace "
            "pas un professionnel de santé : si tu te sens mal durablement, "
            "parle à une personne de confiance ou à un spécialiste.",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}

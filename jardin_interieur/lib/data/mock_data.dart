import 'package:flutter/material.dart';

/// Données fictives des écrans de la maquette (listes en dur pour l'instant).

const String appName = 'Jardin Intérieur';

/// Une ligne « Ce que tu vas apprendre » / « À quoi s'attendre ».
class IconText {
  final IconData icon;
  final String text;
  const IconText(this.icon, this.text);
}

// --- Détail du programme ---------------------------------------------------
const String programTitle = 'Réduire le stress\n& se recentrer';
const String programMeta = '7 séances • 68 min';
const String programRating = '4,9 (2,3 k)';
const String programDescription =
    'Un programme d\'une semaine pour relâcher le stress, apaiser ton esprit '
    'et construire ta résilience, un petit pas à la fois.';

const List<IconText> programLearnings = [
  IconText(Icons.psychology_outlined,
      'Comprendre le stress et son impact sur l\'esprit et le corps'),
  IconText(Icons.self_improvement_outlined,
      'Apprendre des techniques pratiques pour gérer le stress au quotidien'),
  IconText(Icons.favorite_border,
      'Construire des habitudes durables pour le calme et l\'équilibre'),
];

// --- Lecteur de séance -----------------------------------------------------
const String sessionTitle = 'Respiration\nprofonde';
const String sessionMeta = '10 min • Méditation';
const String sessionDescription =
    'Une courte pratique de respiration pour remettre ton esprit à zéro '
    'et retrouver le calme.';

class Expectation {
  final IconData icon;
  final String label;
  const Expectation(this.icon, this.label);
}

const List<Expectation> sessionExpectations = [
  Expectation(Icons.air, 'Focus sur\nla respiration'),
  Expectation(Icons.schedule, '10 minutes'),
  Expectation(Icons.favorite_border, 'Réduire\nle stress'),
];

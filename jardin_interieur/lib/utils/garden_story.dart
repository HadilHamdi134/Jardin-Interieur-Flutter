import '../models/mood.dart';

/// Humeur la plus fréquente d'un mois (`null` si aucune entrée).
String? dominantMood(Iterable<MoodEntry> entries, DateTime month) {
  final counts = moodCounts(entries, month);
  if (counts.isEmpty) return null;
  String best = counts.keys.first;
  counts.forEach((key, value) {
    if (value > counts[best]!) best = key;
  });
  return best;
}

/// Nombre d'entrées par humeur pour un mois donné.
Map<String, int> moodCounts(Iterable<MoodEntry> entries, DateTime month) {
  final prefix = '${month.year}-${month.month.toString().padLeft(2, '0')}-';
  final counts = <String, int>{};
  for (final e in entries) {
    if (e.date.startsWith(prefix)) {
      counts[e.moodKey] = (counts[e.moodKey] ?? 0) + 1;
    }
  }
  return counts;
}

/// Récit du mois : uniquement des mots bienveillants, aucun chiffre.
String gardenStory(Iterable<MoodEntry> entries, DateTime month) {
  final counts = moodCounts(entries, month);
  if (counts.isEmpty) {
    return 'Ton jardin attend sa première graine. '
        'Note ton humeur dans le journal pour la planter 🌱';
  }

  final dominant = dominantMood(entries, month)!;
  final parts = <String>[];
  switch (dominant) {
    case 'joie':
      parts.add('Ce mois-ci, le soleil a souvent brillé dans ton jardin ☀️.');
      break;
    case 'gratitude':
      parts.add("Ce mois-ci, ton jardin s'est couvert de fleurs de gratitude 🌸.");
      break;
    case 'calme':
      parts.add('Ce mois-ci, ton jardin a respiré tranquillement 🍃.');
      break;
    case 'tristesse':
      parts.add("Ce mois-ci, la pluie est souvent venue arroser ton jardin 🌧️. "
          "Et c'est elle qui fait pousser les racines.");
      break;
    default:
      parts.add('Ce mois-ci, des nuages sont passés ☁️, '
          'mais ton jardin a continué de pousser.');
  }
  if (dominant != 'tristesse' && counts.containsKey('tristesse')) {
    parts.add('Il y a eu un peu de pluie, mais elle a nourri la terre.');
  }
  if (dominant != 'joie' && counts.containsKey('joie')) {
    parts.add('Le soleil est aussi passé par là.');
  }
  if (dominant != 'gratitude' && counts.containsKey('gratitude')) {
    parts.add('Quelques fleurs de gratitude ont éclos au fil des jours.');
  }
  parts.add('Chaque jour, quelque chose a poussé. '
      'Ton jardin ne juge pas : il raconte simplement ton mois 💚');
  return parts.join(' ');
}

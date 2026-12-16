/// Une humeur possible : emoji du journal + éléments du jardin.
class Mood {
  final String key;
  final String label;
  final String emoji; // choisi dans le journal
  final String weather; // élément météo/fleur dans le jardin
  final String plant; // plante qui pousse

  const Mood(this.key, this.label, this.emoji, this.weather, this.plant);
}

const List<Mood> moods = [
  Mood('joie', 'Joie', '😊', '☀️', '🌻'),
  Mood('gratitude', 'Gratitude', '🥰', '🌸', '🌷'),
  Mood('calme', 'Calme', '😌', '🍃', '🌿'),
  Mood('tristesse', 'Tristesse', '😢', '🌧️', '🌱'),
  Mood('inquietude', 'Inquiétude', '😟', '☁️', '🌾'),
];

Mood moodByKey(String key) =>
    moods.firstWhere((m) => m.key == key, orElse: () => moods[2]);

/// Une entrée du journal : un jour, une humeur, une note facultative.
class MoodEntry {
  final String date; // "2026-11-09"
  final String moodKey;
  final String? note; // String? = peut être null (Null Safety)

  MoodEntry({required this.date, required this.moodKey, this.note});

  Map<String, dynamic> toJson() => {'date': date, 'mood': moodKey, 'note': note};

  factory MoodEntry.fromJson(Map<String, dynamic> json) => MoodEntry(
        date: json['date'] as String,
        moodKey: json['mood'] as String,
        note: json['note'] as String?,
      );
}

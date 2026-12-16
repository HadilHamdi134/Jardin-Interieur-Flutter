import 'package:flutter_test/flutter_test.dart';
import 'package:jardin_interieur/models/mood.dart';
import 'package:jardin_interieur/utils/dates.dart';
import 'package:jardin_interieur/utils/garden_story.dart';

void main() {
  group('MoodEntry', () {
    test('toJson puis fromJson redonne la même entrée', () {
      final entry = MoodEntry(date: '2026-11-09', moodKey: 'joie', note: 'Belle journée');
      final copy = MoodEntry.fromJson(entry.toJson());
      expect(copy.date, entry.date);
      expect(copy.moodKey, entry.moodKey);
      expect(copy.note, entry.note);
    });

    test('la note est facultative', () {
      final copy = MoodEntry.fromJson(
          MoodEntry(date: '2026-11-09', moodKey: 'calme').toJson());
      expect(copy.note, isNull);
    });

    test('une humeur inconnue retombe sur « calme »', () {
      expect(moodByKey('inconnue').key, 'calme');
    });
  });

  group('dates', () {
    test('dateKey et prettyKey', () {
      expect(dateKey(DateTime(2026, 11, 9)), '2026-11-09');
      expect(prettyKey('2026-11-09'), '9 novembre 2026');
    });
  });

  group('garden_story', () {
    final nov = DateTime(2026, 11);

    test('jardin vide : message d\'attente, sans humeur dominante', () {
      expect(dominantMood([], nov), isNull);
      expect(gardenStory([], nov), contains('première graine'));
    });

    test('humeur dominante et comptage par mois', () {
      final entries = [
        MoodEntry(date: '2026-11-01', moodKey: 'joie'),
        MoodEntry(date: '2026-11-02', moodKey: 'joie'),
        MoodEntry(date: '2026-11-03', moodKey: 'tristesse'),
        MoodEntry(date: '2026-10-30', moodKey: 'calme'), // autre mois : ignoré
      ];
      expect(dominantMood(entries, nov), 'joie');
      expect(moodCounts(entries, nov), {'joie': 2, 'tristesse': 1});
    });
  });
}

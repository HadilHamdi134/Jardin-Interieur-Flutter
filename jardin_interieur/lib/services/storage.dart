import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/mood.dart';

/// Sauvegarde locale sur le téléphone (rien n'est envoyé sur Internet).
class Storage {
  static const _moodsKey = 'mood_entries';
  static const _habitsKey = 'habits_done';
  static const _personalityKey = 'personality_result';
  static const _nameKey = 'user_name';

  // ---------- Humeurs ----------
  static Future<List<MoodEntry>> loadMoods() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_moodsKey);
    if (raw == null) return [];
    final list = jsonDecode(raw) as List<dynamic>;
    return list
        .map((e) => MoodEntry.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  static Future<void> saveMood(MoodEntry entry) async {
    final entries = await loadMoods();
    entries.removeWhere((e) => e.date == entry.date); // 1 humeur par jour
    entries.add(entry);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _moodsKey,
      jsonEncode(entries.map((e) => e.toJson()).toList()),
    );
  }

  /// Supprime l'entrée d'un jour (l'appelant doit avoir demandé confirmation).
  static Future<void> deleteMood(String date) async {
    final entries = await loadMoods();
    entries.removeWhere((e) => e.date == date);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _moodsKey,
      jsonEncode(entries.map((e) => e.toJson()).toList()),
    );
  }

  /// Vide tout le jardin (l'appelant doit avoir demandé confirmation).
  static Future<void> clearMoods() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_moodsKey);
  }

  // ---------- Prénom affiché sur l'accueil et le profil ----------
  static const defaultName = 'Hadil';

  static Future<String> loadName() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_nameKey) ?? defaultName;
  }

  static Future<void> saveName(String name) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_nameKey, name.trim().isEmpty ? defaultName : name.trim());
  }

  // ---------- Habitudes : date -> liste des habitudes faites ----------
  static Future<Map<String, List<String>>> loadHabits() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_habitsKey);
    if (raw == null) return {};
    final map = jsonDecode(raw) as Map<String, dynamic>;
    return map.map((day, list) => MapEntry(
          day,
          (list as List<dynamic>).map((e) => e.toString()).toList(),
        ));
  }

  static Future<void> saveHabits(Map<String, List<String>> data) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_habitsKey, jsonEncode(data));
  }

  // ---------- Test de personnalité ----------
  static Future<String?> loadPersonality() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_personalityKey);
  }

  static Future<void> savePersonality(String key) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_personalityKey, key);
  }
}

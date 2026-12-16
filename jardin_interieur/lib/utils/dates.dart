const List<String> monthNames = [
  'janvier', 'février', 'mars', 'avril', 'mai', 'juin',
  'juillet', 'août', 'septembre', 'octobre', 'novembre', 'décembre',
];

/// Transforme une date en clé texte "2026-11-09" (sert d'identifiant du jour).
String dateKey(DateTime d) {
  final m = d.month.toString().padLeft(2, '0');
  final day = d.day.toString().padLeft(2, '0');
  return '${d.year}-$m-$day';
}

String prettyDate(DateTime d) => '${d.day} ${monthNames[d.month - 1]} ${d.year}';

/// Transforme "2026-11-09" en "9 novembre 2026".
String prettyKey(String key) {
  final p = key.split('-');
  return '${int.parse(p[2])} ${monthNames[int.parse(p[1]) - 1]} ${p[0]}';
}

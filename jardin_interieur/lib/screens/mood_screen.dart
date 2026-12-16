import 'package:flutter/material.dart';

import 'new_entry_screen.dart';

/// Ancien écran « Mon humeur du jour » : il reprend maintenant le nouveau
/// design via [NewEntryScreen] (même logique : une humeur par jour, note facultative).
class MoodScreen extends StatelessWidget {
  final VoidCallback onSaved;

  const MoodScreen({super.key, required this.onSaved});

  @override
  Widget build(BuildContext context) => NewEntryScreen(onSaved: onSaved);
}

import 'dart:async';

import 'package:flutter/material.dart';

/// Rappels de pause : un Timer affiche un message à intervalle régulier
/// tant que l'application est ouverte.
class ReminderService {
  static final GlobalKey<ScaffoldMessengerState> messengerKey =
      GlobalKey<ScaffoldMessengerState>();

  static Timer? _timer;
  static bool enabled = false;
  static int minutes = 30;

  static void setEnabled(bool value) {
    enabled = value;
    _restart();
  }

  static void setInterval(int value) {
    minutes = value;
    if (enabled) _restart();
  }

  static void _restart() {
    _timer?.cancel();
    if (!enabled) return;
    _timer = Timer.periodic(Duration(minutes: minutes), (_) {
      messengerKey.currentState?.showSnackBar(
        const SnackBar(
          content: Text('🌿 Petite pause : ferme les yeux et respire profondément.'),
          duration: Duration(seconds: 10),
        ),
      );
    });
  }
}

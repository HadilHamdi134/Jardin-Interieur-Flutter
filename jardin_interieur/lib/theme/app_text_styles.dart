import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

/// Styles de texte : serif élégant pour les titres, sans-serif pour le reste.
class AppText {
  AppText._();

  /// Titres (DM Serif Display).
  static TextStyle serif(
    double size, {
    Color color = AppColors.ink,
    double height = 1.15,
    double letterSpacing = 0,
  }) =>
      GoogleFonts.dmSerifDisplay(
        fontSize: size,
        color: color,
        height: height,
        letterSpacing: letterSpacing,
      );

  /// Texte courant et boutons (Inter).
  static TextStyle sans(
    double size, {
    FontWeight weight = FontWeight.w400,
    Color color = AppColors.ink,
    double height = 1.45,
    double letterSpacing = 0,
  }) =>
      GoogleFonts.inter(
        fontSize: size,
        fontWeight: weight,
        color: color,
        height: height,
        letterSpacing: letterSpacing,
      );

  /// Petit libellé en MAJUSCULES espacées (le texte doit être passé en majuscules).
  static TextStyle label({Color color = AppColors.muted, double size = 11}) =>
      sans(size, weight: FontWeight.w500, color: color, letterSpacing: 1.4);

  static TextStyle get body => sans(14, color: AppColors.muted);
  static TextStyle get bodyStrong => sans(14, weight: FontWeight.w600);
}

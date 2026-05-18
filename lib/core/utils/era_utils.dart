import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../enums/era.dart';

class EraUtils {
  EraUtils._();

  /// One-line flavor description used in Gemini prompts and (optionally)
  /// era-transition splash text.
  static String eraFlavor(Era era) => switch (era) {
        Era.medieval => 'knights, castles, sorcery and steel',
        Era.industrial => 'factories, steam engines, and revolution',
        Era.modern => 'cities, technology, and hidden shadows',
      };

  /// Accent color matched to the era backdrop — used for era badges,
  /// transition flashes, and stat-bar accents on the game screen.
  static Color eraAccentColor(Era era) => switch (era) {
        Era.medieval => AppColors.goldPrimary,
        Era.industrial => AppColors.fireOrange,
        Era.modern => AppColors.iceTeal,
      };
}

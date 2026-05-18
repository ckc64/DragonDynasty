import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

class StatUtils {
  StatUtils._();

  /// Returns the display color for a stat bar based on its value.
  /// Critical (≤20) → red flash, low (≤40) → orange warning, otherwise
  /// the stat's own [defaultColor]. [statKey] is reserved for future
  /// per-stat overrides.
  static Color statBarColor({
    required String statKey,
    required int value,
    required Color defaultColor,
  }) {
    if (value <= 20) return AppColors.badgeRed;
    if (value <= 40) return AppColors.fireOrange;
    return defaultColor;
  }

  /// Maps a stat value in `[0, 100]` to a segment count in `[0, 10]` for
  /// the pixel-block stat bar widget.
  static int segmentCount(int value) => (value.clamp(0, 100) / 10).floor();
}

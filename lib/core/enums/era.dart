import 'package:flutter/material.dart';

import '../constants/app_constants.dart';

enum Era { medieval, industrial, modern }

extension EraExt on Era {
  String get displayName {
    switch (this) {
      case Era.medieval:
        return 'Medieval';
      case Era.industrial:
        return 'Industrial';
      case Era.modern:
        return 'Modern';
    }
  }

  String get backgroundAsset {
    switch (this) {
      case Era.medieval:
        return '${AppConstants.backgroundsPath}medieval_era_bg.png';
      case Era.industrial:
        return '${AppConstants.backgroundsPath}industrial_era_bg.png';
      case Era.modern:
        return '${AppConstants.backgroundsPath}modern_era_bg.png';
    }
  }

  IconData get icon {
    switch (this) {
      case Era.medieval:
        return Icons.castle;
      case Era.industrial:
        return Icons.factory;
      case Era.modern:
        return Icons.location_city;
    }
  }
}

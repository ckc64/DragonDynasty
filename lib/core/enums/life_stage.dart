import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

enum LifeStage { egg, hatchling, adult, ancient }

extension LifeStageExt on LifeStage {
  String get displayName {
    switch (this) {
      case LifeStage.egg:
        return 'Egg';
      case LifeStage.hatchling:
        return 'Hatchling';
      case LifeStage.adult:
        return 'Adult';
      case LifeStage.ancient:
        return 'Ancient';
    }
  }

  Color get badgeColor {
    switch (this) {
      case LifeStage.egg:
        return AppColors.stoneLight;
      case LifeStage.hatchling:
        return AppColors.statGreen;
      case LifeStage.adult:
        return AppColors.shadowPurple;
      case LifeStage.ancient:
        return AppColors.goldPrimary;
    }
  }
}

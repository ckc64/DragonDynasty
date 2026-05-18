import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

import '../constants/app_colors.dart';

part 'life_stage.g.dart';

@HiveType(typeId: 2)
enum LifeStage {
  @HiveField(0)
  egg,
  @HiveField(1)
  hatchling,
  @HiveField(2)
  adult,
  @HiveField(3)
  ancient,
}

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

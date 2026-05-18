import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

import '../constants/app_colors.dart';
import '../constants/app_constants.dart';

part 'dragon_type.g.dart';

@HiveType(typeId: 1)
enum DragonType {
  @HiveField(0)
  fire,
  @HiveField(1)
  ice,
  @HiveField(2)
  shadow,
}

extension DragonTypeExt on DragonType {
  String get displayName {
    switch (this) {
      case DragonType.fire:
        return 'Fire';
      case DragonType.ice:
        return 'Ice';
      case DragonType.shadow:
        return 'Shadow';
    }
  }

  Color get glowColor {
    switch (this) {
      case DragonType.fire:
        return AppColors.fireOrange;
      case DragonType.ice:
        return AppColors.iceTeal;
      case DragonType.shadow:
        return AppColors.shadowPurple;
    }
  }

  String get cardAsset {
    switch (this) {
      case DragonType.fire:
        return '${AppConstants.uiPath}fire_dragon_card.png';
      case DragonType.ice:
        return '${AppConstants.uiPath}ice_dragon_card.png';
      case DragonType.shadow:
        return '${AppConstants.uiPath}shadow_dragon_card.png';
    }
  }
}

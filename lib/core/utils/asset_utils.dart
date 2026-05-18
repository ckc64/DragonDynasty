import '../constants/app_constants.dart';
import '../enums/dragon_type.dart';
import '../enums/era.dart';
import '../enums/life_stage.dart';
import '../enums/scene_tile.dart';

class AssetUtils {
  AssetUtils._();

  static String getDragonAvatarPath(DragonType type, LifeStage stage) {
    if (stage == LifeStage.egg) {
      return '${AppConstants.dragonsPath}dragon_egg.png';
    }
    return '${AppConstants.dragonsPath}${type.name}_dragon_${stage.name}.png';
  }

  static String getEraBackgroundPath(Era era) =>
      '${AppConstants.backgroundsPath}${era.name}_era_bg.png';

  static String getDragonCardPath(DragonType type) =>
      '${AppConstants.uiPath}${type.name}_dragon_card.png';

  static String getFallenDragonPath(DragonType type) =>
      '${AppConstants.dragonsPath}${type.name}_dragon_fallen.png';

  static String getScenePath(SceneTile scene) =>
      '${AppConstants.scenesPath}${scene.fileName}.png';

  static LifeStage getLifeStageFromAge(int age) {
    if (age <= 0) return LifeStage.egg;
    if (age < AppConstants.adultMinAge) return LifeStage.hatchling;
    if (age < AppConstants.ancientMinAge) return LifeStage.adult;
    return LifeStage.ancient;
  }

  static Era getEraFromAge(int age) {
    if (age < AppConstants.industrialMinAge) return Era.medieval;
    if (age < AppConstants.modernMinAge) return Era.industrial;
    return Era.modern;
  }
}

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive/hive.dart';

import '../core/constants/app_constants.dart';
import '../core/enums/dragon_type.dart';
import '../core/enums/era.dart';
import '../core/enums/life_stage.dart';

part 'player_model.freezed.dart';
part 'player_model.g.dart';

@freezed
class PlayerModel with _$PlayerModel {
  const PlayerModel._();

  @HiveType(typeId: 0, adapterName: 'PlayerModelAdapter')
  const factory PlayerModel({
    @HiveField(0) required String name,
    @HiveField(1) required DragonType dragonType,
    @HiveField(2) required Era era,
    @HiveField(3) required int age,
    @HiveField(4) required LifeStage lifeStage,
    @HiveField(5) required int strength,
    @HiveField(6) required int stealth,
    @HiveField(7) required int wisdom,
    @HiveField(8) required int fear,
    @HiveField(9) required int hoard,
    @HiveField(10) required int turnCount,
    @HiveField(11) required bool isAlive,
    @HiveField(12) String? causeOfDeath,
  }) = _PlayerModel;

  factory PlayerModel.initial({
    required String name,
    required DragonType dragonType,
    required Era era,
  }) {
    final base = AppConstants.dragonBaseStats[dragonType.name]!;
    return PlayerModel(
      name: name,
      dragonType: dragonType,
      era: era,
      age: 0,
      lifeStage: LifeStage.egg,
      strength: base['strength']!,
      stealth: base['stealth']!,
      wisdom: base['wisdom']!,
      fear: base['fear']!,
      hoard: base['hoard']!,
      turnCount: 0,
      isAlive: true,
      causeOfDeath: null,
    );
  }

  factory PlayerModel.fromJson(Map<String, dynamic> json) =>
      _$PlayerModelFromJson(json);
}

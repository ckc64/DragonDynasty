import 'package:freezed_annotation/freezed_annotation.dart';

import '../../core/enums/dragon_type.dart';
import '../../core/enums/era.dart';
import '../../models/player_model.dart';

part 'player_event.freezed.dart';

@freezed
sealed class PlayerEvent with _$PlayerEvent {
  const factory PlayerEvent.initialized({
    required String name,
    required DragonType dragonType,
    required Era era,
  }) = PlayerInitialized;

  const factory PlayerEvent.statsUpdated({
    required int strengthDelta,
    required int stealthDelta,
    required int wisdomDelta,
    required int fearDelta,
    required int hoardDelta,
  }) = PlayerStatsUpdated;

  const factory PlayerEvent.ageAdvanced({
    required int years,
  }) = PlayerAgeAdvanced;

  const factory PlayerEvent.died({
    required String causeOfDeath,
  }) = PlayerDied;

  const factory PlayerEvent.turnIncremented() = PlayerTurnIncremented;

  const factory PlayerEvent.reset() = PlayerReset;

  const factory PlayerEvent.playerReplaced({
    required PlayerModel player,
  }) = PlayerReplaced;
}

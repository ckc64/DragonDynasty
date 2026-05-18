import 'package:freezed_annotation/freezed_annotation.dart';

import '../../core/enums/dragon_type.dart';
import '../../core/enums/era.dart';
import '../../models/choice_model.dart';
import '../../models/outcome_model.dart';

part 'game_event.freezed.dart';

@freezed
sealed class GameEvent with _$GameEvent {
  const factory GameEvent.started() = GameStarted;

  const factory GameEvent.dragonConfirmed({
    required String name,
    required DragonType dragonType,
    required Era era,
  }) = GameDragonConfirmed;

  const factory GameEvent.turnBegan() = GameTurnBegan;

  const factory GameEvent.choiceMade({
    required ChoiceModel choice,
  }) = GameChoiceMade;

  const factory GameEvent.outcomeContinued({
    required OutcomeModel outcome,
  }) = GameOutcomeContinued;

  const factory GameEvent.summaryRequested() = GameSummaryRequested;

  const factory GameEvent.restarted() = GameRestarted;
}

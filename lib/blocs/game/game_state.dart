import 'package:freezed_annotation/freezed_annotation.dart';

import '../../core/enums/dragon_type.dart';
import '../../core/enums/life_stage.dart';
import '../../models/event_model.dart';
import '../../models/outcome_model.dart';
import '../../models/player_model.dart';

part 'game_state.freezed.dart';

@freezed
sealed class GameState with _$GameState {
  const factory GameState.initial() = GameInitial;

  const factory GameState.selectingDragon() = GameSelectingDragon;

  const factory GameState.creatingCharacter({
    required DragonType selectedType,
  }) = GameCreatingCharacter;

  const factory GameState.loadingTurn() = GameLoadingTurn;

  const factory GameState.awaitingChoice({
    required EventModel event,
  }) = GameAwaitingChoice;

  const factory GameState.resolvingChoice() = GameResolvingChoice;

  const factory GameState.showingOutcome({
    required OutcomeModel outcome,
    required int previousAge,
    required int newAge,
    required LifeStage previousLifeStage,
    required LifeStage newLifeStage,
  }) = GameShowingOutcome;

  const factory GameState.gameOver({
    required PlayerModel player,
  }) = GameGameOver;

  const factory GameState.loadingSummary() = GameLoadingSummary;

  const factory GameState.showingSummary({
    required PlayerModel player,
    required String epitaphText,
  }) = GameShowingSummary;

  const factory GameState.error({
    required String message,
  }) = GameError;
}

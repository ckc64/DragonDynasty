import 'package:freezed_annotation/freezed_annotation.dart';

import 'event_model.dart';
import 'outcome_model.dart';

part 'game_state_model.freezed.dart';
part 'game_state_model.g.dart';

enum GamePhase {
  idle,
  loadingEvent,
  awaitingChoice,
  loadingOutcome,
  showingOutcome,
  gameOver,
  summary,
}

@freezed
class GameStateModel with _$GameStateModel {
  const GameStateModel._();

  const factory GameStateModel({
    @Default(GamePhase.idle) GamePhase phase,
    EventModel? currentEvent,
    OutcomeModel? lastOutcome,
    String? selectedChoiceId,
    @Default(false) bool isLoadingEvent,
    @Default(false) bool isLoadingOutcome,
    String? errorMessage,
  }) = _GameStateModel;

  factory GameStateModel.initial() => const GameStateModel();

  factory GameStateModel.fromJson(Map<String, dynamic> json) =>
      _$GameStateModelFromJson(json);
}

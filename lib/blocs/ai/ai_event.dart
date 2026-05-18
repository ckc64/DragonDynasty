import 'package:freezed_annotation/freezed_annotation.dart';

import '../../models/choice_model.dart';
import '../../models/event_model.dart';
import '../../models/player_model.dart';
import '../../models/turn_record.dart';

part 'ai_event.freezed.dart';

@freezed
sealed class AIEvent with _$AIEvent {
  const factory AIEvent.eventRequested({
    required PlayerModel player,
    @Default(<TurnRecord>[]) List<TurnRecord> recentHistory,
  }) = AIEventRequested;

  const factory AIEvent.choiceSubmitted({
    required PlayerModel player,
    required EventModel event,
    required ChoiceModel choice,
  }) = AIChoiceSubmitted;

  const factory AIEvent.summaryRequested({
    required PlayerModel player,
  }) = AISummaryRequested;

  const factory AIEvent.cleared() = AICleared;
}

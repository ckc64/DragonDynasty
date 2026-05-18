import 'package:freezed_annotation/freezed_annotation.dart';

import '../../models/event_model.dart';
import '../../models/outcome_model.dart';

part 'ai_state.freezed.dart';

@freezed
sealed class AIState with _$AIState {
  const factory AIState.idle() = AIIdle;

  const factory AIState.loadingEvent() = AILoadingEvent;

  const factory AIState.eventReady({
    required EventModel event,
  }) = AIEventReady;

  const factory AIState.loadingOutcome() = AILoadingOutcome;

  const factory AIState.outcomeReady({
    required OutcomeModel outcome,
  }) = AIOutcomeReady;

  const factory AIState.loadingSummary() = AILoadingSummary;

  const factory AIState.summaryReady({
    required String epitaphText,
  }) = AISummaryReady;

  const factory AIState.error({
    required String message,
  }) = AIError;
}

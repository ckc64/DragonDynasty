// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_state_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GameStateModelImpl _$$GameStateModelImplFromJson(Map<String, dynamic> json) =>
    _$GameStateModelImpl(
      phase: $enumDecodeNullable(_$GamePhaseEnumMap, json['phase']) ??
          GamePhase.idle,
      currentEvent: json['currentEvent'] == null
          ? null
          : EventModel.fromJson(json['currentEvent'] as Map<String, dynamic>),
      lastOutcome: json['lastOutcome'] == null
          ? null
          : OutcomeModel.fromJson(json['lastOutcome'] as Map<String, dynamic>),
      selectedChoiceId: json['selectedChoiceId'] as String?,
      isLoadingEvent: json['isLoadingEvent'] as bool? ?? false,
      isLoadingOutcome: json['isLoadingOutcome'] as bool? ?? false,
      errorMessage: json['errorMessage'] as String?,
    );

Map<String, dynamic> _$$GameStateModelImplToJson(
        _$GameStateModelImpl instance) =>
    <String, dynamic>{
      'phase': _$GamePhaseEnumMap[instance.phase]!,
      'currentEvent': instance.currentEvent,
      'lastOutcome': instance.lastOutcome,
      'selectedChoiceId': instance.selectedChoiceId,
      'isLoadingEvent': instance.isLoadingEvent,
      'isLoadingOutcome': instance.isLoadingOutcome,
      'errorMessage': instance.errorMessage,
    };

const _$GamePhaseEnumMap = {
  GamePhase.idle: 'idle',
  GamePhase.loadingEvent: 'loadingEvent',
  GamePhase.awaitingChoice: 'awaitingChoice',
  GamePhase.loadingOutcome: 'loadingOutcome',
  GamePhase.showingOutcome: 'showingOutcome',
  GamePhase.gameOver: 'gameOver',
  GamePhase.summary: 'summary',
};

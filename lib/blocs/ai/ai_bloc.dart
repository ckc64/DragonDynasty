import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../services/gemini_service.dart';
import 'ai_event.dart';
import 'ai_state.dart';

class AIBloc extends Bloc<AIEvent, AIState> {
  AIBloc({GeminiService? gemini})
      : _gemini = gemini ?? GeminiService.instance,
        super(const AIState.idle()) {
    on<AIEventRequested>(_onEventRequested);
    on<AIChoiceSubmitted>(_onChoiceSubmitted);
    on<AISummaryRequested>(_onSummaryRequested);
    on<AICleared>(_onCleared);
  }

  final GeminiService _gemini;

  Future<void> _onEventRequested(
    AIEventRequested event,
    Emitter<AIState> emit,
  ) async {
    emit(const AIState.loadingEvent());
    try {
      final p = event.player;
      final generatedEvent = await _gemini.generateEvent(
        dragonName: p.name,
        dragonType: p.dragonType.name,
        era: p.era.name,
        age: p.age,
        lifeStage: p.lifeStage.name,
        strength: p.strength,
        stealth: p.stealth,
        wisdom: p.wisdom,
        fear: p.fear,
        hoard: p.hoard,
        recentHistory: event.recentHistory,
      );
      emit(AIState.eventReady(event: generatedEvent));
      log(
        'Event generated: ${generatedEvent.title}',
        name: 'dragon.ai',
      );
    } on GeminiException catch (e) {
      log('AIBloc event error: $e', name: 'dragon.ai');
      emit(AIState.error(message: e.message));
    } catch (e) {
      log('AIBloc unexpected error: $e', name: 'dragon.ai');
      emit(AIState.error(message: 'Unexpected error: $e'));
    }
  }

  Future<void> _onChoiceSubmitted(
    AIChoiceSubmitted event,
    Emitter<AIState> emit,
  ) async {
    emit(const AIState.loadingOutcome());
    try {
      final p = event.player;
      final c = event.choice;
      final outcome = await _gemini.resolveChoice(
        dragonName: p.name,
        dragonType: p.dragonType.name,
        era: p.era.name,
        age: p.age,
        lifeStage: p.lifeStage.name,
        strength: p.strength,
        stealth: p.stealth,
        wisdom: p.wisdom,
        fear: p.fear,
        hoard: p.hoard,
        eventTitle: event.event.title,
        eventDescription: event.event.description,
        choiceText: c.text,
        strengthChange: c.strengthChange,
        stealthChange: c.stealthChange,
        wisdomChange: c.wisdomChange,
        fearChange: c.fearChange,
        hoardChange: c.hoardChange,
      );
      emit(AIState.outcomeReady(outcome: outcome));
      log(
        'Outcome generated, causeOfDeath: ${outcome.causeOfDeath ?? "none"}',
        name: 'dragon.ai',
      );
    } on GeminiException catch (e) {
      log('AIBloc choice error: $e', name: 'dragon.ai');
      emit(AIState.error(message: e.message));
    } catch (e) {
      log('AIBloc unexpected error: $e', name: 'dragon.ai');
      emit(AIState.error(message: 'Unexpected error: $e'));
    }
  }

  Future<void> _onSummaryRequested(
    AISummaryRequested event,
    Emitter<AIState> emit,
  ) async {
    emit(const AIState.loadingSummary());
    try {
      final p = event.player;
      final epitaph = await _gemini.generateSummary(
        dragonName: p.name,
        dragonType: p.dragonType.name,
        era: p.era.name,
        age: p.age,
        lifeStage: p.lifeStage.name,
        strength: p.strength,
        stealth: p.stealth,
        wisdom: p.wisdom,
        fear: p.fear,
        hoard: p.hoard,
        turnCount: p.turnCount,
        causeOfDeath: p.causeOfDeath ?? 'Unknown',
      );
      emit(AIState.summaryReady(epitaphText: epitaph));
      log('Summary generated', name: 'dragon.ai');
    } on GeminiException catch (e) {
      log('AIBloc summary error: $e', name: 'dragon.ai');
      emit(AIState.error(message: e.message));
    } catch (e) {
      log('AIBloc unexpected error: $e', name: 'dragon.ai');
      emit(AIState.error(message: 'Unexpected error: $e'));
    }
  }

  void _onCleared(AICleared event, Emitter<AIState> emit) {
    emit(const AIState.idle());
  }
}

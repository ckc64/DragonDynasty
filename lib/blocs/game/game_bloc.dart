import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../engine/game_engine.dart';
import '../../models/turn_record.dart';
import '../ai/ai_bloc.dart';
import '../ai/ai_event.dart';
import '../ai/ai_state.dart';
import '../player/player_bloc.dart';
import '../player/player_event.dart';
import '../player/player_state.dart';
import 'game_event.dart';
import 'game_state.dart';

class GameBloc extends Bloc<GameEvent, GameState> {
  GameBloc({
    required this.playerBloc,
    required this.aiBloc,
  }) : super(const GameState.initial()) {
    on<GameStarted>(_onStarted);
    on<GameDragonConfirmed>(_onDragonConfirmed);
    on<GameTurnBegan>(_onTurnBegan);
    on<GameChoiceMade>(_onChoiceMade);
    on<GameOutcomeContinued>(_onOutcomeContinued);
    on<GameSummaryRequested>(_onSummaryRequested);
    on<GameRestarted>(_onRestarted);
  }

  final PlayerBloc playerBloc;
  final AIBloc aiBloc;

  static const Duration _aiTimeout = Duration(seconds: 30);

  /// Rolling buffer of the most recent turns. Threaded into every
  /// `AIEvent.eventRequested` so Gemini can write a connected story
  /// instead of disjoint one-shots. Capped at [_historyCap] entries.
  final List<TurnRecord> _history = [];
  static const int _historyCap = 5;

  void _onStarted(GameStarted event, Emitter<GameState> emit) {
    emit(const GameState.selectingDragon());
    log('Game started — selecting dragon', name: 'dragon.game');
  }

  void _onDragonConfirmed(
    GameDragonConfirmed event,
    Emitter<GameState> emit,
  ) {
    playerBloc.add(PlayerEvent.initialized(
      name: event.name,
      dragonType: event.dragonType,
      era: event.era,
    ));
    log(
      'Dragon confirmed: ${event.name} (${event.dragonType.name}, ${event.era.name})',
      name: 'dragon.game',
    );
    add(const GameEvent.turnBegan());
  }

  Future<void> _onTurnBegan(
    GameTurnBegan event,
    Emitter<GameState> emit,
  ) async {
    final playerState = playerBloc.state;
    if (playerState is! PlayerActive) {
      emit(const GameState.error(message: 'No active player'));
      return;
    }

    emit(const GameState.loadingTurn());

    final terminalFuture = aiBloc.stream
        .firstWhere((s) => s is AIEventReady || s is AIError)
        .timeout(
      _aiTimeout,
      onTimeout: () =>
          const AIState.error(message: 'Event generation timed out'),
    );

    aiBloc.add(AIEvent.eventRequested(
      player: playerState.player,
      recentHistory: List.unmodifiable(_history),
    ));

    final terminal = await terminalFuture;

    if (terminal is AIEventReady) {
      emit(GameState.awaitingChoice(event: terminal.event));
    } else if (terminal is AIError) {
      emit(GameState.error(message: terminal.message));
    } else {
      emit(const GameState.error(message: 'Unexpected AI state'));
    }
  }

  Future<void> _onChoiceMade(
    GameChoiceMade event,
    Emitter<GameState> emit,
  ) async {
    final playerState = playerBloc.state;
    if (playerState is! PlayerActive) {
      emit(const GameState.error(message: 'No active player'));
      return;
    }

    final aiState = aiBloc.state;
    if (aiState is! AIEventReady) {
      emit(const GameState.error(message: 'No event available for choice'));
      return;
    }

    emit(const GameState.resolvingChoice());

    final terminalFuture = aiBloc.stream
        .firstWhere((s) => s is AIOutcomeReady || s is AIError)
        .timeout(
      _aiTimeout,
      onTimeout: () =>
          const AIState.error(message: 'Outcome generation timed out'),
    );

    aiBloc.add(AIEvent.choiceSubmitted(
      player: playerState.player,
      event: aiState.event,
      choice: event.choice,
    ));

    final terminal = await terminalFuture;

    if (terminal is AIOutcomeReady) {
      final p = playerState.player;
      final newPlayer = GameEngine.applyOutcomeAndAdvance(p, terminal.outcome);
      playerBloc.add(PlayerEvent.playerReplaced(player: newPlayer));

      // Append this resolved turn to the rolling history so the next
      // Gemini call can write a connected continuation.
      _history.add(TurnRecord(
        eventTitle: aiState.event.title,
        choiceText: event.choice.text,
        outcomeText: terminal.outcome.narrativeText,
        ageAtTurn: p.age,
      ));
      while (_history.length > _historyCap) {
        _history.removeAt(0);
      }

      emit(GameState.showingOutcome(
        outcome: terminal.outcome,
        previousAge: p.age,
        newAge: newPlayer.age,
        previousLifeStage: p.lifeStage,
        newLifeStage: newPlayer.lifeStage,
      ));
      log(
        'Choice resolved: previousAge=${p.age} newAge=${newPlayer.age} '
        'stage=${p.lifeStage.name}→${newPlayer.lifeStage.name} '
        'alive=${newPlayer.isAlive}',
        name: 'dragon.game',
      );
    } else if (terminal is AIError) {
      emit(GameState.error(message: terminal.message));
    } else {
      emit(const GameState.error(message: 'Unexpected AI state'));
    }
  }

  void _onOutcomeContinued(
    GameOutcomeContinued event,
    Emitter<GameState> emit,
  ) {
    final playerState = playerBloc.state;
    if (playerState is PlayerDead) {
      emit(GameState.gameOver(player: playerState.player));
      log(
        'Game over: ${playerState.player.causeOfDeath ?? "unknown"}',
        name: 'dragon.game',
      );
      return;
    }

    if (playerState is PlayerActive) {
      aiBloc.add(const AIEvent.cleared());
      add(const GameEvent.turnBegan());
      return;
    }

    emit(const GameState.error(message: 'No player to continue'));
  }

  Future<void> _onSummaryRequested(
    GameSummaryRequested event,
    Emitter<GameState> emit,
  ) async {
    final playerState = playerBloc.state;
    if (playerState is! PlayerDead) {
      emit(const GameState.error(
        message: 'Cannot summarize a living dragon',
      ));
      return;
    }

    emit(const GameState.loadingSummary());

    final terminalFuture = aiBloc.stream
        .firstWhere((s) => s is AISummaryReady || s is AIError)
        .timeout(
      _aiTimeout,
      onTimeout: () =>
          const AIState.error(message: 'Summary generation timed out'),
    );

    aiBloc.add(AIEvent.summaryRequested(player: playerState.player));

    final terminal = await terminalFuture;

    if (terminal is AISummaryReady) {
      emit(GameState.showingSummary(
        player: playerState.player,
        epitaphText: terminal.epitaphText,
      ));
      log('Summary ready', name: 'dragon.game');
    } else if (terminal is AIError) {
      emit(GameState.error(message: terminal.message));
    } else {
      emit(const GameState.error(message: 'Unexpected AI state'));
    }
  }

  void _onRestarted(GameRestarted event, Emitter<GameState> emit) {
    playerBloc.add(const PlayerEvent.reset());
    aiBloc.add(const AIEvent.cleared());
    _history.clear();
    emit(const GameState.initial());
    add(const GameEvent.started());
    log('Game restarted', name: 'dragon.game');
  }
}

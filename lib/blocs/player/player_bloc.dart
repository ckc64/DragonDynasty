import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/utils/asset_utils.dart';
import '../../models/player_model.dart';
import 'player_event.dart';
import 'player_state.dart';

class PlayerBloc extends Bloc<PlayerEvent, PlayerState> {
  PlayerBloc() : super(const PlayerState.initial()) {
    on<PlayerInitialized>(_onInitialized);
    on<PlayerStatsUpdated>(_onStatsUpdated);
    on<PlayerAgeAdvanced>(_onAgeAdvanced);
    on<PlayerDied>(_onDied);
    on<PlayerTurnIncremented>(_onTurnIncremented);
    on<PlayerReset>(_onReset);
    on<PlayerReplaced>(_onPlayerReplaced);
  }

  void _onInitialized(PlayerInitialized event, Emitter<PlayerState> emit) {
    final player = PlayerModel.initial(
      name: event.name,
      dragonType: event.dragonType,
      era: event.era,
    );
    emit(PlayerState.active(player: player));
    log(
      'Player initialized: ${event.name} (${event.dragonType.name})',
      name: 'dragon.player',
    );
  }

  void _onStatsUpdated(PlayerStatsUpdated event, Emitter<PlayerState> emit) {
    final current = state;
    if (current is! PlayerActive) return;

    final p = current.player;
    final updated = p.copyWith(
      strength: (p.strength + event.strengthDelta).clamp(0, 100),
      stealth: (p.stealth + event.stealthDelta).clamp(0, 100),
      wisdom: (p.wisdom + event.wisdomDelta).clamp(0, 100),
      fear: (p.fear + event.fearDelta).clamp(0, 100),
      hoard: (p.hoard + event.hoardDelta).clamp(0, 100),
    );
    emit(PlayerState.active(player: updated));
  }

  void _onAgeAdvanced(PlayerAgeAdvanced event, Emitter<PlayerState> emit) {
    final current = state;
    if (current is! PlayerActive) return;

    final p = current.player;
    final newAge = p.age + event.years;
    final newLifeStage = AssetUtils.getLifeStageFromAge(newAge);
    final newEra = AssetUtils.getEraFromAge(newAge);

    final updated = p.copyWith(
      age: newAge,
      lifeStage: newLifeStage,
      era: newEra,
    );
    emit(PlayerState.active(player: updated));
    log(
      'Age advanced to $newAge (${newLifeStage.name} / ${newEra.name})',
      name: 'dragon.player',
    );
  }

  void _onDied(PlayerDied event, Emitter<PlayerState> emit) {
    final current = state;
    if (current is! PlayerActive) return;

    final updated = current.player.copyWith(
      isAlive: false,
      causeOfDeath: event.causeOfDeath,
    );
    emit(PlayerState.dead(player: updated));
    log('Dragon died: ${event.causeOfDeath}', name: 'dragon.player');
  }

  void _onTurnIncremented(
    PlayerTurnIncremented event,
    Emitter<PlayerState> emit,
  ) {
    final current = state;
    if (current is! PlayerActive) return;

    final updated = current.player.copyWith(
      turnCount: current.player.turnCount + 1,
    );
    emit(PlayerState.active(player: updated));
  }

  void _onReset(PlayerReset event, Emitter<PlayerState> emit) {
    emit(const PlayerState.initial());
    log('Player reset', name: 'dragon.player');
  }

  void _onPlayerReplaced(PlayerReplaced event, Emitter<PlayerState> emit) {
    final p = event.player;
    if (p.isAlive) {
      emit(PlayerState.active(player: p));
    } else {
      emit(PlayerState.dead(player: p));
      log(
        'Player replaced as dead: ${p.causeOfDeath ?? "unknown"}',
        name: 'dragon.player',
      );
    }
  }
}

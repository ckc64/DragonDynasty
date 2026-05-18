import 'package:freezed_annotation/freezed_annotation.dart';

import '../../models/player_model.dart';

part 'player_state.freezed.dart';

@freezed
sealed class PlayerState with _$PlayerState {
  const factory PlayerState.initial() = PlayerInitial;

  const factory PlayerState.active({
    required PlayerModel player,
  }) = PlayerActive;

  const factory PlayerState.dead({
    required PlayerModel player,
  }) = PlayerDead;
}

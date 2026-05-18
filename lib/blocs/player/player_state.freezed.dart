// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'player_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$PlayerState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function(PlayerModel player) active,
    required TResult Function(PlayerModel player) dead,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(PlayerModel player)? active,
    TResult? Function(PlayerModel player)? dead,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(PlayerModel player)? active,
    TResult Function(PlayerModel player)? dead,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(PlayerInitial value) initial,
    required TResult Function(PlayerActive value) active,
    required TResult Function(PlayerDead value) dead,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(PlayerInitial value)? initial,
    TResult? Function(PlayerActive value)? active,
    TResult? Function(PlayerDead value)? dead,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(PlayerInitial value)? initial,
    TResult Function(PlayerActive value)? active,
    TResult Function(PlayerDead value)? dead,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PlayerStateCopyWith<$Res> {
  factory $PlayerStateCopyWith(
          PlayerState value, $Res Function(PlayerState) then) =
      _$PlayerStateCopyWithImpl<$Res, PlayerState>;
}

/// @nodoc
class _$PlayerStateCopyWithImpl<$Res, $Val extends PlayerState>
    implements $PlayerStateCopyWith<$Res> {
  _$PlayerStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$PlayerInitialImplCopyWith<$Res> {
  factory _$$PlayerInitialImplCopyWith(
          _$PlayerInitialImpl value, $Res Function(_$PlayerInitialImpl) then) =
      __$$PlayerInitialImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$PlayerInitialImplCopyWithImpl<$Res>
    extends _$PlayerStateCopyWithImpl<$Res, _$PlayerInitialImpl>
    implements _$$PlayerInitialImplCopyWith<$Res> {
  __$$PlayerInitialImplCopyWithImpl(
      _$PlayerInitialImpl _value, $Res Function(_$PlayerInitialImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$PlayerInitialImpl implements PlayerInitial {
  const _$PlayerInitialImpl();

  @override
  String toString() {
    return 'PlayerState.initial()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$PlayerInitialImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function(PlayerModel player) active,
    required TResult Function(PlayerModel player) dead,
  }) {
    return initial();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(PlayerModel player)? active,
    TResult? Function(PlayerModel player)? dead,
  }) {
    return initial?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(PlayerModel player)? active,
    TResult Function(PlayerModel player)? dead,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(PlayerInitial value) initial,
    required TResult Function(PlayerActive value) active,
    required TResult Function(PlayerDead value) dead,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(PlayerInitial value)? initial,
    TResult? Function(PlayerActive value)? active,
    TResult? Function(PlayerDead value)? dead,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(PlayerInitial value)? initial,
    TResult Function(PlayerActive value)? active,
    TResult Function(PlayerDead value)? dead,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class PlayerInitial implements PlayerState {
  const factory PlayerInitial() = _$PlayerInitialImpl;
}

/// @nodoc
abstract class _$$PlayerActiveImplCopyWith<$Res> {
  factory _$$PlayerActiveImplCopyWith(
          _$PlayerActiveImpl value, $Res Function(_$PlayerActiveImpl) then) =
      __$$PlayerActiveImplCopyWithImpl<$Res>;
  @useResult
  $Res call({PlayerModel player});

  $PlayerModelCopyWith<$Res> get player;
}

/// @nodoc
class __$$PlayerActiveImplCopyWithImpl<$Res>
    extends _$PlayerStateCopyWithImpl<$Res, _$PlayerActiveImpl>
    implements _$$PlayerActiveImplCopyWith<$Res> {
  __$$PlayerActiveImplCopyWithImpl(
      _$PlayerActiveImpl _value, $Res Function(_$PlayerActiveImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? player = null,
  }) {
    return _then(_$PlayerActiveImpl(
      player: null == player
          ? _value.player
          : player // ignore: cast_nullable_to_non_nullable
              as PlayerModel,
    ));
  }

  @override
  @pragma('vm:prefer-inline')
  $PlayerModelCopyWith<$Res> get player {
    return $PlayerModelCopyWith<$Res>(_value.player, (value) {
      return _then(_value.copyWith(player: value));
    });
  }
}

/// @nodoc

class _$PlayerActiveImpl implements PlayerActive {
  const _$PlayerActiveImpl({required this.player});

  @override
  final PlayerModel player;

  @override
  String toString() {
    return 'PlayerState.active(player: $player)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PlayerActiveImpl &&
            (identical(other.player, player) || other.player == player));
  }

  @override
  int get hashCode => Object.hash(runtimeType, player);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PlayerActiveImplCopyWith<_$PlayerActiveImpl> get copyWith =>
      __$$PlayerActiveImplCopyWithImpl<_$PlayerActiveImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function(PlayerModel player) active,
    required TResult Function(PlayerModel player) dead,
  }) {
    return active(player);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(PlayerModel player)? active,
    TResult? Function(PlayerModel player)? dead,
  }) {
    return active?.call(player);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(PlayerModel player)? active,
    TResult Function(PlayerModel player)? dead,
    required TResult orElse(),
  }) {
    if (active != null) {
      return active(player);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(PlayerInitial value) initial,
    required TResult Function(PlayerActive value) active,
    required TResult Function(PlayerDead value) dead,
  }) {
    return active(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(PlayerInitial value)? initial,
    TResult? Function(PlayerActive value)? active,
    TResult? Function(PlayerDead value)? dead,
  }) {
    return active?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(PlayerInitial value)? initial,
    TResult Function(PlayerActive value)? active,
    TResult Function(PlayerDead value)? dead,
    required TResult orElse(),
  }) {
    if (active != null) {
      return active(this);
    }
    return orElse();
  }
}

abstract class PlayerActive implements PlayerState {
  const factory PlayerActive({required final PlayerModel player}) =
      _$PlayerActiveImpl;

  PlayerModel get player;
  @JsonKey(ignore: true)
  _$$PlayerActiveImplCopyWith<_$PlayerActiveImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$PlayerDeadImplCopyWith<$Res> {
  factory _$$PlayerDeadImplCopyWith(
          _$PlayerDeadImpl value, $Res Function(_$PlayerDeadImpl) then) =
      __$$PlayerDeadImplCopyWithImpl<$Res>;
  @useResult
  $Res call({PlayerModel player});

  $PlayerModelCopyWith<$Res> get player;
}

/// @nodoc
class __$$PlayerDeadImplCopyWithImpl<$Res>
    extends _$PlayerStateCopyWithImpl<$Res, _$PlayerDeadImpl>
    implements _$$PlayerDeadImplCopyWith<$Res> {
  __$$PlayerDeadImplCopyWithImpl(
      _$PlayerDeadImpl _value, $Res Function(_$PlayerDeadImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? player = null,
  }) {
    return _then(_$PlayerDeadImpl(
      player: null == player
          ? _value.player
          : player // ignore: cast_nullable_to_non_nullable
              as PlayerModel,
    ));
  }

  @override
  @pragma('vm:prefer-inline')
  $PlayerModelCopyWith<$Res> get player {
    return $PlayerModelCopyWith<$Res>(_value.player, (value) {
      return _then(_value.copyWith(player: value));
    });
  }
}

/// @nodoc

class _$PlayerDeadImpl implements PlayerDead {
  const _$PlayerDeadImpl({required this.player});

  @override
  final PlayerModel player;

  @override
  String toString() {
    return 'PlayerState.dead(player: $player)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PlayerDeadImpl &&
            (identical(other.player, player) || other.player == player));
  }

  @override
  int get hashCode => Object.hash(runtimeType, player);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PlayerDeadImplCopyWith<_$PlayerDeadImpl> get copyWith =>
      __$$PlayerDeadImplCopyWithImpl<_$PlayerDeadImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function(PlayerModel player) active,
    required TResult Function(PlayerModel player) dead,
  }) {
    return dead(player);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(PlayerModel player)? active,
    TResult? Function(PlayerModel player)? dead,
  }) {
    return dead?.call(player);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(PlayerModel player)? active,
    TResult Function(PlayerModel player)? dead,
    required TResult orElse(),
  }) {
    if (dead != null) {
      return dead(player);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(PlayerInitial value) initial,
    required TResult Function(PlayerActive value) active,
    required TResult Function(PlayerDead value) dead,
  }) {
    return dead(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(PlayerInitial value)? initial,
    TResult? Function(PlayerActive value)? active,
    TResult? Function(PlayerDead value)? dead,
  }) {
    return dead?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(PlayerInitial value)? initial,
    TResult Function(PlayerActive value)? active,
    TResult Function(PlayerDead value)? dead,
    required TResult orElse(),
  }) {
    if (dead != null) {
      return dead(this);
    }
    return orElse();
  }
}

abstract class PlayerDead implements PlayerState {
  const factory PlayerDead({required final PlayerModel player}) =
      _$PlayerDeadImpl;

  PlayerModel get player;
  @JsonKey(ignore: true)
  _$$PlayerDeadImplCopyWith<_$PlayerDeadImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

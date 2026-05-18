// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'player_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$PlayerEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String name, DragonType dragonType, Era era)
        initialized,
    required TResult Function(int strengthDelta, int stealthDelta,
            int wisdomDelta, int fearDelta, int hoardDelta)
        statsUpdated,
    required TResult Function(int years) ageAdvanced,
    required TResult Function(String causeOfDeath) died,
    required TResult Function() turnIncremented,
    required TResult Function() reset,
    required TResult Function(PlayerModel player) playerReplaced,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String name, DragonType dragonType, Era era)? initialized,
    TResult? Function(int strengthDelta, int stealthDelta, int wisdomDelta,
            int fearDelta, int hoardDelta)?
        statsUpdated,
    TResult? Function(int years)? ageAdvanced,
    TResult? Function(String causeOfDeath)? died,
    TResult? Function()? turnIncremented,
    TResult? Function()? reset,
    TResult? Function(PlayerModel player)? playerReplaced,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String name, DragonType dragonType, Era era)? initialized,
    TResult Function(int strengthDelta, int stealthDelta, int wisdomDelta,
            int fearDelta, int hoardDelta)?
        statsUpdated,
    TResult Function(int years)? ageAdvanced,
    TResult Function(String causeOfDeath)? died,
    TResult Function()? turnIncremented,
    TResult Function()? reset,
    TResult Function(PlayerModel player)? playerReplaced,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(PlayerInitialized value) initialized,
    required TResult Function(PlayerStatsUpdated value) statsUpdated,
    required TResult Function(PlayerAgeAdvanced value) ageAdvanced,
    required TResult Function(PlayerDied value) died,
    required TResult Function(PlayerTurnIncremented value) turnIncremented,
    required TResult Function(PlayerReset value) reset,
    required TResult Function(PlayerReplaced value) playerReplaced,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(PlayerInitialized value)? initialized,
    TResult? Function(PlayerStatsUpdated value)? statsUpdated,
    TResult? Function(PlayerAgeAdvanced value)? ageAdvanced,
    TResult? Function(PlayerDied value)? died,
    TResult? Function(PlayerTurnIncremented value)? turnIncremented,
    TResult? Function(PlayerReset value)? reset,
    TResult? Function(PlayerReplaced value)? playerReplaced,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(PlayerInitialized value)? initialized,
    TResult Function(PlayerStatsUpdated value)? statsUpdated,
    TResult Function(PlayerAgeAdvanced value)? ageAdvanced,
    TResult Function(PlayerDied value)? died,
    TResult Function(PlayerTurnIncremented value)? turnIncremented,
    TResult Function(PlayerReset value)? reset,
    TResult Function(PlayerReplaced value)? playerReplaced,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PlayerEventCopyWith<$Res> {
  factory $PlayerEventCopyWith(
          PlayerEvent value, $Res Function(PlayerEvent) then) =
      _$PlayerEventCopyWithImpl<$Res, PlayerEvent>;
}

/// @nodoc
class _$PlayerEventCopyWithImpl<$Res, $Val extends PlayerEvent>
    implements $PlayerEventCopyWith<$Res> {
  _$PlayerEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$PlayerInitializedImplCopyWith<$Res> {
  factory _$$PlayerInitializedImplCopyWith(_$PlayerInitializedImpl value,
          $Res Function(_$PlayerInitializedImpl) then) =
      __$$PlayerInitializedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String name, DragonType dragonType, Era era});
}

/// @nodoc
class __$$PlayerInitializedImplCopyWithImpl<$Res>
    extends _$PlayerEventCopyWithImpl<$Res, _$PlayerInitializedImpl>
    implements _$$PlayerInitializedImplCopyWith<$Res> {
  __$$PlayerInitializedImplCopyWithImpl(_$PlayerInitializedImpl _value,
      $Res Function(_$PlayerInitializedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? dragonType = null,
    Object? era = null,
  }) {
    return _then(_$PlayerInitializedImpl(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      dragonType: null == dragonType
          ? _value.dragonType
          : dragonType // ignore: cast_nullable_to_non_nullable
              as DragonType,
      era: null == era
          ? _value.era
          : era // ignore: cast_nullable_to_non_nullable
              as Era,
    ));
  }
}

/// @nodoc

class _$PlayerInitializedImpl implements PlayerInitialized {
  const _$PlayerInitializedImpl(
      {required this.name, required this.dragonType, required this.era});

  @override
  final String name;
  @override
  final DragonType dragonType;
  @override
  final Era era;

  @override
  String toString() {
    return 'PlayerEvent.initialized(name: $name, dragonType: $dragonType, era: $era)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PlayerInitializedImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.dragonType, dragonType) ||
                other.dragonType == dragonType) &&
            (identical(other.era, era) || other.era == era));
  }

  @override
  int get hashCode => Object.hash(runtimeType, name, dragonType, era);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PlayerInitializedImplCopyWith<_$PlayerInitializedImpl> get copyWith =>
      __$$PlayerInitializedImplCopyWithImpl<_$PlayerInitializedImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String name, DragonType dragonType, Era era)
        initialized,
    required TResult Function(int strengthDelta, int stealthDelta,
            int wisdomDelta, int fearDelta, int hoardDelta)
        statsUpdated,
    required TResult Function(int years) ageAdvanced,
    required TResult Function(String causeOfDeath) died,
    required TResult Function() turnIncremented,
    required TResult Function() reset,
    required TResult Function(PlayerModel player) playerReplaced,
  }) {
    return initialized(name, dragonType, era);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String name, DragonType dragonType, Era era)? initialized,
    TResult? Function(int strengthDelta, int stealthDelta, int wisdomDelta,
            int fearDelta, int hoardDelta)?
        statsUpdated,
    TResult? Function(int years)? ageAdvanced,
    TResult? Function(String causeOfDeath)? died,
    TResult? Function()? turnIncremented,
    TResult? Function()? reset,
    TResult? Function(PlayerModel player)? playerReplaced,
  }) {
    return initialized?.call(name, dragonType, era);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String name, DragonType dragonType, Era era)? initialized,
    TResult Function(int strengthDelta, int stealthDelta, int wisdomDelta,
            int fearDelta, int hoardDelta)?
        statsUpdated,
    TResult Function(int years)? ageAdvanced,
    TResult Function(String causeOfDeath)? died,
    TResult Function()? turnIncremented,
    TResult Function()? reset,
    TResult Function(PlayerModel player)? playerReplaced,
    required TResult orElse(),
  }) {
    if (initialized != null) {
      return initialized(name, dragonType, era);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(PlayerInitialized value) initialized,
    required TResult Function(PlayerStatsUpdated value) statsUpdated,
    required TResult Function(PlayerAgeAdvanced value) ageAdvanced,
    required TResult Function(PlayerDied value) died,
    required TResult Function(PlayerTurnIncremented value) turnIncremented,
    required TResult Function(PlayerReset value) reset,
    required TResult Function(PlayerReplaced value) playerReplaced,
  }) {
    return initialized(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(PlayerInitialized value)? initialized,
    TResult? Function(PlayerStatsUpdated value)? statsUpdated,
    TResult? Function(PlayerAgeAdvanced value)? ageAdvanced,
    TResult? Function(PlayerDied value)? died,
    TResult? Function(PlayerTurnIncremented value)? turnIncremented,
    TResult? Function(PlayerReset value)? reset,
    TResult? Function(PlayerReplaced value)? playerReplaced,
  }) {
    return initialized?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(PlayerInitialized value)? initialized,
    TResult Function(PlayerStatsUpdated value)? statsUpdated,
    TResult Function(PlayerAgeAdvanced value)? ageAdvanced,
    TResult Function(PlayerDied value)? died,
    TResult Function(PlayerTurnIncremented value)? turnIncremented,
    TResult Function(PlayerReset value)? reset,
    TResult Function(PlayerReplaced value)? playerReplaced,
    required TResult orElse(),
  }) {
    if (initialized != null) {
      return initialized(this);
    }
    return orElse();
  }
}

abstract class PlayerInitialized implements PlayerEvent {
  const factory PlayerInitialized(
      {required final String name,
      required final DragonType dragonType,
      required final Era era}) = _$PlayerInitializedImpl;

  String get name;
  DragonType get dragonType;
  Era get era;
  @JsonKey(ignore: true)
  _$$PlayerInitializedImplCopyWith<_$PlayerInitializedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$PlayerStatsUpdatedImplCopyWith<$Res> {
  factory _$$PlayerStatsUpdatedImplCopyWith(_$PlayerStatsUpdatedImpl value,
          $Res Function(_$PlayerStatsUpdatedImpl) then) =
      __$$PlayerStatsUpdatedImplCopyWithImpl<$Res>;
  @useResult
  $Res call(
      {int strengthDelta,
      int stealthDelta,
      int wisdomDelta,
      int fearDelta,
      int hoardDelta});
}

/// @nodoc
class __$$PlayerStatsUpdatedImplCopyWithImpl<$Res>
    extends _$PlayerEventCopyWithImpl<$Res, _$PlayerStatsUpdatedImpl>
    implements _$$PlayerStatsUpdatedImplCopyWith<$Res> {
  __$$PlayerStatsUpdatedImplCopyWithImpl(_$PlayerStatsUpdatedImpl _value,
      $Res Function(_$PlayerStatsUpdatedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? strengthDelta = null,
    Object? stealthDelta = null,
    Object? wisdomDelta = null,
    Object? fearDelta = null,
    Object? hoardDelta = null,
  }) {
    return _then(_$PlayerStatsUpdatedImpl(
      strengthDelta: null == strengthDelta
          ? _value.strengthDelta
          : strengthDelta // ignore: cast_nullable_to_non_nullable
              as int,
      stealthDelta: null == stealthDelta
          ? _value.stealthDelta
          : stealthDelta // ignore: cast_nullable_to_non_nullable
              as int,
      wisdomDelta: null == wisdomDelta
          ? _value.wisdomDelta
          : wisdomDelta // ignore: cast_nullable_to_non_nullable
              as int,
      fearDelta: null == fearDelta
          ? _value.fearDelta
          : fearDelta // ignore: cast_nullable_to_non_nullable
              as int,
      hoardDelta: null == hoardDelta
          ? _value.hoardDelta
          : hoardDelta // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$PlayerStatsUpdatedImpl implements PlayerStatsUpdated {
  const _$PlayerStatsUpdatedImpl(
      {required this.strengthDelta,
      required this.stealthDelta,
      required this.wisdomDelta,
      required this.fearDelta,
      required this.hoardDelta});

  @override
  final int strengthDelta;
  @override
  final int stealthDelta;
  @override
  final int wisdomDelta;
  @override
  final int fearDelta;
  @override
  final int hoardDelta;

  @override
  String toString() {
    return 'PlayerEvent.statsUpdated(strengthDelta: $strengthDelta, stealthDelta: $stealthDelta, wisdomDelta: $wisdomDelta, fearDelta: $fearDelta, hoardDelta: $hoardDelta)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PlayerStatsUpdatedImpl &&
            (identical(other.strengthDelta, strengthDelta) ||
                other.strengthDelta == strengthDelta) &&
            (identical(other.stealthDelta, stealthDelta) ||
                other.stealthDelta == stealthDelta) &&
            (identical(other.wisdomDelta, wisdomDelta) ||
                other.wisdomDelta == wisdomDelta) &&
            (identical(other.fearDelta, fearDelta) ||
                other.fearDelta == fearDelta) &&
            (identical(other.hoardDelta, hoardDelta) ||
                other.hoardDelta == hoardDelta));
  }

  @override
  int get hashCode => Object.hash(runtimeType, strengthDelta, stealthDelta,
      wisdomDelta, fearDelta, hoardDelta);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PlayerStatsUpdatedImplCopyWith<_$PlayerStatsUpdatedImpl> get copyWith =>
      __$$PlayerStatsUpdatedImplCopyWithImpl<_$PlayerStatsUpdatedImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String name, DragonType dragonType, Era era)
        initialized,
    required TResult Function(int strengthDelta, int stealthDelta,
            int wisdomDelta, int fearDelta, int hoardDelta)
        statsUpdated,
    required TResult Function(int years) ageAdvanced,
    required TResult Function(String causeOfDeath) died,
    required TResult Function() turnIncremented,
    required TResult Function() reset,
    required TResult Function(PlayerModel player) playerReplaced,
  }) {
    return statsUpdated(
        strengthDelta, stealthDelta, wisdomDelta, fearDelta, hoardDelta);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String name, DragonType dragonType, Era era)? initialized,
    TResult? Function(int strengthDelta, int stealthDelta, int wisdomDelta,
            int fearDelta, int hoardDelta)?
        statsUpdated,
    TResult? Function(int years)? ageAdvanced,
    TResult? Function(String causeOfDeath)? died,
    TResult? Function()? turnIncremented,
    TResult? Function()? reset,
    TResult? Function(PlayerModel player)? playerReplaced,
  }) {
    return statsUpdated?.call(
        strengthDelta, stealthDelta, wisdomDelta, fearDelta, hoardDelta);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String name, DragonType dragonType, Era era)? initialized,
    TResult Function(int strengthDelta, int stealthDelta, int wisdomDelta,
            int fearDelta, int hoardDelta)?
        statsUpdated,
    TResult Function(int years)? ageAdvanced,
    TResult Function(String causeOfDeath)? died,
    TResult Function()? turnIncremented,
    TResult Function()? reset,
    TResult Function(PlayerModel player)? playerReplaced,
    required TResult orElse(),
  }) {
    if (statsUpdated != null) {
      return statsUpdated(
          strengthDelta, stealthDelta, wisdomDelta, fearDelta, hoardDelta);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(PlayerInitialized value) initialized,
    required TResult Function(PlayerStatsUpdated value) statsUpdated,
    required TResult Function(PlayerAgeAdvanced value) ageAdvanced,
    required TResult Function(PlayerDied value) died,
    required TResult Function(PlayerTurnIncremented value) turnIncremented,
    required TResult Function(PlayerReset value) reset,
    required TResult Function(PlayerReplaced value) playerReplaced,
  }) {
    return statsUpdated(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(PlayerInitialized value)? initialized,
    TResult? Function(PlayerStatsUpdated value)? statsUpdated,
    TResult? Function(PlayerAgeAdvanced value)? ageAdvanced,
    TResult? Function(PlayerDied value)? died,
    TResult? Function(PlayerTurnIncremented value)? turnIncremented,
    TResult? Function(PlayerReset value)? reset,
    TResult? Function(PlayerReplaced value)? playerReplaced,
  }) {
    return statsUpdated?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(PlayerInitialized value)? initialized,
    TResult Function(PlayerStatsUpdated value)? statsUpdated,
    TResult Function(PlayerAgeAdvanced value)? ageAdvanced,
    TResult Function(PlayerDied value)? died,
    TResult Function(PlayerTurnIncremented value)? turnIncremented,
    TResult Function(PlayerReset value)? reset,
    TResult Function(PlayerReplaced value)? playerReplaced,
    required TResult orElse(),
  }) {
    if (statsUpdated != null) {
      return statsUpdated(this);
    }
    return orElse();
  }
}

abstract class PlayerStatsUpdated implements PlayerEvent {
  const factory PlayerStatsUpdated(
      {required final int strengthDelta,
      required final int stealthDelta,
      required final int wisdomDelta,
      required final int fearDelta,
      required final int hoardDelta}) = _$PlayerStatsUpdatedImpl;

  int get strengthDelta;
  int get stealthDelta;
  int get wisdomDelta;
  int get fearDelta;
  int get hoardDelta;
  @JsonKey(ignore: true)
  _$$PlayerStatsUpdatedImplCopyWith<_$PlayerStatsUpdatedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$PlayerAgeAdvancedImplCopyWith<$Res> {
  factory _$$PlayerAgeAdvancedImplCopyWith(_$PlayerAgeAdvancedImpl value,
          $Res Function(_$PlayerAgeAdvancedImpl) then) =
      __$$PlayerAgeAdvancedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int years});
}

/// @nodoc
class __$$PlayerAgeAdvancedImplCopyWithImpl<$Res>
    extends _$PlayerEventCopyWithImpl<$Res, _$PlayerAgeAdvancedImpl>
    implements _$$PlayerAgeAdvancedImplCopyWith<$Res> {
  __$$PlayerAgeAdvancedImplCopyWithImpl(_$PlayerAgeAdvancedImpl _value,
      $Res Function(_$PlayerAgeAdvancedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? years = null,
  }) {
    return _then(_$PlayerAgeAdvancedImpl(
      years: null == years
          ? _value.years
          : years // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$PlayerAgeAdvancedImpl implements PlayerAgeAdvanced {
  const _$PlayerAgeAdvancedImpl({required this.years});

  @override
  final int years;

  @override
  String toString() {
    return 'PlayerEvent.ageAdvanced(years: $years)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PlayerAgeAdvancedImpl &&
            (identical(other.years, years) || other.years == years));
  }

  @override
  int get hashCode => Object.hash(runtimeType, years);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PlayerAgeAdvancedImplCopyWith<_$PlayerAgeAdvancedImpl> get copyWith =>
      __$$PlayerAgeAdvancedImplCopyWithImpl<_$PlayerAgeAdvancedImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String name, DragonType dragonType, Era era)
        initialized,
    required TResult Function(int strengthDelta, int stealthDelta,
            int wisdomDelta, int fearDelta, int hoardDelta)
        statsUpdated,
    required TResult Function(int years) ageAdvanced,
    required TResult Function(String causeOfDeath) died,
    required TResult Function() turnIncremented,
    required TResult Function() reset,
    required TResult Function(PlayerModel player) playerReplaced,
  }) {
    return ageAdvanced(years);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String name, DragonType dragonType, Era era)? initialized,
    TResult? Function(int strengthDelta, int stealthDelta, int wisdomDelta,
            int fearDelta, int hoardDelta)?
        statsUpdated,
    TResult? Function(int years)? ageAdvanced,
    TResult? Function(String causeOfDeath)? died,
    TResult? Function()? turnIncremented,
    TResult? Function()? reset,
    TResult? Function(PlayerModel player)? playerReplaced,
  }) {
    return ageAdvanced?.call(years);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String name, DragonType dragonType, Era era)? initialized,
    TResult Function(int strengthDelta, int stealthDelta, int wisdomDelta,
            int fearDelta, int hoardDelta)?
        statsUpdated,
    TResult Function(int years)? ageAdvanced,
    TResult Function(String causeOfDeath)? died,
    TResult Function()? turnIncremented,
    TResult Function()? reset,
    TResult Function(PlayerModel player)? playerReplaced,
    required TResult orElse(),
  }) {
    if (ageAdvanced != null) {
      return ageAdvanced(years);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(PlayerInitialized value) initialized,
    required TResult Function(PlayerStatsUpdated value) statsUpdated,
    required TResult Function(PlayerAgeAdvanced value) ageAdvanced,
    required TResult Function(PlayerDied value) died,
    required TResult Function(PlayerTurnIncremented value) turnIncremented,
    required TResult Function(PlayerReset value) reset,
    required TResult Function(PlayerReplaced value) playerReplaced,
  }) {
    return ageAdvanced(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(PlayerInitialized value)? initialized,
    TResult? Function(PlayerStatsUpdated value)? statsUpdated,
    TResult? Function(PlayerAgeAdvanced value)? ageAdvanced,
    TResult? Function(PlayerDied value)? died,
    TResult? Function(PlayerTurnIncremented value)? turnIncremented,
    TResult? Function(PlayerReset value)? reset,
    TResult? Function(PlayerReplaced value)? playerReplaced,
  }) {
    return ageAdvanced?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(PlayerInitialized value)? initialized,
    TResult Function(PlayerStatsUpdated value)? statsUpdated,
    TResult Function(PlayerAgeAdvanced value)? ageAdvanced,
    TResult Function(PlayerDied value)? died,
    TResult Function(PlayerTurnIncremented value)? turnIncremented,
    TResult Function(PlayerReset value)? reset,
    TResult Function(PlayerReplaced value)? playerReplaced,
    required TResult orElse(),
  }) {
    if (ageAdvanced != null) {
      return ageAdvanced(this);
    }
    return orElse();
  }
}

abstract class PlayerAgeAdvanced implements PlayerEvent {
  const factory PlayerAgeAdvanced({required final int years}) =
      _$PlayerAgeAdvancedImpl;

  int get years;
  @JsonKey(ignore: true)
  _$$PlayerAgeAdvancedImplCopyWith<_$PlayerAgeAdvancedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$PlayerDiedImplCopyWith<$Res> {
  factory _$$PlayerDiedImplCopyWith(
          _$PlayerDiedImpl value, $Res Function(_$PlayerDiedImpl) then) =
      __$$PlayerDiedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String causeOfDeath});
}

/// @nodoc
class __$$PlayerDiedImplCopyWithImpl<$Res>
    extends _$PlayerEventCopyWithImpl<$Res, _$PlayerDiedImpl>
    implements _$$PlayerDiedImplCopyWith<$Res> {
  __$$PlayerDiedImplCopyWithImpl(
      _$PlayerDiedImpl _value, $Res Function(_$PlayerDiedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? causeOfDeath = null,
  }) {
    return _then(_$PlayerDiedImpl(
      causeOfDeath: null == causeOfDeath
          ? _value.causeOfDeath
          : causeOfDeath // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$PlayerDiedImpl implements PlayerDied {
  const _$PlayerDiedImpl({required this.causeOfDeath});

  @override
  final String causeOfDeath;

  @override
  String toString() {
    return 'PlayerEvent.died(causeOfDeath: $causeOfDeath)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PlayerDiedImpl &&
            (identical(other.causeOfDeath, causeOfDeath) ||
                other.causeOfDeath == causeOfDeath));
  }

  @override
  int get hashCode => Object.hash(runtimeType, causeOfDeath);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PlayerDiedImplCopyWith<_$PlayerDiedImpl> get copyWith =>
      __$$PlayerDiedImplCopyWithImpl<_$PlayerDiedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String name, DragonType dragonType, Era era)
        initialized,
    required TResult Function(int strengthDelta, int stealthDelta,
            int wisdomDelta, int fearDelta, int hoardDelta)
        statsUpdated,
    required TResult Function(int years) ageAdvanced,
    required TResult Function(String causeOfDeath) died,
    required TResult Function() turnIncremented,
    required TResult Function() reset,
    required TResult Function(PlayerModel player) playerReplaced,
  }) {
    return died(causeOfDeath);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String name, DragonType dragonType, Era era)? initialized,
    TResult? Function(int strengthDelta, int stealthDelta, int wisdomDelta,
            int fearDelta, int hoardDelta)?
        statsUpdated,
    TResult? Function(int years)? ageAdvanced,
    TResult? Function(String causeOfDeath)? died,
    TResult? Function()? turnIncremented,
    TResult? Function()? reset,
    TResult? Function(PlayerModel player)? playerReplaced,
  }) {
    return died?.call(causeOfDeath);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String name, DragonType dragonType, Era era)? initialized,
    TResult Function(int strengthDelta, int stealthDelta, int wisdomDelta,
            int fearDelta, int hoardDelta)?
        statsUpdated,
    TResult Function(int years)? ageAdvanced,
    TResult Function(String causeOfDeath)? died,
    TResult Function()? turnIncremented,
    TResult Function()? reset,
    TResult Function(PlayerModel player)? playerReplaced,
    required TResult orElse(),
  }) {
    if (died != null) {
      return died(causeOfDeath);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(PlayerInitialized value) initialized,
    required TResult Function(PlayerStatsUpdated value) statsUpdated,
    required TResult Function(PlayerAgeAdvanced value) ageAdvanced,
    required TResult Function(PlayerDied value) died,
    required TResult Function(PlayerTurnIncremented value) turnIncremented,
    required TResult Function(PlayerReset value) reset,
    required TResult Function(PlayerReplaced value) playerReplaced,
  }) {
    return died(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(PlayerInitialized value)? initialized,
    TResult? Function(PlayerStatsUpdated value)? statsUpdated,
    TResult? Function(PlayerAgeAdvanced value)? ageAdvanced,
    TResult? Function(PlayerDied value)? died,
    TResult? Function(PlayerTurnIncremented value)? turnIncremented,
    TResult? Function(PlayerReset value)? reset,
    TResult? Function(PlayerReplaced value)? playerReplaced,
  }) {
    return died?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(PlayerInitialized value)? initialized,
    TResult Function(PlayerStatsUpdated value)? statsUpdated,
    TResult Function(PlayerAgeAdvanced value)? ageAdvanced,
    TResult Function(PlayerDied value)? died,
    TResult Function(PlayerTurnIncremented value)? turnIncremented,
    TResult Function(PlayerReset value)? reset,
    TResult Function(PlayerReplaced value)? playerReplaced,
    required TResult orElse(),
  }) {
    if (died != null) {
      return died(this);
    }
    return orElse();
  }
}

abstract class PlayerDied implements PlayerEvent {
  const factory PlayerDied({required final String causeOfDeath}) =
      _$PlayerDiedImpl;

  String get causeOfDeath;
  @JsonKey(ignore: true)
  _$$PlayerDiedImplCopyWith<_$PlayerDiedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$PlayerTurnIncrementedImplCopyWith<$Res> {
  factory _$$PlayerTurnIncrementedImplCopyWith(
          _$PlayerTurnIncrementedImpl value,
          $Res Function(_$PlayerTurnIncrementedImpl) then) =
      __$$PlayerTurnIncrementedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$PlayerTurnIncrementedImplCopyWithImpl<$Res>
    extends _$PlayerEventCopyWithImpl<$Res, _$PlayerTurnIncrementedImpl>
    implements _$$PlayerTurnIncrementedImplCopyWith<$Res> {
  __$$PlayerTurnIncrementedImplCopyWithImpl(_$PlayerTurnIncrementedImpl _value,
      $Res Function(_$PlayerTurnIncrementedImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$PlayerTurnIncrementedImpl implements PlayerTurnIncremented {
  const _$PlayerTurnIncrementedImpl();

  @override
  String toString() {
    return 'PlayerEvent.turnIncremented()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PlayerTurnIncrementedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String name, DragonType dragonType, Era era)
        initialized,
    required TResult Function(int strengthDelta, int stealthDelta,
            int wisdomDelta, int fearDelta, int hoardDelta)
        statsUpdated,
    required TResult Function(int years) ageAdvanced,
    required TResult Function(String causeOfDeath) died,
    required TResult Function() turnIncremented,
    required TResult Function() reset,
    required TResult Function(PlayerModel player) playerReplaced,
  }) {
    return turnIncremented();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String name, DragonType dragonType, Era era)? initialized,
    TResult? Function(int strengthDelta, int stealthDelta, int wisdomDelta,
            int fearDelta, int hoardDelta)?
        statsUpdated,
    TResult? Function(int years)? ageAdvanced,
    TResult? Function(String causeOfDeath)? died,
    TResult? Function()? turnIncremented,
    TResult? Function()? reset,
    TResult? Function(PlayerModel player)? playerReplaced,
  }) {
    return turnIncremented?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String name, DragonType dragonType, Era era)? initialized,
    TResult Function(int strengthDelta, int stealthDelta, int wisdomDelta,
            int fearDelta, int hoardDelta)?
        statsUpdated,
    TResult Function(int years)? ageAdvanced,
    TResult Function(String causeOfDeath)? died,
    TResult Function()? turnIncremented,
    TResult Function()? reset,
    TResult Function(PlayerModel player)? playerReplaced,
    required TResult orElse(),
  }) {
    if (turnIncremented != null) {
      return turnIncremented();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(PlayerInitialized value) initialized,
    required TResult Function(PlayerStatsUpdated value) statsUpdated,
    required TResult Function(PlayerAgeAdvanced value) ageAdvanced,
    required TResult Function(PlayerDied value) died,
    required TResult Function(PlayerTurnIncremented value) turnIncremented,
    required TResult Function(PlayerReset value) reset,
    required TResult Function(PlayerReplaced value) playerReplaced,
  }) {
    return turnIncremented(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(PlayerInitialized value)? initialized,
    TResult? Function(PlayerStatsUpdated value)? statsUpdated,
    TResult? Function(PlayerAgeAdvanced value)? ageAdvanced,
    TResult? Function(PlayerDied value)? died,
    TResult? Function(PlayerTurnIncremented value)? turnIncremented,
    TResult? Function(PlayerReset value)? reset,
    TResult? Function(PlayerReplaced value)? playerReplaced,
  }) {
    return turnIncremented?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(PlayerInitialized value)? initialized,
    TResult Function(PlayerStatsUpdated value)? statsUpdated,
    TResult Function(PlayerAgeAdvanced value)? ageAdvanced,
    TResult Function(PlayerDied value)? died,
    TResult Function(PlayerTurnIncremented value)? turnIncremented,
    TResult Function(PlayerReset value)? reset,
    TResult Function(PlayerReplaced value)? playerReplaced,
    required TResult orElse(),
  }) {
    if (turnIncremented != null) {
      return turnIncremented(this);
    }
    return orElse();
  }
}

abstract class PlayerTurnIncremented implements PlayerEvent {
  const factory PlayerTurnIncremented() = _$PlayerTurnIncrementedImpl;
}

/// @nodoc
abstract class _$$PlayerResetImplCopyWith<$Res> {
  factory _$$PlayerResetImplCopyWith(
          _$PlayerResetImpl value, $Res Function(_$PlayerResetImpl) then) =
      __$$PlayerResetImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$PlayerResetImplCopyWithImpl<$Res>
    extends _$PlayerEventCopyWithImpl<$Res, _$PlayerResetImpl>
    implements _$$PlayerResetImplCopyWith<$Res> {
  __$$PlayerResetImplCopyWithImpl(
      _$PlayerResetImpl _value, $Res Function(_$PlayerResetImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$PlayerResetImpl implements PlayerReset {
  const _$PlayerResetImpl();

  @override
  String toString() {
    return 'PlayerEvent.reset()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$PlayerResetImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String name, DragonType dragonType, Era era)
        initialized,
    required TResult Function(int strengthDelta, int stealthDelta,
            int wisdomDelta, int fearDelta, int hoardDelta)
        statsUpdated,
    required TResult Function(int years) ageAdvanced,
    required TResult Function(String causeOfDeath) died,
    required TResult Function() turnIncremented,
    required TResult Function() reset,
    required TResult Function(PlayerModel player) playerReplaced,
  }) {
    return reset();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String name, DragonType dragonType, Era era)? initialized,
    TResult? Function(int strengthDelta, int stealthDelta, int wisdomDelta,
            int fearDelta, int hoardDelta)?
        statsUpdated,
    TResult? Function(int years)? ageAdvanced,
    TResult? Function(String causeOfDeath)? died,
    TResult? Function()? turnIncremented,
    TResult? Function()? reset,
    TResult? Function(PlayerModel player)? playerReplaced,
  }) {
    return reset?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String name, DragonType dragonType, Era era)? initialized,
    TResult Function(int strengthDelta, int stealthDelta, int wisdomDelta,
            int fearDelta, int hoardDelta)?
        statsUpdated,
    TResult Function(int years)? ageAdvanced,
    TResult Function(String causeOfDeath)? died,
    TResult Function()? turnIncremented,
    TResult Function()? reset,
    TResult Function(PlayerModel player)? playerReplaced,
    required TResult orElse(),
  }) {
    if (reset != null) {
      return reset();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(PlayerInitialized value) initialized,
    required TResult Function(PlayerStatsUpdated value) statsUpdated,
    required TResult Function(PlayerAgeAdvanced value) ageAdvanced,
    required TResult Function(PlayerDied value) died,
    required TResult Function(PlayerTurnIncremented value) turnIncremented,
    required TResult Function(PlayerReset value) reset,
    required TResult Function(PlayerReplaced value) playerReplaced,
  }) {
    return reset(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(PlayerInitialized value)? initialized,
    TResult? Function(PlayerStatsUpdated value)? statsUpdated,
    TResult? Function(PlayerAgeAdvanced value)? ageAdvanced,
    TResult? Function(PlayerDied value)? died,
    TResult? Function(PlayerTurnIncremented value)? turnIncremented,
    TResult? Function(PlayerReset value)? reset,
    TResult? Function(PlayerReplaced value)? playerReplaced,
  }) {
    return reset?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(PlayerInitialized value)? initialized,
    TResult Function(PlayerStatsUpdated value)? statsUpdated,
    TResult Function(PlayerAgeAdvanced value)? ageAdvanced,
    TResult Function(PlayerDied value)? died,
    TResult Function(PlayerTurnIncremented value)? turnIncremented,
    TResult Function(PlayerReset value)? reset,
    TResult Function(PlayerReplaced value)? playerReplaced,
    required TResult orElse(),
  }) {
    if (reset != null) {
      return reset(this);
    }
    return orElse();
  }
}

abstract class PlayerReset implements PlayerEvent {
  const factory PlayerReset() = _$PlayerResetImpl;
}

/// @nodoc
abstract class _$$PlayerReplacedImplCopyWith<$Res> {
  factory _$$PlayerReplacedImplCopyWith(_$PlayerReplacedImpl value,
          $Res Function(_$PlayerReplacedImpl) then) =
      __$$PlayerReplacedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({PlayerModel player});

  $PlayerModelCopyWith<$Res> get player;
}

/// @nodoc
class __$$PlayerReplacedImplCopyWithImpl<$Res>
    extends _$PlayerEventCopyWithImpl<$Res, _$PlayerReplacedImpl>
    implements _$$PlayerReplacedImplCopyWith<$Res> {
  __$$PlayerReplacedImplCopyWithImpl(
      _$PlayerReplacedImpl _value, $Res Function(_$PlayerReplacedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? player = null,
  }) {
    return _then(_$PlayerReplacedImpl(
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

class _$PlayerReplacedImpl implements PlayerReplaced {
  const _$PlayerReplacedImpl({required this.player});

  @override
  final PlayerModel player;

  @override
  String toString() {
    return 'PlayerEvent.playerReplaced(player: $player)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PlayerReplacedImpl &&
            (identical(other.player, player) || other.player == player));
  }

  @override
  int get hashCode => Object.hash(runtimeType, player);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PlayerReplacedImplCopyWith<_$PlayerReplacedImpl> get copyWith =>
      __$$PlayerReplacedImplCopyWithImpl<_$PlayerReplacedImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String name, DragonType dragonType, Era era)
        initialized,
    required TResult Function(int strengthDelta, int stealthDelta,
            int wisdomDelta, int fearDelta, int hoardDelta)
        statsUpdated,
    required TResult Function(int years) ageAdvanced,
    required TResult Function(String causeOfDeath) died,
    required TResult Function() turnIncremented,
    required TResult Function() reset,
    required TResult Function(PlayerModel player) playerReplaced,
  }) {
    return playerReplaced(player);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String name, DragonType dragonType, Era era)? initialized,
    TResult? Function(int strengthDelta, int stealthDelta, int wisdomDelta,
            int fearDelta, int hoardDelta)?
        statsUpdated,
    TResult? Function(int years)? ageAdvanced,
    TResult? Function(String causeOfDeath)? died,
    TResult? Function()? turnIncremented,
    TResult? Function()? reset,
    TResult? Function(PlayerModel player)? playerReplaced,
  }) {
    return playerReplaced?.call(player);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String name, DragonType dragonType, Era era)? initialized,
    TResult Function(int strengthDelta, int stealthDelta, int wisdomDelta,
            int fearDelta, int hoardDelta)?
        statsUpdated,
    TResult Function(int years)? ageAdvanced,
    TResult Function(String causeOfDeath)? died,
    TResult Function()? turnIncremented,
    TResult Function()? reset,
    TResult Function(PlayerModel player)? playerReplaced,
    required TResult orElse(),
  }) {
    if (playerReplaced != null) {
      return playerReplaced(player);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(PlayerInitialized value) initialized,
    required TResult Function(PlayerStatsUpdated value) statsUpdated,
    required TResult Function(PlayerAgeAdvanced value) ageAdvanced,
    required TResult Function(PlayerDied value) died,
    required TResult Function(PlayerTurnIncremented value) turnIncremented,
    required TResult Function(PlayerReset value) reset,
    required TResult Function(PlayerReplaced value) playerReplaced,
  }) {
    return playerReplaced(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(PlayerInitialized value)? initialized,
    TResult? Function(PlayerStatsUpdated value)? statsUpdated,
    TResult? Function(PlayerAgeAdvanced value)? ageAdvanced,
    TResult? Function(PlayerDied value)? died,
    TResult? Function(PlayerTurnIncremented value)? turnIncremented,
    TResult? Function(PlayerReset value)? reset,
    TResult? Function(PlayerReplaced value)? playerReplaced,
  }) {
    return playerReplaced?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(PlayerInitialized value)? initialized,
    TResult Function(PlayerStatsUpdated value)? statsUpdated,
    TResult Function(PlayerAgeAdvanced value)? ageAdvanced,
    TResult Function(PlayerDied value)? died,
    TResult Function(PlayerTurnIncremented value)? turnIncremented,
    TResult Function(PlayerReset value)? reset,
    TResult Function(PlayerReplaced value)? playerReplaced,
    required TResult orElse(),
  }) {
    if (playerReplaced != null) {
      return playerReplaced(this);
    }
    return orElse();
  }
}

abstract class PlayerReplaced implements PlayerEvent {
  const factory PlayerReplaced({required final PlayerModel player}) =
      _$PlayerReplacedImpl;

  PlayerModel get player;
  @JsonKey(ignore: true)
  _$$PlayerReplacedImplCopyWith<_$PlayerReplacedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

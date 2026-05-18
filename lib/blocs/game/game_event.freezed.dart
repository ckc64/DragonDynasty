// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'game_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$GameEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(String name, DragonType dragonType, Era era)
        dragonConfirmed,
    required TResult Function() turnBegan,
    required TResult Function(ChoiceModel choice) choiceMade,
    required TResult Function(OutcomeModel outcome) outcomeContinued,
    required TResult Function() summaryRequested,
    required TResult Function() restarted,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(String name, DragonType dragonType, Era era)?
        dragonConfirmed,
    TResult? Function()? turnBegan,
    TResult? Function(ChoiceModel choice)? choiceMade,
    TResult? Function(OutcomeModel outcome)? outcomeContinued,
    TResult? Function()? summaryRequested,
    TResult? Function()? restarted,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(String name, DragonType dragonType, Era era)?
        dragonConfirmed,
    TResult Function()? turnBegan,
    TResult Function(ChoiceModel choice)? choiceMade,
    TResult Function(OutcomeModel outcome)? outcomeContinued,
    TResult Function()? summaryRequested,
    TResult Function()? restarted,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GameStarted value) started,
    required TResult Function(GameDragonConfirmed value) dragonConfirmed,
    required TResult Function(GameTurnBegan value) turnBegan,
    required TResult Function(GameChoiceMade value) choiceMade,
    required TResult Function(GameOutcomeContinued value) outcomeContinued,
    required TResult Function(GameSummaryRequested value) summaryRequested,
    required TResult Function(GameRestarted value) restarted,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GameStarted value)? started,
    TResult? Function(GameDragonConfirmed value)? dragonConfirmed,
    TResult? Function(GameTurnBegan value)? turnBegan,
    TResult? Function(GameChoiceMade value)? choiceMade,
    TResult? Function(GameOutcomeContinued value)? outcomeContinued,
    TResult? Function(GameSummaryRequested value)? summaryRequested,
    TResult? Function(GameRestarted value)? restarted,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GameStarted value)? started,
    TResult Function(GameDragonConfirmed value)? dragonConfirmed,
    TResult Function(GameTurnBegan value)? turnBegan,
    TResult Function(GameChoiceMade value)? choiceMade,
    TResult Function(GameOutcomeContinued value)? outcomeContinued,
    TResult Function(GameSummaryRequested value)? summaryRequested,
    TResult Function(GameRestarted value)? restarted,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GameEventCopyWith<$Res> {
  factory $GameEventCopyWith(GameEvent value, $Res Function(GameEvent) then) =
      _$GameEventCopyWithImpl<$Res, GameEvent>;
}

/// @nodoc
class _$GameEventCopyWithImpl<$Res, $Val extends GameEvent>
    implements $GameEventCopyWith<$Res> {
  _$GameEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$GameStartedImplCopyWith<$Res> {
  factory _$$GameStartedImplCopyWith(
          _$GameStartedImpl value, $Res Function(_$GameStartedImpl) then) =
      __$$GameStartedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$GameStartedImplCopyWithImpl<$Res>
    extends _$GameEventCopyWithImpl<$Res, _$GameStartedImpl>
    implements _$$GameStartedImplCopyWith<$Res> {
  __$$GameStartedImplCopyWithImpl(
      _$GameStartedImpl _value, $Res Function(_$GameStartedImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$GameStartedImpl implements GameStarted {
  const _$GameStartedImpl();

  @override
  String toString() {
    return 'GameEvent.started()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$GameStartedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(String name, DragonType dragonType, Era era)
        dragonConfirmed,
    required TResult Function() turnBegan,
    required TResult Function(ChoiceModel choice) choiceMade,
    required TResult Function(OutcomeModel outcome) outcomeContinued,
    required TResult Function() summaryRequested,
    required TResult Function() restarted,
  }) {
    return started();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(String name, DragonType dragonType, Era era)?
        dragonConfirmed,
    TResult? Function()? turnBegan,
    TResult? Function(ChoiceModel choice)? choiceMade,
    TResult? Function(OutcomeModel outcome)? outcomeContinued,
    TResult? Function()? summaryRequested,
    TResult? Function()? restarted,
  }) {
    return started?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(String name, DragonType dragonType, Era era)?
        dragonConfirmed,
    TResult Function()? turnBegan,
    TResult Function(ChoiceModel choice)? choiceMade,
    TResult Function(OutcomeModel outcome)? outcomeContinued,
    TResult Function()? summaryRequested,
    TResult Function()? restarted,
    required TResult orElse(),
  }) {
    if (started != null) {
      return started();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GameStarted value) started,
    required TResult Function(GameDragonConfirmed value) dragonConfirmed,
    required TResult Function(GameTurnBegan value) turnBegan,
    required TResult Function(GameChoiceMade value) choiceMade,
    required TResult Function(GameOutcomeContinued value) outcomeContinued,
    required TResult Function(GameSummaryRequested value) summaryRequested,
    required TResult Function(GameRestarted value) restarted,
  }) {
    return started(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GameStarted value)? started,
    TResult? Function(GameDragonConfirmed value)? dragonConfirmed,
    TResult? Function(GameTurnBegan value)? turnBegan,
    TResult? Function(GameChoiceMade value)? choiceMade,
    TResult? Function(GameOutcomeContinued value)? outcomeContinued,
    TResult? Function(GameSummaryRequested value)? summaryRequested,
    TResult? Function(GameRestarted value)? restarted,
  }) {
    return started?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GameStarted value)? started,
    TResult Function(GameDragonConfirmed value)? dragonConfirmed,
    TResult Function(GameTurnBegan value)? turnBegan,
    TResult Function(GameChoiceMade value)? choiceMade,
    TResult Function(GameOutcomeContinued value)? outcomeContinued,
    TResult Function(GameSummaryRequested value)? summaryRequested,
    TResult Function(GameRestarted value)? restarted,
    required TResult orElse(),
  }) {
    if (started != null) {
      return started(this);
    }
    return orElse();
  }
}

abstract class GameStarted implements GameEvent {
  const factory GameStarted() = _$GameStartedImpl;
}

/// @nodoc
abstract class _$$GameDragonConfirmedImplCopyWith<$Res> {
  factory _$$GameDragonConfirmedImplCopyWith(_$GameDragonConfirmedImpl value,
          $Res Function(_$GameDragonConfirmedImpl) then) =
      __$$GameDragonConfirmedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String name, DragonType dragonType, Era era});
}

/// @nodoc
class __$$GameDragonConfirmedImplCopyWithImpl<$Res>
    extends _$GameEventCopyWithImpl<$Res, _$GameDragonConfirmedImpl>
    implements _$$GameDragonConfirmedImplCopyWith<$Res> {
  __$$GameDragonConfirmedImplCopyWithImpl(_$GameDragonConfirmedImpl _value,
      $Res Function(_$GameDragonConfirmedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? dragonType = null,
    Object? era = null,
  }) {
    return _then(_$GameDragonConfirmedImpl(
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

class _$GameDragonConfirmedImpl implements GameDragonConfirmed {
  const _$GameDragonConfirmedImpl(
      {required this.name, required this.dragonType, required this.era});

  @override
  final String name;
  @override
  final DragonType dragonType;
  @override
  final Era era;

  @override
  String toString() {
    return 'GameEvent.dragonConfirmed(name: $name, dragonType: $dragonType, era: $era)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GameDragonConfirmedImpl &&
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
  _$$GameDragonConfirmedImplCopyWith<_$GameDragonConfirmedImpl> get copyWith =>
      __$$GameDragonConfirmedImplCopyWithImpl<_$GameDragonConfirmedImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(String name, DragonType dragonType, Era era)
        dragonConfirmed,
    required TResult Function() turnBegan,
    required TResult Function(ChoiceModel choice) choiceMade,
    required TResult Function(OutcomeModel outcome) outcomeContinued,
    required TResult Function() summaryRequested,
    required TResult Function() restarted,
  }) {
    return dragonConfirmed(name, dragonType, era);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(String name, DragonType dragonType, Era era)?
        dragonConfirmed,
    TResult? Function()? turnBegan,
    TResult? Function(ChoiceModel choice)? choiceMade,
    TResult? Function(OutcomeModel outcome)? outcomeContinued,
    TResult? Function()? summaryRequested,
    TResult? Function()? restarted,
  }) {
    return dragonConfirmed?.call(name, dragonType, era);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(String name, DragonType dragonType, Era era)?
        dragonConfirmed,
    TResult Function()? turnBegan,
    TResult Function(ChoiceModel choice)? choiceMade,
    TResult Function(OutcomeModel outcome)? outcomeContinued,
    TResult Function()? summaryRequested,
    TResult Function()? restarted,
    required TResult orElse(),
  }) {
    if (dragonConfirmed != null) {
      return dragonConfirmed(name, dragonType, era);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GameStarted value) started,
    required TResult Function(GameDragonConfirmed value) dragonConfirmed,
    required TResult Function(GameTurnBegan value) turnBegan,
    required TResult Function(GameChoiceMade value) choiceMade,
    required TResult Function(GameOutcomeContinued value) outcomeContinued,
    required TResult Function(GameSummaryRequested value) summaryRequested,
    required TResult Function(GameRestarted value) restarted,
  }) {
    return dragonConfirmed(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GameStarted value)? started,
    TResult? Function(GameDragonConfirmed value)? dragonConfirmed,
    TResult? Function(GameTurnBegan value)? turnBegan,
    TResult? Function(GameChoiceMade value)? choiceMade,
    TResult? Function(GameOutcomeContinued value)? outcomeContinued,
    TResult? Function(GameSummaryRequested value)? summaryRequested,
    TResult? Function(GameRestarted value)? restarted,
  }) {
    return dragonConfirmed?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GameStarted value)? started,
    TResult Function(GameDragonConfirmed value)? dragonConfirmed,
    TResult Function(GameTurnBegan value)? turnBegan,
    TResult Function(GameChoiceMade value)? choiceMade,
    TResult Function(GameOutcomeContinued value)? outcomeContinued,
    TResult Function(GameSummaryRequested value)? summaryRequested,
    TResult Function(GameRestarted value)? restarted,
    required TResult orElse(),
  }) {
    if (dragonConfirmed != null) {
      return dragonConfirmed(this);
    }
    return orElse();
  }
}

abstract class GameDragonConfirmed implements GameEvent {
  const factory GameDragonConfirmed(
      {required final String name,
      required final DragonType dragonType,
      required final Era era}) = _$GameDragonConfirmedImpl;

  String get name;
  DragonType get dragonType;
  Era get era;
  @JsonKey(ignore: true)
  _$$GameDragonConfirmedImplCopyWith<_$GameDragonConfirmedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$GameTurnBeganImplCopyWith<$Res> {
  factory _$$GameTurnBeganImplCopyWith(
          _$GameTurnBeganImpl value, $Res Function(_$GameTurnBeganImpl) then) =
      __$$GameTurnBeganImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$GameTurnBeganImplCopyWithImpl<$Res>
    extends _$GameEventCopyWithImpl<$Res, _$GameTurnBeganImpl>
    implements _$$GameTurnBeganImplCopyWith<$Res> {
  __$$GameTurnBeganImplCopyWithImpl(
      _$GameTurnBeganImpl _value, $Res Function(_$GameTurnBeganImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$GameTurnBeganImpl implements GameTurnBegan {
  const _$GameTurnBeganImpl();

  @override
  String toString() {
    return 'GameEvent.turnBegan()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$GameTurnBeganImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(String name, DragonType dragonType, Era era)
        dragonConfirmed,
    required TResult Function() turnBegan,
    required TResult Function(ChoiceModel choice) choiceMade,
    required TResult Function(OutcomeModel outcome) outcomeContinued,
    required TResult Function() summaryRequested,
    required TResult Function() restarted,
  }) {
    return turnBegan();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(String name, DragonType dragonType, Era era)?
        dragonConfirmed,
    TResult? Function()? turnBegan,
    TResult? Function(ChoiceModel choice)? choiceMade,
    TResult? Function(OutcomeModel outcome)? outcomeContinued,
    TResult? Function()? summaryRequested,
    TResult? Function()? restarted,
  }) {
    return turnBegan?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(String name, DragonType dragonType, Era era)?
        dragonConfirmed,
    TResult Function()? turnBegan,
    TResult Function(ChoiceModel choice)? choiceMade,
    TResult Function(OutcomeModel outcome)? outcomeContinued,
    TResult Function()? summaryRequested,
    TResult Function()? restarted,
    required TResult orElse(),
  }) {
    if (turnBegan != null) {
      return turnBegan();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GameStarted value) started,
    required TResult Function(GameDragonConfirmed value) dragonConfirmed,
    required TResult Function(GameTurnBegan value) turnBegan,
    required TResult Function(GameChoiceMade value) choiceMade,
    required TResult Function(GameOutcomeContinued value) outcomeContinued,
    required TResult Function(GameSummaryRequested value) summaryRequested,
    required TResult Function(GameRestarted value) restarted,
  }) {
    return turnBegan(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GameStarted value)? started,
    TResult? Function(GameDragonConfirmed value)? dragonConfirmed,
    TResult? Function(GameTurnBegan value)? turnBegan,
    TResult? Function(GameChoiceMade value)? choiceMade,
    TResult? Function(GameOutcomeContinued value)? outcomeContinued,
    TResult? Function(GameSummaryRequested value)? summaryRequested,
    TResult? Function(GameRestarted value)? restarted,
  }) {
    return turnBegan?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GameStarted value)? started,
    TResult Function(GameDragonConfirmed value)? dragonConfirmed,
    TResult Function(GameTurnBegan value)? turnBegan,
    TResult Function(GameChoiceMade value)? choiceMade,
    TResult Function(GameOutcomeContinued value)? outcomeContinued,
    TResult Function(GameSummaryRequested value)? summaryRequested,
    TResult Function(GameRestarted value)? restarted,
    required TResult orElse(),
  }) {
    if (turnBegan != null) {
      return turnBegan(this);
    }
    return orElse();
  }
}

abstract class GameTurnBegan implements GameEvent {
  const factory GameTurnBegan() = _$GameTurnBeganImpl;
}

/// @nodoc
abstract class _$$GameChoiceMadeImplCopyWith<$Res> {
  factory _$$GameChoiceMadeImplCopyWith(_$GameChoiceMadeImpl value,
          $Res Function(_$GameChoiceMadeImpl) then) =
      __$$GameChoiceMadeImplCopyWithImpl<$Res>;
  @useResult
  $Res call({ChoiceModel choice});

  $ChoiceModelCopyWith<$Res> get choice;
}

/// @nodoc
class __$$GameChoiceMadeImplCopyWithImpl<$Res>
    extends _$GameEventCopyWithImpl<$Res, _$GameChoiceMadeImpl>
    implements _$$GameChoiceMadeImplCopyWith<$Res> {
  __$$GameChoiceMadeImplCopyWithImpl(
      _$GameChoiceMadeImpl _value, $Res Function(_$GameChoiceMadeImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? choice = null,
  }) {
    return _then(_$GameChoiceMadeImpl(
      choice: null == choice
          ? _value.choice
          : choice // ignore: cast_nullable_to_non_nullable
              as ChoiceModel,
    ));
  }

  @override
  @pragma('vm:prefer-inline')
  $ChoiceModelCopyWith<$Res> get choice {
    return $ChoiceModelCopyWith<$Res>(_value.choice, (value) {
      return _then(_value.copyWith(choice: value));
    });
  }
}

/// @nodoc

class _$GameChoiceMadeImpl implements GameChoiceMade {
  const _$GameChoiceMadeImpl({required this.choice});

  @override
  final ChoiceModel choice;

  @override
  String toString() {
    return 'GameEvent.choiceMade(choice: $choice)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GameChoiceMadeImpl &&
            (identical(other.choice, choice) || other.choice == choice));
  }

  @override
  int get hashCode => Object.hash(runtimeType, choice);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$GameChoiceMadeImplCopyWith<_$GameChoiceMadeImpl> get copyWith =>
      __$$GameChoiceMadeImplCopyWithImpl<_$GameChoiceMadeImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(String name, DragonType dragonType, Era era)
        dragonConfirmed,
    required TResult Function() turnBegan,
    required TResult Function(ChoiceModel choice) choiceMade,
    required TResult Function(OutcomeModel outcome) outcomeContinued,
    required TResult Function() summaryRequested,
    required TResult Function() restarted,
  }) {
    return choiceMade(choice);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(String name, DragonType dragonType, Era era)?
        dragonConfirmed,
    TResult? Function()? turnBegan,
    TResult? Function(ChoiceModel choice)? choiceMade,
    TResult? Function(OutcomeModel outcome)? outcomeContinued,
    TResult? Function()? summaryRequested,
    TResult? Function()? restarted,
  }) {
    return choiceMade?.call(choice);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(String name, DragonType dragonType, Era era)?
        dragonConfirmed,
    TResult Function()? turnBegan,
    TResult Function(ChoiceModel choice)? choiceMade,
    TResult Function(OutcomeModel outcome)? outcomeContinued,
    TResult Function()? summaryRequested,
    TResult Function()? restarted,
    required TResult orElse(),
  }) {
    if (choiceMade != null) {
      return choiceMade(choice);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GameStarted value) started,
    required TResult Function(GameDragonConfirmed value) dragonConfirmed,
    required TResult Function(GameTurnBegan value) turnBegan,
    required TResult Function(GameChoiceMade value) choiceMade,
    required TResult Function(GameOutcomeContinued value) outcomeContinued,
    required TResult Function(GameSummaryRequested value) summaryRequested,
    required TResult Function(GameRestarted value) restarted,
  }) {
    return choiceMade(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GameStarted value)? started,
    TResult? Function(GameDragonConfirmed value)? dragonConfirmed,
    TResult? Function(GameTurnBegan value)? turnBegan,
    TResult? Function(GameChoiceMade value)? choiceMade,
    TResult? Function(GameOutcomeContinued value)? outcomeContinued,
    TResult? Function(GameSummaryRequested value)? summaryRequested,
    TResult? Function(GameRestarted value)? restarted,
  }) {
    return choiceMade?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GameStarted value)? started,
    TResult Function(GameDragonConfirmed value)? dragonConfirmed,
    TResult Function(GameTurnBegan value)? turnBegan,
    TResult Function(GameChoiceMade value)? choiceMade,
    TResult Function(GameOutcomeContinued value)? outcomeContinued,
    TResult Function(GameSummaryRequested value)? summaryRequested,
    TResult Function(GameRestarted value)? restarted,
    required TResult orElse(),
  }) {
    if (choiceMade != null) {
      return choiceMade(this);
    }
    return orElse();
  }
}

abstract class GameChoiceMade implements GameEvent {
  const factory GameChoiceMade({required final ChoiceModel choice}) =
      _$GameChoiceMadeImpl;

  ChoiceModel get choice;
  @JsonKey(ignore: true)
  _$$GameChoiceMadeImplCopyWith<_$GameChoiceMadeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$GameOutcomeContinuedImplCopyWith<$Res> {
  factory _$$GameOutcomeContinuedImplCopyWith(_$GameOutcomeContinuedImpl value,
          $Res Function(_$GameOutcomeContinuedImpl) then) =
      __$$GameOutcomeContinuedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({OutcomeModel outcome});

  $OutcomeModelCopyWith<$Res> get outcome;
}

/// @nodoc
class __$$GameOutcomeContinuedImplCopyWithImpl<$Res>
    extends _$GameEventCopyWithImpl<$Res, _$GameOutcomeContinuedImpl>
    implements _$$GameOutcomeContinuedImplCopyWith<$Res> {
  __$$GameOutcomeContinuedImplCopyWithImpl(_$GameOutcomeContinuedImpl _value,
      $Res Function(_$GameOutcomeContinuedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? outcome = null,
  }) {
    return _then(_$GameOutcomeContinuedImpl(
      outcome: null == outcome
          ? _value.outcome
          : outcome // ignore: cast_nullable_to_non_nullable
              as OutcomeModel,
    ));
  }

  @override
  @pragma('vm:prefer-inline')
  $OutcomeModelCopyWith<$Res> get outcome {
    return $OutcomeModelCopyWith<$Res>(_value.outcome, (value) {
      return _then(_value.copyWith(outcome: value));
    });
  }
}

/// @nodoc

class _$GameOutcomeContinuedImpl implements GameOutcomeContinued {
  const _$GameOutcomeContinuedImpl({required this.outcome});

  @override
  final OutcomeModel outcome;

  @override
  String toString() {
    return 'GameEvent.outcomeContinued(outcome: $outcome)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GameOutcomeContinuedImpl &&
            (identical(other.outcome, outcome) || other.outcome == outcome));
  }

  @override
  int get hashCode => Object.hash(runtimeType, outcome);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$GameOutcomeContinuedImplCopyWith<_$GameOutcomeContinuedImpl>
      get copyWith =>
          __$$GameOutcomeContinuedImplCopyWithImpl<_$GameOutcomeContinuedImpl>(
              this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(String name, DragonType dragonType, Era era)
        dragonConfirmed,
    required TResult Function() turnBegan,
    required TResult Function(ChoiceModel choice) choiceMade,
    required TResult Function(OutcomeModel outcome) outcomeContinued,
    required TResult Function() summaryRequested,
    required TResult Function() restarted,
  }) {
    return outcomeContinued(outcome);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(String name, DragonType dragonType, Era era)?
        dragonConfirmed,
    TResult? Function()? turnBegan,
    TResult? Function(ChoiceModel choice)? choiceMade,
    TResult? Function(OutcomeModel outcome)? outcomeContinued,
    TResult? Function()? summaryRequested,
    TResult? Function()? restarted,
  }) {
    return outcomeContinued?.call(outcome);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(String name, DragonType dragonType, Era era)?
        dragonConfirmed,
    TResult Function()? turnBegan,
    TResult Function(ChoiceModel choice)? choiceMade,
    TResult Function(OutcomeModel outcome)? outcomeContinued,
    TResult Function()? summaryRequested,
    TResult Function()? restarted,
    required TResult orElse(),
  }) {
    if (outcomeContinued != null) {
      return outcomeContinued(outcome);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GameStarted value) started,
    required TResult Function(GameDragonConfirmed value) dragonConfirmed,
    required TResult Function(GameTurnBegan value) turnBegan,
    required TResult Function(GameChoiceMade value) choiceMade,
    required TResult Function(GameOutcomeContinued value) outcomeContinued,
    required TResult Function(GameSummaryRequested value) summaryRequested,
    required TResult Function(GameRestarted value) restarted,
  }) {
    return outcomeContinued(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GameStarted value)? started,
    TResult? Function(GameDragonConfirmed value)? dragonConfirmed,
    TResult? Function(GameTurnBegan value)? turnBegan,
    TResult? Function(GameChoiceMade value)? choiceMade,
    TResult? Function(GameOutcomeContinued value)? outcomeContinued,
    TResult? Function(GameSummaryRequested value)? summaryRequested,
    TResult? Function(GameRestarted value)? restarted,
  }) {
    return outcomeContinued?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GameStarted value)? started,
    TResult Function(GameDragonConfirmed value)? dragonConfirmed,
    TResult Function(GameTurnBegan value)? turnBegan,
    TResult Function(GameChoiceMade value)? choiceMade,
    TResult Function(GameOutcomeContinued value)? outcomeContinued,
    TResult Function(GameSummaryRequested value)? summaryRequested,
    TResult Function(GameRestarted value)? restarted,
    required TResult orElse(),
  }) {
    if (outcomeContinued != null) {
      return outcomeContinued(this);
    }
    return orElse();
  }
}

abstract class GameOutcomeContinued implements GameEvent {
  const factory GameOutcomeContinued({required final OutcomeModel outcome}) =
      _$GameOutcomeContinuedImpl;

  OutcomeModel get outcome;
  @JsonKey(ignore: true)
  _$$GameOutcomeContinuedImplCopyWith<_$GameOutcomeContinuedImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$GameSummaryRequestedImplCopyWith<$Res> {
  factory _$$GameSummaryRequestedImplCopyWith(_$GameSummaryRequestedImpl value,
          $Res Function(_$GameSummaryRequestedImpl) then) =
      __$$GameSummaryRequestedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$GameSummaryRequestedImplCopyWithImpl<$Res>
    extends _$GameEventCopyWithImpl<$Res, _$GameSummaryRequestedImpl>
    implements _$$GameSummaryRequestedImplCopyWith<$Res> {
  __$$GameSummaryRequestedImplCopyWithImpl(_$GameSummaryRequestedImpl _value,
      $Res Function(_$GameSummaryRequestedImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$GameSummaryRequestedImpl implements GameSummaryRequested {
  const _$GameSummaryRequestedImpl();

  @override
  String toString() {
    return 'GameEvent.summaryRequested()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GameSummaryRequestedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(String name, DragonType dragonType, Era era)
        dragonConfirmed,
    required TResult Function() turnBegan,
    required TResult Function(ChoiceModel choice) choiceMade,
    required TResult Function(OutcomeModel outcome) outcomeContinued,
    required TResult Function() summaryRequested,
    required TResult Function() restarted,
  }) {
    return summaryRequested();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(String name, DragonType dragonType, Era era)?
        dragonConfirmed,
    TResult? Function()? turnBegan,
    TResult? Function(ChoiceModel choice)? choiceMade,
    TResult? Function(OutcomeModel outcome)? outcomeContinued,
    TResult? Function()? summaryRequested,
    TResult? Function()? restarted,
  }) {
    return summaryRequested?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(String name, DragonType dragonType, Era era)?
        dragonConfirmed,
    TResult Function()? turnBegan,
    TResult Function(ChoiceModel choice)? choiceMade,
    TResult Function(OutcomeModel outcome)? outcomeContinued,
    TResult Function()? summaryRequested,
    TResult Function()? restarted,
    required TResult orElse(),
  }) {
    if (summaryRequested != null) {
      return summaryRequested();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GameStarted value) started,
    required TResult Function(GameDragonConfirmed value) dragonConfirmed,
    required TResult Function(GameTurnBegan value) turnBegan,
    required TResult Function(GameChoiceMade value) choiceMade,
    required TResult Function(GameOutcomeContinued value) outcomeContinued,
    required TResult Function(GameSummaryRequested value) summaryRequested,
    required TResult Function(GameRestarted value) restarted,
  }) {
    return summaryRequested(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GameStarted value)? started,
    TResult? Function(GameDragonConfirmed value)? dragonConfirmed,
    TResult? Function(GameTurnBegan value)? turnBegan,
    TResult? Function(GameChoiceMade value)? choiceMade,
    TResult? Function(GameOutcomeContinued value)? outcomeContinued,
    TResult? Function(GameSummaryRequested value)? summaryRequested,
    TResult? Function(GameRestarted value)? restarted,
  }) {
    return summaryRequested?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GameStarted value)? started,
    TResult Function(GameDragonConfirmed value)? dragonConfirmed,
    TResult Function(GameTurnBegan value)? turnBegan,
    TResult Function(GameChoiceMade value)? choiceMade,
    TResult Function(GameOutcomeContinued value)? outcomeContinued,
    TResult Function(GameSummaryRequested value)? summaryRequested,
    TResult Function(GameRestarted value)? restarted,
    required TResult orElse(),
  }) {
    if (summaryRequested != null) {
      return summaryRequested(this);
    }
    return orElse();
  }
}

abstract class GameSummaryRequested implements GameEvent {
  const factory GameSummaryRequested() = _$GameSummaryRequestedImpl;
}

/// @nodoc
abstract class _$$GameRestartedImplCopyWith<$Res> {
  factory _$$GameRestartedImplCopyWith(
          _$GameRestartedImpl value, $Res Function(_$GameRestartedImpl) then) =
      __$$GameRestartedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$GameRestartedImplCopyWithImpl<$Res>
    extends _$GameEventCopyWithImpl<$Res, _$GameRestartedImpl>
    implements _$$GameRestartedImplCopyWith<$Res> {
  __$$GameRestartedImplCopyWithImpl(
      _$GameRestartedImpl _value, $Res Function(_$GameRestartedImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$GameRestartedImpl implements GameRestarted {
  const _$GameRestartedImpl();

  @override
  String toString() {
    return 'GameEvent.restarted()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$GameRestartedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(String name, DragonType dragonType, Era era)
        dragonConfirmed,
    required TResult Function() turnBegan,
    required TResult Function(ChoiceModel choice) choiceMade,
    required TResult Function(OutcomeModel outcome) outcomeContinued,
    required TResult Function() summaryRequested,
    required TResult Function() restarted,
  }) {
    return restarted();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(String name, DragonType dragonType, Era era)?
        dragonConfirmed,
    TResult? Function()? turnBegan,
    TResult? Function(ChoiceModel choice)? choiceMade,
    TResult? Function(OutcomeModel outcome)? outcomeContinued,
    TResult? Function()? summaryRequested,
    TResult? Function()? restarted,
  }) {
    return restarted?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(String name, DragonType dragonType, Era era)?
        dragonConfirmed,
    TResult Function()? turnBegan,
    TResult Function(ChoiceModel choice)? choiceMade,
    TResult Function(OutcomeModel outcome)? outcomeContinued,
    TResult Function()? summaryRequested,
    TResult Function()? restarted,
    required TResult orElse(),
  }) {
    if (restarted != null) {
      return restarted();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GameStarted value) started,
    required TResult Function(GameDragonConfirmed value) dragonConfirmed,
    required TResult Function(GameTurnBegan value) turnBegan,
    required TResult Function(GameChoiceMade value) choiceMade,
    required TResult Function(GameOutcomeContinued value) outcomeContinued,
    required TResult Function(GameSummaryRequested value) summaryRequested,
    required TResult Function(GameRestarted value) restarted,
  }) {
    return restarted(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GameStarted value)? started,
    TResult? Function(GameDragonConfirmed value)? dragonConfirmed,
    TResult? Function(GameTurnBegan value)? turnBegan,
    TResult? Function(GameChoiceMade value)? choiceMade,
    TResult? Function(GameOutcomeContinued value)? outcomeContinued,
    TResult? Function(GameSummaryRequested value)? summaryRequested,
    TResult? Function(GameRestarted value)? restarted,
  }) {
    return restarted?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GameStarted value)? started,
    TResult Function(GameDragonConfirmed value)? dragonConfirmed,
    TResult Function(GameTurnBegan value)? turnBegan,
    TResult Function(GameChoiceMade value)? choiceMade,
    TResult Function(GameOutcomeContinued value)? outcomeContinued,
    TResult Function(GameSummaryRequested value)? summaryRequested,
    TResult Function(GameRestarted value)? restarted,
    required TResult orElse(),
  }) {
    if (restarted != null) {
      return restarted(this);
    }
    return orElse();
  }
}

abstract class GameRestarted implements GameEvent {
  const factory GameRestarted() = _$GameRestartedImpl;
}

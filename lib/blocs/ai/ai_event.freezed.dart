// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ai_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$AIEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            PlayerModel player, List<TurnRecord> recentHistory)
        eventRequested,
    required TResult Function(
            PlayerModel player, EventModel event, ChoiceModel choice)
        choiceSubmitted,
    required TResult Function(PlayerModel player) summaryRequested,
    required TResult Function() cleared,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(PlayerModel player, List<TurnRecord> recentHistory)?
        eventRequested,
    TResult? Function(PlayerModel player, EventModel event, ChoiceModel choice)?
        choiceSubmitted,
    TResult? Function(PlayerModel player)? summaryRequested,
    TResult? Function()? cleared,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(PlayerModel player, List<TurnRecord> recentHistory)?
        eventRequested,
    TResult Function(PlayerModel player, EventModel event, ChoiceModel choice)?
        choiceSubmitted,
    TResult Function(PlayerModel player)? summaryRequested,
    TResult Function()? cleared,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AIEventRequested value) eventRequested,
    required TResult Function(AIChoiceSubmitted value) choiceSubmitted,
    required TResult Function(AISummaryRequested value) summaryRequested,
    required TResult Function(AICleared value) cleared,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AIEventRequested value)? eventRequested,
    TResult? Function(AIChoiceSubmitted value)? choiceSubmitted,
    TResult? Function(AISummaryRequested value)? summaryRequested,
    TResult? Function(AICleared value)? cleared,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AIEventRequested value)? eventRequested,
    TResult Function(AIChoiceSubmitted value)? choiceSubmitted,
    TResult Function(AISummaryRequested value)? summaryRequested,
    TResult Function(AICleared value)? cleared,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AIEventCopyWith<$Res> {
  factory $AIEventCopyWith(AIEvent value, $Res Function(AIEvent) then) =
      _$AIEventCopyWithImpl<$Res, AIEvent>;
}

/// @nodoc
class _$AIEventCopyWithImpl<$Res, $Val extends AIEvent>
    implements $AIEventCopyWith<$Res> {
  _$AIEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$AIEventRequestedImplCopyWith<$Res> {
  factory _$$AIEventRequestedImplCopyWith(_$AIEventRequestedImpl value,
          $Res Function(_$AIEventRequestedImpl) then) =
      __$$AIEventRequestedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({PlayerModel player, List<TurnRecord> recentHistory});

  $PlayerModelCopyWith<$Res> get player;
}

/// @nodoc
class __$$AIEventRequestedImplCopyWithImpl<$Res>
    extends _$AIEventCopyWithImpl<$Res, _$AIEventRequestedImpl>
    implements _$$AIEventRequestedImplCopyWith<$Res> {
  __$$AIEventRequestedImplCopyWithImpl(_$AIEventRequestedImpl _value,
      $Res Function(_$AIEventRequestedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? player = null,
    Object? recentHistory = null,
  }) {
    return _then(_$AIEventRequestedImpl(
      player: null == player
          ? _value.player
          : player // ignore: cast_nullable_to_non_nullable
              as PlayerModel,
      recentHistory: null == recentHistory
          ? _value._recentHistory
          : recentHistory // ignore: cast_nullable_to_non_nullable
              as List<TurnRecord>,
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

class _$AIEventRequestedImpl implements AIEventRequested {
  const _$AIEventRequestedImpl(
      {required this.player,
      final List<TurnRecord> recentHistory = const <TurnRecord>[]})
      : _recentHistory = recentHistory;

  @override
  final PlayerModel player;
  final List<TurnRecord> _recentHistory;
  @override
  @JsonKey()
  List<TurnRecord> get recentHistory {
    if (_recentHistory is EqualUnmodifiableListView) return _recentHistory;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_recentHistory);
  }

  @override
  String toString() {
    return 'AIEvent.eventRequested(player: $player, recentHistory: $recentHistory)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AIEventRequestedImpl &&
            (identical(other.player, player) || other.player == player) &&
            const DeepCollectionEquality()
                .equals(other._recentHistory, _recentHistory));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, player, const DeepCollectionEquality().hash(_recentHistory));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AIEventRequestedImplCopyWith<_$AIEventRequestedImpl> get copyWith =>
      __$$AIEventRequestedImplCopyWithImpl<_$AIEventRequestedImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            PlayerModel player, List<TurnRecord> recentHistory)
        eventRequested,
    required TResult Function(
            PlayerModel player, EventModel event, ChoiceModel choice)
        choiceSubmitted,
    required TResult Function(PlayerModel player) summaryRequested,
    required TResult Function() cleared,
  }) {
    return eventRequested(player, recentHistory);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(PlayerModel player, List<TurnRecord> recentHistory)?
        eventRequested,
    TResult? Function(PlayerModel player, EventModel event, ChoiceModel choice)?
        choiceSubmitted,
    TResult? Function(PlayerModel player)? summaryRequested,
    TResult? Function()? cleared,
  }) {
    return eventRequested?.call(player, recentHistory);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(PlayerModel player, List<TurnRecord> recentHistory)?
        eventRequested,
    TResult Function(PlayerModel player, EventModel event, ChoiceModel choice)?
        choiceSubmitted,
    TResult Function(PlayerModel player)? summaryRequested,
    TResult Function()? cleared,
    required TResult orElse(),
  }) {
    if (eventRequested != null) {
      return eventRequested(player, recentHistory);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AIEventRequested value) eventRequested,
    required TResult Function(AIChoiceSubmitted value) choiceSubmitted,
    required TResult Function(AISummaryRequested value) summaryRequested,
    required TResult Function(AICleared value) cleared,
  }) {
    return eventRequested(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AIEventRequested value)? eventRequested,
    TResult? Function(AIChoiceSubmitted value)? choiceSubmitted,
    TResult? Function(AISummaryRequested value)? summaryRequested,
    TResult? Function(AICleared value)? cleared,
  }) {
    return eventRequested?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AIEventRequested value)? eventRequested,
    TResult Function(AIChoiceSubmitted value)? choiceSubmitted,
    TResult Function(AISummaryRequested value)? summaryRequested,
    TResult Function(AICleared value)? cleared,
    required TResult orElse(),
  }) {
    if (eventRequested != null) {
      return eventRequested(this);
    }
    return orElse();
  }
}

abstract class AIEventRequested implements AIEvent {
  const factory AIEventRequested(
      {required final PlayerModel player,
      final List<TurnRecord> recentHistory}) = _$AIEventRequestedImpl;

  PlayerModel get player;
  List<TurnRecord> get recentHistory;
  @JsonKey(ignore: true)
  _$$AIEventRequestedImplCopyWith<_$AIEventRequestedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$AIChoiceSubmittedImplCopyWith<$Res> {
  factory _$$AIChoiceSubmittedImplCopyWith(_$AIChoiceSubmittedImpl value,
          $Res Function(_$AIChoiceSubmittedImpl) then) =
      __$$AIChoiceSubmittedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({PlayerModel player, EventModel event, ChoiceModel choice});

  $PlayerModelCopyWith<$Res> get player;
  $EventModelCopyWith<$Res> get event;
  $ChoiceModelCopyWith<$Res> get choice;
}

/// @nodoc
class __$$AIChoiceSubmittedImplCopyWithImpl<$Res>
    extends _$AIEventCopyWithImpl<$Res, _$AIChoiceSubmittedImpl>
    implements _$$AIChoiceSubmittedImplCopyWith<$Res> {
  __$$AIChoiceSubmittedImplCopyWithImpl(_$AIChoiceSubmittedImpl _value,
      $Res Function(_$AIChoiceSubmittedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? player = null,
    Object? event = null,
    Object? choice = null,
  }) {
    return _then(_$AIChoiceSubmittedImpl(
      player: null == player
          ? _value.player
          : player // ignore: cast_nullable_to_non_nullable
              as PlayerModel,
      event: null == event
          ? _value.event
          : event // ignore: cast_nullable_to_non_nullable
              as EventModel,
      choice: null == choice
          ? _value.choice
          : choice // ignore: cast_nullable_to_non_nullable
              as ChoiceModel,
    ));
  }

  @override
  @pragma('vm:prefer-inline')
  $PlayerModelCopyWith<$Res> get player {
    return $PlayerModelCopyWith<$Res>(_value.player, (value) {
      return _then(_value.copyWith(player: value));
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $EventModelCopyWith<$Res> get event {
    return $EventModelCopyWith<$Res>(_value.event, (value) {
      return _then(_value.copyWith(event: value));
    });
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

class _$AIChoiceSubmittedImpl implements AIChoiceSubmitted {
  const _$AIChoiceSubmittedImpl(
      {required this.player, required this.event, required this.choice});

  @override
  final PlayerModel player;
  @override
  final EventModel event;
  @override
  final ChoiceModel choice;

  @override
  String toString() {
    return 'AIEvent.choiceSubmitted(player: $player, event: $event, choice: $choice)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AIChoiceSubmittedImpl &&
            (identical(other.player, player) || other.player == player) &&
            (identical(other.event, event) || other.event == event) &&
            (identical(other.choice, choice) || other.choice == choice));
  }

  @override
  int get hashCode => Object.hash(runtimeType, player, event, choice);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AIChoiceSubmittedImplCopyWith<_$AIChoiceSubmittedImpl> get copyWith =>
      __$$AIChoiceSubmittedImplCopyWithImpl<_$AIChoiceSubmittedImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            PlayerModel player, List<TurnRecord> recentHistory)
        eventRequested,
    required TResult Function(
            PlayerModel player, EventModel event, ChoiceModel choice)
        choiceSubmitted,
    required TResult Function(PlayerModel player) summaryRequested,
    required TResult Function() cleared,
  }) {
    return choiceSubmitted(player, event, choice);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(PlayerModel player, List<TurnRecord> recentHistory)?
        eventRequested,
    TResult? Function(PlayerModel player, EventModel event, ChoiceModel choice)?
        choiceSubmitted,
    TResult? Function(PlayerModel player)? summaryRequested,
    TResult? Function()? cleared,
  }) {
    return choiceSubmitted?.call(player, event, choice);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(PlayerModel player, List<TurnRecord> recentHistory)?
        eventRequested,
    TResult Function(PlayerModel player, EventModel event, ChoiceModel choice)?
        choiceSubmitted,
    TResult Function(PlayerModel player)? summaryRequested,
    TResult Function()? cleared,
    required TResult orElse(),
  }) {
    if (choiceSubmitted != null) {
      return choiceSubmitted(player, event, choice);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AIEventRequested value) eventRequested,
    required TResult Function(AIChoiceSubmitted value) choiceSubmitted,
    required TResult Function(AISummaryRequested value) summaryRequested,
    required TResult Function(AICleared value) cleared,
  }) {
    return choiceSubmitted(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AIEventRequested value)? eventRequested,
    TResult? Function(AIChoiceSubmitted value)? choiceSubmitted,
    TResult? Function(AISummaryRequested value)? summaryRequested,
    TResult? Function(AICleared value)? cleared,
  }) {
    return choiceSubmitted?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AIEventRequested value)? eventRequested,
    TResult Function(AIChoiceSubmitted value)? choiceSubmitted,
    TResult Function(AISummaryRequested value)? summaryRequested,
    TResult Function(AICleared value)? cleared,
    required TResult orElse(),
  }) {
    if (choiceSubmitted != null) {
      return choiceSubmitted(this);
    }
    return orElse();
  }
}

abstract class AIChoiceSubmitted implements AIEvent {
  const factory AIChoiceSubmitted(
      {required final PlayerModel player,
      required final EventModel event,
      required final ChoiceModel choice}) = _$AIChoiceSubmittedImpl;

  PlayerModel get player;
  EventModel get event;
  ChoiceModel get choice;
  @JsonKey(ignore: true)
  _$$AIChoiceSubmittedImplCopyWith<_$AIChoiceSubmittedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$AISummaryRequestedImplCopyWith<$Res> {
  factory _$$AISummaryRequestedImplCopyWith(_$AISummaryRequestedImpl value,
          $Res Function(_$AISummaryRequestedImpl) then) =
      __$$AISummaryRequestedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({PlayerModel player});

  $PlayerModelCopyWith<$Res> get player;
}

/// @nodoc
class __$$AISummaryRequestedImplCopyWithImpl<$Res>
    extends _$AIEventCopyWithImpl<$Res, _$AISummaryRequestedImpl>
    implements _$$AISummaryRequestedImplCopyWith<$Res> {
  __$$AISummaryRequestedImplCopyWithImpl(_$AISummaryRequestedImpl _value,
      $Res Function(_$AISummaryRequestedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? player = null,
  }) {
    return _then(_$AISummaryRequestedImpl(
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

class _$AISummaryRequestedImpl implements AISummaryRequested {
  const _$AISummaryRequestedImpl({required this.player});

  @override
  final PlayerModel player;

  @override
  String toString() {
    return 'AIEvent.summaryRequested(player: $player)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AISummaryRequestedImpl &&
            (identical(other.player, player) || other.player == player));
  }

  @override
  int get hashCode => Object.hash(runtimeType, player);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AISummaryRequestedImplCopyWith<_$AISummaryRequestedImpl> get copyWith =>
      __$$AISummaryRequestedImplCopyWithImpl<_$AISummaryRequestedImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            PlayerModel player, List<TurnRecord> recentHistory)
        eventRequested,
    required TResult Function(
            PlayerModel player, EventModel event, ChoiceModel choice)
        choiceSubmitted,
    required TResult Function(PlayerModel player) summaryRequested,
    required TResult Function() cleared,
  }) {
    return summaryRequested(player);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(PlayerModel player, List<TurnRecord> recentHistory)?
        eventRequested,
    TResult? Function(PlayerModel player, EventModel event, ChoiceModel choice)?
        choiceSubmitted,
    TResult? Function(PlayerModel player)? summaryRequested,
    TResult? Function()? cleared,
  }) {
    return summaryRequested?.call(player);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(PlayerModel player, List<TurnRecord> recentHistory)?
        eventRequested,
    TResult Function(PlayerModel player, EventModel event, ChoiceModel choice)?
        choiceSubmitted,
    TResult Function(PlayerModel player)? summaryRequested,
    TResult Function()? cleared,
    required TResult orElse(),
  }) {
    if (summaryRequested != null) {
      return summaryRequested(player);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AIEventRequested value) eventRequested,
    required TResult Function(AIChoiceSubmitted value) choiceSubmitted,
    required TResult Function(AISummaryRequested value) summaryRequested,
    required TResult Function(AICleared value) cleared,
  }) {
    return summaryRequested(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AIEventRequested value)? eventRequested,
    TResult? Function(AIChoiceSubmitted value)? choiceSubmitted,
    TResult? Function(AISummaryRequested value)? summaryRequested,
    TResult? Function(AICleared value)? cleared,
  }) {
    return summaryRequested?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AIEventRequested value)? eventRequested,
    TResult Function(AIChoiceSubmitted value)? choiceSubmitted,
    TResult Function(AISummaryRequested value)? summaryRequested,
    TResult Function(AICleared value)? cleared,
    required TResult orElse(),
  }) {
    if (summaryRequested != null) {
      return summaryRequested(this);
    }
    return orElse();
  }
}

abstract class AISummaryRequested implements AIEvent {
  const factory AISummaryRequested({required final PlayerModel player}) =
      _$AISummaryRequestedImpl;

  PlayerModel get player;
  @JsonKey(ignore: true)
  _$$AISummaryRequestedImplCopyWith<_$AISummaryRequestedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$AIClearedImplCopyWith<$Res> {
  factory _$$AIClearedImplCopyWith(
          _$AIClearedImpl value, $Res Function(_$AIClearedImpl) then) =
      __$$AIClearedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$AIClearedImplCopyWithImpl<$Res>
    extends _$AIEventCopyWithImpl<$Res, _$AIClearedImpl>
    implements _$$AIClearedImplCopyWith<$Res> {
  __$$AIClearedImplCopyWithImpl(
      _$AIClearedImpl _value, $Res Function(_$AIClearedImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$AIClearedImpl implements AICleared {
  const _$AIClearedImpl();

  @override
  String toString() {
    return 'AIEvent.cleared()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$AIClearedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            PlayerModel player, List<TurnRecord> recentHistory)
        eventRequested,
    required TResult Function(
            PlayerModel player, EventModel event, ChoiceModel choice)
        choiceSubmitted,
    required TResult Function(PlayerModel player) summaryRequested,
    required TResult Function() cleared,
  }) {
    return cleared();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(PlayerModel player, List<TurnRecord> recentHistory)?
        eventRequested,
    TResult? Function(PlayerModel player, EventModel event, ChoiceModel choice)?
        choiceSubmitted,
    TResult? Function(PlayerModel player)? summaryRequested,
    TResult? Function()? cleared,
  }) {
    return cleared?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(PlayerModel player, List<TurnRecord> recentHistory)?
        eventRequested,
    TResult Function(PlayerModel player, EventModel event, ChoiceModel choice)?
        choiceSubmitted,
    TResult Function(PlayerModel player)? summaryRequested,
    TResult Function()? cleared,
    required TResult orElse(),
  }) {
    if (cleared != null) {
      return cleared();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AIEventRequested value) eventRequested,
    required TResult Function(AIChoiceSubmitted value) choiceSubmitted,
    required TResult Function(AISummaryRequested value) summaryRequested,
    required TResult Function(AICleared value) cleared,
  }) {
    return cleared(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AIEventRequested value)? eventRequested,
    TResult? Function(AIChoiceSubmitted value)? choiceSubmitted,
    TResult? Function(AISummaryRequested value)? summaryRequested,
    TResult? Function(AICleared value)? cleared,
  }) {
    return cleared?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AIEventRequested value)? eventRequested,
    TResult Function(AIChoiceSubmitted value)? choiceSubmitted,
    TResult Function(AISummaryRequested value)? summaryRequested,
    TResult Function(AICleared value)? cleared,
    required TResult orElse(),
  }) {
    if (cleared != null) {
      return cleared(this);
    }
    return orElse();
  }
}

abstract class AICleared implements AIEvent {
  const factory AICleared() = _$AIClearedImpl;
}

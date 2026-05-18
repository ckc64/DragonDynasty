// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'game_state_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

GameStateModel _$GameStateModelFromJson(Map<String, dynamic> json) {
  return _GameStateModel.fromJson(json);
}

/// @nodoc
mixin _$GameStateModel {
  GamePhase get phase => throw _privateConstructorUsedError;
  EventModel? get currentEvent => throw _privateConstructorUsedError;
  OutcomeModel? get lastOutcome => throw _privateConstructorUsedError;
  String? get selectedChoiceId => throw _privateConstructorUsedError;
  bool get isLoadingEvent => throw _privateConstructorUsedError;
  bool get isLoadingOutcome => throw _privateConstructorUsedError;
  String? get errorMessage => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $GameStateModelCopyWith<GameStateModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GameStateModelCopyWith<$Res> {
  factory $GameStateModelCopyWith(
          GameStateModel value, $Res Function(GameStateModel) then) =
      _$GameStateModelCopyWithImpl<$Res, GameStateModel>;
  @useResult
  $Res call(
      {GamePhase phase,
      EventModel? currentEvent,
      OutcomeModel? lastOutcome,
      String? selectedChoiceId,
      bool isLoadingEvent,
      bool isLoadingOutcome,
      String? errorMessage});

  $EventModelCopyWith<$Res>? get currentEvent;
  $OutcomeModelCopyWith<$Res>? get lastOutcome;
}

/// @nodoc
class _$GameStateModelCopyWithImpl<$Res, $Val extends GameStateModel>
    implements $GameStateModelCopyWith<$Res> {
  _$GameStateModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? phase = null,
    Object? currentEvent = freezed,
    Object? lastOutcome = freezed,
    Object? selectedChoiceId = freezed,
    Object? isLoadingEvent = null,
    Object? isLoadingOutcome = null,
    Object? errorMessage = freezed,
  }) {
    return _then(_value.copyWith(
      phase: null == phase
          ? _value.phase
          : phase // ignore: cast_nullable_to_non_nullable
              as GamePhase,
      currentEvent: freezed == currentEvent
          ? _value.currentEvent
          : currentEvent // ignore: cast_nullable_to_non_nullable
              as EventModel?,
      lastOutcome: freezed == lastOutcome
          ? _value.lastOutcome
          : lastOutcome // ignore: cast_nullable_to_non_nullable
              as OutcomeModel?,
      selectedChoiceId: freezed == selectedChoiceId
          ? _value.selectedChoiceId
          : selectedChoiceId // ignore: cast_nullable_to_non_nullable
              as String?,
      isLoadingEvent: null == isLoadingEvent
          ? _value.isLoadingEvent
          : isLoadingEvent // ignore: cast_nullable_to_non_nullable
              as bool,
      isLoadingOutcome: null == isLoadingOutcome
          ? _value.isLoadingOutcome
          : isLoadingOutcome // ignore: cast_nullable_to_non_nullable
              as bool,
      errorMessage: freezed == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $EventModelCopyWith<$Res>? get currentEvent {
    if (_value.currentEvent == null) {
      return null;
    }

    return $EventModelCopyWith<$Res>(_value.currentEvent!, (value) {
      return _then(_value.copyWith(currentEvent: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $OutcomeModelCopyWith<$Res>? get lastOutcome {
    if (_value.lastOutcome == null) {
      return null;
    }

    return $OutcomeModelCopyWith<$Res>(_value.lastOutcome!, (value) {
      return _then(_value.copyWith(lastOutcome: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$GameStateModelImplCopyWith<$Res>
    implements $GameStateModelCopyWith<$Res> {
  factory _$$GameStateModelImplCopyWith(_$GameStateModelImpl value,
          $Res Function(_$GameStateModelImpl) then) =
      __$$GameStateModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {GamePhase phase,
      EventModel? currentEvent,
      OutcomeModel? lastOutcome,
      String? selectedChoiceId,
      bool isLoadingEvent,
      bool isLoadingOutcome,
      String? errorMessage});

  @override
  $EventModelCopyWith<$Res>? get currentEvent;
  @override
  $OutcomeModelCopyWith<$Res>? get lastOutcome;
}

/// @nodoc
class __$$GameStateModelImplCopyWithImpl<$Res>
    extends _$GameStateModelCopyWithImpl<$Res, _$GameStateModelImpl>
    implements _$$GameStateModelImplCopyWith<$Res> {
  __$$GameStateModelImplCopyWithImpl(
      _$GameStateModelImpl _value, $Res Function(_$GameStateModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? phase = null,
    Object? currentEvent = freezed,
    Object? lastOutcome = freezed,
    Object? selectedChoiceId = freezed,
    Object? isLoadingEvent = null,
    Object? isLoadingOutcome = null,
    Object? errorMessage = freezed,
  }) {
    return _then(_$GameStateModelImpl(
      phase: null == phase
          ? _value.phase
          : phase // ignore: cast_nullable_to_non_nullable
              as GamePhase,
      currentEvent: freezed == currentEvent
          ? _value.currentEvent
          : currentEvent // ignore: cast_nullable_to_non_nullable
              as EventModel?,
      lastOutcome: freezed == lastOutcome
          ? _value.lastOutcome
          : lastOutcome // ignore: cast_nullable_to_non_nullable
              as OutcomeModel?,
      selectedChoiceId: freezed == selectedChoiceId
          ? _value.selectedChoiceId
          : selectedChoiceId // ignore: cast_nullable_to_non_nullable
              as String?,
      isLoadingEvent: null == isLoadingEvent
          ? _value.isLoadingEvent
          : isLoadingEvent // ignore: cast_nullable_to_non_nullable
              as bool,
      isLoadingOutcome: null == isLoadingOutcome
          ? _value.isLoadingOutcome
          : isLoadingOutcome // ignore: cast_nullable_to_non_nullable
              as bool,
      errorMessage: freezed == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GameStateModelImpl extends _GameStateModel {
  const _$GameStateModelImpl(
      {this.phase = GamePhase.idle,
      this.currentEvent,
      this.lastOutcome,
      this.selectedChoiceId,
      this.isLoadingEvent = false,
      this.isLoadingOutcome = false,
      this.errorMessage})
      : super._();

  factory _$GameStateModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$GameStateModelImplFromJson(json);

  @override
  @JsonKey()
  final GamePhase phase;
  @override
  final EventModel? currentEvent;
  @override
  final OutcomeModel? lastOutcome;
  @override
  final String? selectedChoiceId;
  @override
  @JsonKey()
  final bool isLoadingEvent;
  @override
  @JsonKey()
  final bool isLoadingOutcome;
  @override
  final String? errorMessage;

  @override
  String toString() {
    return 'GameStateModel(phase: $phase, currentEvent: $currentEvent, lastOutcome: $lastOutcome, selectedChoiceId: $selectedChoiceId, isLoadingEvent: $isLoadingEvent, isLoadingOutcome: $isLoadingOutcome, errorMessage: $errorMessage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GameStateModelImpl &&
            (identical(other.phase, phase) || other.phase == phase) &&
            (identical(other.currentEvent, currentEvent) ||
                other.currentEvent == currentEvent) &&
            (identical(other.lastOutcome, lastOutcome) ||
                other.lastOutcome == lastOutcome) &&
            (identical(other.selectedChoiceId, selectedChoiceId) ||
                other.selectedChoiceId == selectedChoiceId) &&
            (identical(other.isLoadingEvent, isLoadingEvent) ||
                other.isLoadingEvent == isLoadingEvent) &&
            (identical(other.isLoadingOutcome, isLoadingOutcome) ||
                other.isLoadingOutcome == isLoadingOutcome) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, phase, currentEvent, lastOutcome,
      selectedChoiceId, isLoadingEvent, isLoadingOutcome, errorMessage);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$GameStateModelImplCopyWith<_$GameStateModelImpl> get copyWith =>
      __$$GameStateModelImplCopyWithImpl<_$GameStateModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GameStateModelImplToJson(
      this,
    );
  }
}

abstract class _GameStateModel extends GameStateModel {
  const factory _GameStateModel(
      {final GamePhase phase,
      final EventModel? currentEvent,
      final OutcomeModel? lastOutcome,
      final String? selectedChoiceId,
      final bool isLoadingEvent,
      final bool isLoadingOutcome,
      final String? errorMessage}) = _$GameStateModelImpl;
  const _GameStateModel._() : super._();

  factory _GameStateModel.fromJson(Map<String, dynamic> json) =
      _$GameStateModelImpl.fromJson;

  @override
  GamePhase get phase;
  @override
  EventModel? get currentEvent;
  @override
  OutcomeModel? get lastOutcome;
  @override
  String? get selectedChoiceId;
  @override
  bool get isLoadingEvent;
  @override
  bool get isLoadingOutcome;
  @override
  String? get errorMessage;
  @override
  @JsonKey(ignore: true)
  _$$GameStateModelImplCopyWith<_$GameStateModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

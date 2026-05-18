// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ai_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$AIState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function() loadingEvent,
    required TResult Function(EventModel event) eventReady,
    required TResult Function() loadingOutcome,
    required TResult Function(OutcomeModel outcome) outcomeReady,
    required TResult Function() loadingSummary,
    required TResult Function(String epitaphText) summaryReady,
    required TResult Function(String message) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function()? loadingEvent,
    TResult? Function(EventModel event)? eventReady,
    TResult? Function()? loadingOutcome,
    TResult? Function(OutcomeModel outcome)? outcomeReady,
    TResult? Function()? loadingSummary,
    TResult? Function(String epitaphText)? summaryReady,
    TResult? Function(String message)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function()? loadingEvent,
    TResult Function(EventModel event)? eventReady,
    TResult Function()? loadingOutcome,
    TResult Function(OutcomeModel outcome)? outcomeReady,
    TResult Function()? loadingSummary,
    TResult Function(String epitaphText)? summaryReady,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AIIdle value) idle,
    required TResult Function(AILoadingEvent value) loadingEvent,
    required TResult Function(AIEventReady value) eventReady,
    required TResult Function(AILoadingOutcome value) loadingOutcome,
    required TResult Function(AIOutcomeReady value) outcomeReady,
    required TResult Function(AILoadingSummary value) loadingSummary,
    required TResult Function(AISummaryReady value) summaryReady,
    required TResult Function(AIError value) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AIIdle value)? idle,
    TResult? Function(AILoadingEvent value)? loadingEvent,
    TResult? Function(AIEventReady value)? eventReady,
    TResult? Function(AILoadingOutcome value)? loadingOutcome,
    TResult? Function(AIOutcomeReady value)? outcomeReady,
    TResult? Function(AILoadingSummary value)? loadingSummary,
    TResult? Function(AISummaryReady value)? summaryReady,
    TResult? Function(AIError value)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AIIdle value)? idle,
    TResult Function(AILoadingEvent value)? loadingEvent,
    TResult Function(AIEventReady value)? eventReady,
    TResult Function(AILoadingOutcome value)? loadingOutcome,
    TResult Function(AIOutcomeReady value)? outcomeReady,
    TResult Function(AILoadingSummary value)? loadingSummary,
    TResult Function(AISummaryReady value)? summaryReady,
    TResult Function(AIError value)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AIStateCopyWith<$Res> {
  factory $AIStateCopyWith(AIState value, $Res Function(AIState) then) =
      _$AIStateCopyWithImpl<$Res, AIState>;
}

/// @nodoc
class _$AIStateCopyWithImpl<$Res, $Val extends AIState>
    implements $AIStateCopyWith<$Res> {
  _$AIStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$AIIdleImplCopyWith<$Res> {
  factory _$$AIIdleImplCopyWith(
          _$AIIdleImpl value, $Res Function(_$AIIdleImpl) then) =
      __$$AIIdleImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$AIIdleImplCopyWithImpl<$Res>
    extends _$AIStateCopyWithImpl<$Res, _$AIIdleImpl>
    implements _$$AIIdleImplCopyWith<$Res> {
  __$$AIIdleImplCopyWithImpl(
      _$AIIdleImpl _value, $Res Function(_$AIIdleImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$AIIdleImpl implements AIIdle {
  const _$AIIdleImpl();

  @override
  String toString() {
    return 'AIState.idle()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$AIIdleImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function() loadingEvent,
    required TResult Function(EventModel event) eventReady,
    required TResult Function() loadingOutcome,
    required TResult Function(OutcomeModel outcome) outcomeReady,
    required TResult Function() loadingSummary,
    required TResult Function(String epitaphText) summaryReady,
    required TResult Function(String message) error,
  }) {
    return idle();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function()? loadingEvent,
    TResult? Function(EventModel event)? eventReady,
    TResult? Function()? loadingOutcome,
    TResult? Function(OutcomeModel outcome)? outcomeReady,
    TResult? Function()? loadingSummary,
    TResult? Function(String epitaphText)? summaryReady,
    TResult? Function(String message)? error,
  }) {
    return idle?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function()? loadingEvent,
    TResult Function(EventModel event)? eventReady,
    TResult Function()? loadingOutcome,
    TResult Function(OutcomeModel outcome)? outcomeReady,
    TResult Function()? loadingSummary,
    TResult Function(String epitaphText)? summaryReady,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (idle != null) {
      return idle();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AIIdle value) idle,
    required TResult Function(AILoadingEvent value) loadingEvent,
    required TResult Function(AIEventReady value) eventReady,
    required TResult Function(AILoadingOutcome value) loadingOutcome,
    required TResult Function(AIOutcomeReady value) outcomeReady,
    required TResult Function(AILoadingSummary value) loadingSummary,
    required TResult Function(AISummaryReady value) summaryReady,
    required TResult Function(AIError value) error,
  }) {
    return idle(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AIIdle value)? idle,
    TResult? Function(AILoadingEvent value)? loadingEvent,
    TResult? Function(AIEventReady value)? eventReady,
    TResult? Function(AILoadingOutcome value)? loadingOutcome,
    TResult? Function(AIOutcomeReady value)? outcomeReady,
    TResult? Function(AILoadingSummary value)? loadingSummary,
    TResult? Function(AISummaryReady value)? summaryReady,
    TResult? Function(AIError value)? error,
  }) {
    return idle?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AIIdle value)? idle,
    TResult Function(AILoadingEvent value)? loadingEvent,
    TResult Function(AIEventReady value)? eventReady,
    TResult Function(AILoadingOutcome value)? loadingOutcome,
    TResult Function(AIOutcomeReady value)? outcomeReady,
    TResult Function(AILoadingSummary value)? loadingSummary,
    TResult Function(AISummaryReady value)? summaryReady,
    TResult Function(AIError value)? error,
    required TResult orElse(),
  }) {
    if (idle != null) {
      return idle(this);
    }
    return orElse();
  }
}

abstract class AIIdle implements AIState {
  const factory AIIdle() = _$AIIdleImpl;
}

/// @nodoc
abstract class _$$AILoadingEventImplCopyWith<$Res> {
  factory _$$AILoadingEventImplCopyWith(_$AILoadingEventImpl value,
          $Res Function(_$AILoadingEventImpl) then) =
      __$$AILoadingEventImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$AILoadingEventImplCopyWithImpl<$Res>
    extends _$AIStateCopyWithImpl<$Res, _$AILoadingEventImpl>
    implements _$$AILoadingEventImplCopyWith<$Res> {
  __$$AILoadingEventImplCopyWithImpl(
      _$AILoadingEventImpl _value, $Res Function(_$AILoadingEventImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$AILoadingEventImpl implements AILoadingEvent {
  const _$AILoadingEventImpl();

  @override
  String toString() {
    return 'AIState.loadingEvent()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$AILoadingEventImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function() loadingEvent,
    required TResult Function(EventModel event) eventReady,
    required TResult Function() loadingOutcome,
    required TResult Function(OutcomeModel outcome) outcomeReady,
    required TResult Function() loadingSummary,
    required TResult Function(String epitaphText) summaryReady,
    required TResult Function(String message) error,
  }) {
    return loadingEvent();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function()? loadingEvent,
    TResult? Function(EventModel event)? eventReady,
    TResult? Function()? loadingOutcome,
    TResult? Function(OutcomeModel outcome)? outcomeReady,
    TResult? Function()? loadingSummary,
    TResult? Function(String epitaphText)? summaryReady,
    TResult? Function(String message)? error,
  }) {
    return loadingEvent?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function()? loadingEvent,
    TResult Function(EventModel event)? eventReady,
    TResult Function()? loadingOutcome,
    TResult Function(OutcomeModel outcome)? outcomeReady,
    TResult Function()? loadingSummary,
    TResult Function(String epitaphText)? summaryReady,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (loadingEvent != null) {
      return loadingEvent();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AIIdle value) idle,
    required TResult Function(AILoadingEvent value) loadingEvent,
    required TResult Function(AIEventReady value) eventReady,
    required TResult Function(AILoadingOutcome value) loadingOutcome,
    required TResult Function(AIOutcomeReady value) outcomeReady,
    required TResult Function(AILoadingSummary value) loadingSummary,
    required TResult Function(AISummaryReady value) summaryReady,
    required TResult Function(AIError value) error,
  }) {
    return loadingEvent(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AIIdle value)? idle,
    TResult? Function(AILoadingEvent value)? loadingEvent,
    TResult? Function(AIEventReady value)? eventReady,
    TResult? Function(AILoadingOutcome value)? loadingOutcome,
    TResult? Function(AIOutcomeReady value)? outcomeReady,
    TResult? Function(AILoadingSummary value)? loadingSummary,
    TResult? Function(AISummaryReady value)? summaryReady,
    TResult? Function(AIError value)? error,
  }) {
    return loadingEvent?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AIIdle value)? idle,
    TResult Function(AILoadingEvent value)? loadingEvent,
    TResult Function(AIEventReady value)? eventReady,
    TResult Function(AILoadingOutcome value)? loadingOutcome,
    TResult Function(AIOutcomeReady value)? outcomeReady,
    TResult Function(AILoadingSummary value)? loadingSummary,
    TResult Function(AISummaryReady value)? summaryReady,
    TResult Function(AIError value)? error,
    required TResult orElse(),
  }) {
    if (loadingEvent != null) {
      return loadingEvent(this);
    }
    return orElse();
  }
}

abstract class AILoadingEvent implements AIState {
  const factory AILoadingEvent() = _$AILoadingEventImpl;
}

/// @nodoc
abstract class _$$AIEventReadyImplCopyWith<$Res> {
  factory _$$AIEventReadyImplCopyWith(
          _$AIEventReadyImpl value, $Res Function(_$AIEventReadyImpl) then) =
      __$$AIEventReadyImplCopyWithImpl<$Res>;
  @useResult
  $Res call({EventModel event});

  $EventModelCopyWith<$Res> get event;
}

/// @nodoc
class __$$AIEventReadyImplCopyWithImpl<$Res>
    extends _$AIStateCopyWithImpl<$Res, _$AIEventReadyImpl>
    implements _$$AIEventReadyImplCopyWith<$Res> {
  __$$AIEventReadyImplCopyWithImpl(
      _$AIEventReadyImpl _value, $Res Function(_$AIEventReadyImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? event = null,
  }) {
    return _then(_$AIEventReadyImpl(
      event: null == event
          ? _value.event
          : event // ignore: cast_nullable_to_non_nullable
              as EventModel,
    ));
  }

  @override
  @pragma('vm:prefer-inline')
  $EventModelCopyWith<$Res> get event {
    return $EventModelCopyWith<$Res>(_value.event, (value) {
      return _then(_value.copyWith(event: value));
    });
  }
}

/// @nodoc

class _$AIEventReadyImpl implements AIEventReady {
  const _$AIEventReadyImpl({required this.event});

  @override
  final EventModel event;

  @override
  String toString() {
    return 'AIState.eventReady(event: $event)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AIEventReadyImpl &&
            (identical(other.event, event) || other.event == event));
  }

  @override
  int get hashCode => Object.hash(runtimeType, event);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AIEventReadyImplCopyWith<_$AIEventReadyImpl> get copyWith =>
      __$$AIEventReadyImplCopyWithImpl<_$AIEventReadyImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function() loadingEvent,
    required TResult Function(EventModel event) eventReady,
    required TResult Function() loadingOutcome,
    required TResult Function(OutcomeModel outcome) outcomeReady,
    required TResult Function() loadingSummary,
    required TResult Function(String epitaphText) summaryReady,
    required TResult Function(String message) error,
  }) {
    return eventReady(event);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function()? loadingEvent,
    TResult? Function(EventModel event)? eventReady,
    TResult? Function()? loadingOutcome,
    TResult? Function(OutcomeModel outcome)? outcomeReady,
    TResult? Function()? loadingSummary,
    TResult? Function(String epitaphText)? summaryReady,
    TResult? Function(String message)? error,
  }) {
    return eventReady?.call(event);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function()? loadingEvent,
    TResult Function(EventModel event)? eventReady,
    TResult Function()? loadingOutcome,
    TResult Function(OutcomeModel outcome)? outcomeReady,
    TResult Function()? loadingSummary,
    TResult Function(String epitaphText)? summaryReady,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (eventReady != null) {
      return eventReady(event);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AIIdle value) idle,
    required TResult Function(AILoadingEvent value) loadingEvent,
    required TResult Function(AIEventReady value) eventReady,
    required TResult Function(AILoadingOutcome value) loadingOutcome,
    required TResult Function(AIOutcomeReady value) outcomeReady,
    required TResult Function(AILoadingSummary value) loadingSummary,
    required TResult Function(AISummaryReady value) summaryReady,
    required TResult Function(AIError value) error,
  }) {
    return eventReady(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AIIdle value)? idle,
    TResult? Function(AILoadingEvent value)? loadingEvent,
    TResult? Function(AIEventReady value)? eventReady,
    TResult? Function(AILoadingOutcome value)? loadingOutcome,
    TResult? Function(AIOutcomeReady value)? outcomeReady,
    TResult? Function(AILoadingSummary value)? loadingSummary,
    TResult? Function(AISummaryReady value)? summaryReady,
    TResult? Function(AIError value)? error,
  }) {
    return eventReady?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AIIdle value)? idle,
    TResult Function(AILoadingEvent value)? loadingEvent,
    TResult Function(AIEventReady value)? eventReady,
    TResult Function(AILoadingOutcome value)? loadingOutcome,
    TResult Function(AIOutcomeReady value)? outcomeReady,
    TResult Function(AILoadingSummary value)? loadingSummary,
    TResult Function(AISummaryReady value)? summaryReady,
    TResult Function(AIError value)? error,
    required TResult orElse(),
  }) {
    if (eventReady != null) {
      return eventReady(this);
    }
    return orElse();
  }
}

abstract class AIEventReady implements AIState {
  const factory AIEventReady({required final EventModel event}) =
      _$AIEventReadyImpl;

  EventModel get event;
  @JsonKey(ignore: true)
  _$$AIEventReadyImplCopyWith<_$AIEventReadyImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$AILoadingOutcomeImplCopyWith<$Res> {
  factory _$$AILoadingOutcomeImplCopyWith(_$AILoadingOutcomeImpl value,
          $Res Function(_$AILoadingOutcomeImpl) then) =
      __$$AILoadingOutcomeImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$AILoadingOutcomeImplCopyWithImpl<$Res>
    extends _$AIStateCopyWithImpl<$Res, _$AILoadingOutcomeImpl>
    implements _$$AILoadingOutcomeImplCopyWith<$Res> {
  __$$AILoadingOutcomeImplCopyWithImpl(_$AILoadingOutcomeImpl _value,
      $Res Function(_$AILoadingOutcomeImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$AILoadingOutcomeImpl implements AILoadingOutcome {
  const _$AILoadingOutcomeImpl();

  @override
  String toString() {
    return 'AIState.loadingOutcome()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$AILoadingOutcomeImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function() loadingEvent,
    required TResult Function(EventModel event) eventReady,
    required TResult Function() loadingOutcome,
    required TResult Function(OutcomeModel outcome) outcomeReady,
    required TResult Function() loadingSummary,
    required TResult Function(String epitaphText) summaryReady,
    required TResult Function(String message) error,
  }) {
    return loadingOutcome();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function()? loadingEvent,
    TResult? Function(EventModel event)? eventReady,
    TResult? Function()? loadingOutcome,
    TResult? Function(OutcomeModel outcome)? outcomeReady,
    TResult? Function()? loadingSummary,
    TResult? Function(String epitaphText)? summaryReady,
    TResult? Function(String message)? error,
  }) {
    return loadingOutcome?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function()? loadingEvent,
    TResult Function(EventModel event)? eventReady,
    TResult Function()? loadingOutcome,
    TResult Function(OutcomeModel outcome)? outcomeReady,
    TResult Function()? loadingSummary,
    TResult Function(String epitaphText)? summaryReady,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (loadingOutcome != null) {
      return loadingOutcome();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AIIdle value) idle,
    required TResult Function(AILoadingEvent value) loadingEvent,
    required TResult Function(AIEventReady value) eventReady,
    required TResult Function(AILoadingOutcome value) loadingOutcome,
    required TResult Function(AIOutcomeReady value) outcomeReady,
    required TResult Function(AILoadingSummary value) loadingSummary,
    required TResult Function(AISummaryReady value) summaryReady,
    required TResult Function(AIError value) error,
  }) {
    return loadingOutcome(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AIIdle value)? idle,
    TResult? Function(AILoadingEvent value)? loadingEvent,
    TResult? Function(AIEventReady value)? eventReady,
    TResult? Function(AILoadingOutcome value)? loadingOutcome,
    TResult? Function(AIOutcomeReady value)? outcomeReady,
    TResult? Function(AILoadingSummary value)? loadingSummary,
    TResult? Function(AISummaryReady value)? summaryReady,
    TResult? Function(AIError value)? error,
  }) {
    return loadingOutcome?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AIIdle value)? idle,
    TResult Function(AILoadingEvent value)? loadingEvent,
    TResult Function(AIEventReady value)? eventReady,
    TResult Function(AILoadingOutcome value)? loadingOutcome,
    TResult Function(AIOutcomeReady value)? outcomeReady,
    TResult Function(AILoadingSummary value)? loadingSummary,
    TResult Function(AISummaryReady value)? summaryReady,
    TResult Function(AIError value)? error,
    required TResult orElse(),
  }) {
    if (loadingOutcome != null) {
      return loadingOutcome(this);
    }
    return orElse();
  }
}

abstract class AILoadingOutcome implements AIState {
  const factory AILoadingOutcome() = _$AILoadingOutcomeImpl;
}

/// @nodoc
abstract class _$$AIOutcomeReadyImplCopyWith<$Res> {
  factory _$$AIOutcomeReadyImplCopyWith(_$AIOutcomeReadyImpl value,
          $Res Function(_$AIOutcomeReadyImpl) then) =
      __$$AIOutcomeReadyImplCopyWithImpl<$Res>;
  @useResult
  $Res call({OutcomeModel outcome});

  $OutcomeModelCopyWith<$Res> get outcome;
}

/// @nodoc
class __$$AIOutcomeReadyImplCopyWithImpl<$Res>
    extends _$AIStateCopyWithImpl<$Res, _$AIOutcomeReadyImpl>
    implements _$$AIOutcomeReadyImplCopyWith<$Res> {
  __$$AIOutcomeReadyImplCopyWithImpl(
      _$AIOutcomeReadyImpl _value, $Res Function(_$AIOutcomeReadyImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? outcome = null,
  }) {
    return _then(_$AIOutcomeReadyImpl(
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

class _$AIOutcomeReadyImpl implements AIOutcomeReady {
  const _$AIOutcomeReadyImpl({required this.outcome});

  @override
  final OutcomeModel outcome;

  @override
  String toString() {
    return 'AIState.outcomeReady(outcome: $outcome)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AIOutcomeReadyImpl &&
            (identical(other.outcome, outcome) || other.outcome == outcome));
  }

  @override
  int get hashCode => Object.hash(runtimeType, outcome);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AIOutcomeReadyImplCopyWith<_$AIOutcomeReadyImpl> get copyWith =>
      __$$AIOutcomeReadyImplCopyWithImpl<_$AIOutcomeReadyImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function() loadingEvent,
    required TResult Function(EventModel event) eventReady,
    required TResult Function() loadingOutcome,
    required TResult Function(OutcomeModel outcome) outcomeReady,
    required TResult Function() loadingSummary,
    required TResult Function(String epitaphText) summaryReady,
    required TResult Function(String message) error,
  }) {
    return outcomeReady(outcome);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function()? loadingEvent,
    TResult? Function(EventModel event)? eventReady,
    TResult? Function()? loadingOutcome,
    TResult? Function(OutcomeModel outcome)? outcomeReady,
    TResult? Function()? loadingSummary,
    TResult? Function(String epitaphText)? summaryReady,
    TResult? Function(String message)? error,
  }) {
    return outcomeReady?.call(outcome);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function()? loadingEvent,
    TResult Function(EventModel event)? eventReady,
    TResult Function()? loadingOutcome,
    TResult Function(OutcomeModel outcome)? outcomeReady,
    TResult Function()? loadingSummary,
    TResult Function(String epitaphText)? summaryReady,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (outcomeReady != null) {
      return outcomeReady(outcome);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AIIdle value) idle,
    required TResult Function(AILoadingEvent value) loadingEvent,
    required TResult Function(AIEventReady value) eventReady,
    required TResult Function(AILoadingOutcome value) loadingOutcome,
    required TResult Function(AIOutcomeReady value) outcomeReady,
    required TResult Function(AILoadingSummary value) loadingSummary,
    required TResult Function(AISummaryReady value) summaryReady,
    required TResult Function(AIError value) error,
  }) {
    return outcomeReady(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AIIdle value)? idle,
    TResult? Function(AILoadingEvent value)? loadingEvent,
    TResult? Function(AIEventReady value)? eventReady,
    TResult? Function(AILoadingOutcome value)? loadingOutcome,
    TResult? Function(AIOutcomeReady value)? outcomeReady,
    TResult? Function(AILoadingSummary value)? loadingSummary,
    TResult? Function(AISummaryReady value)? summaryReady,
    TResult? Function(AIError value)? error,
  }) {
    return outcomeReady?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AIIdle value)? idle,
    TResult Function(AILoadingEvent value)? loadingEvent,
    TResult Function(AIEventReady value)? eventReady,
    TResult Function(AILoadingOutcome value)? loadingOutcome,
    TResult Function(AIOutcomeReady value)? outcomeReady,
    TResult Function(AILoadingSummary value)? loadingSummary,
    TResult Function(AISummaryReady value)? summaryReady,
    TResult Function(AIError value)? error,
    required TResult orElse(),
  }) {
    if (outcomeReady != null) {
      return outcomeReady(this);
    }
    return orElse();
  }
}

abstract class AIOutcomeReady implements AIState {
  const factory AIOutcomeReady({required final OutcomeModel outcome}) =
      _$AIOutcomeReadyImpl;

  OutcomeModel get outcome;
  @JsonKey(ignore: true)
  _$$AIOutcomeReadyImplCopyWith<_$AIOutcomeReadyImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$AILoadingSummaryImplCopyWith<$Res> {
  factory _$$AILoadingSummaryImplCopyWith(_$AILoadingSummaryImpl value,
          $Res Function(_$AILoadingSummaryImpl) then) =
      __$$AILoadingSummaryImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$AILoadingSummaryImplCopyWithImpl<$Res>
    extends _$AIStateCopyWithImpl<$Res, _$AILoadingSummaryImpl>
    implements _$$AILoadingSummaryImplCopyWith<$Res> {
  __$$AILoadingSummaryImplCopyWithImpl(_$AILoadingSummaryImpl _value,
      $Res Function(_$AILoadingSummaryImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$AILoadingSummaryImpl implements AILoadingSummary {
  const _$AILoadingSummaryImpl();

  @override
  String toString() {
    return 'AIState.loadingSummary()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$AILoadingSummaryImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function() loadingEvent,
    required TResult Function(EventModel event) eventReady,
    required TResult Function() loadingOutcome,
    required TResult Function(OutcomeModel outcome) outcomeReady,
    required TResult Function() loadingSummary,
    required TResult Function(String epitaphText) summaryReady,
    required TResult Function(String message) error,
  }) {
    return loadingSummary();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function()? loadingEvent,
    TResult? Function(EventModel event)? eventReady,
    TResult? Function()? loadingOutcome,
    TResult? Function(OutcomeModel outcome)? outcomeReady,
    TResult? Function()? loadingSummary,
    TResult? Function(String epitaphText)? summaryReady,
    TResult? Function(String message)? error,
  }) {
    return loadingSummary?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function()? loadingEvent,
    TResult Function(EventModel event)? eventReady,
    TResult Function()? loadingOutcome,
    TResult Function(OutcomeModel outcome)? outcomeReady,
    TResult Function()? loadingSummary,
    TResult Function(String epitaphText)? summaryReady,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (loadingSummary != null) {
      return loadingSummary();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AIIdle value) idle,
    required TResult Function(AILoadingEvent value) loadingEvent,
    required TResult Function(AIEventReady value) eventReady,
    required TResult Function(AILoadingOutcome value) loadingOutcome,
    required TResult Function(AIOutcomeReady value) outcomeReady,
    required TResult Function(AILoadingSummary value) loadingSummary,
    required TResult Function(AISummaryReady value) summaryReady,
    required TResult Function(AIError value) error,
  }) {
    return loadingSummary(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AIIdle value)? idle,
    TResult? Function(AILoadingEvent value)? loadingEvent,
    TResult? Function(AIEventReady value)? eventReady,
    TResult? Function(AILoadingOutcome value)? loadingOutcome,
    TResult? Function(AIOutcomeReady value)? outcomeReady,
    TResult? Function(AILoadingSummary value)? loadingSummary,
    TResult? Function(AISummaryReady value)? summaryReady,
    TResult? Function(AIError value)? error,
  }) {
    return loadingSummary?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AIIdle value)? idle,
    TResult Function(AILoadingEvent value)? loadingEvent,
    TResult Function(AIEventReady value)? eventReady,
    TResult Function(AILoadingOutcome value)? loadingOutcome,
    TResult Function(AIOutcomeReady value)? outcomeReady,
    TResult Function(AILoadingSummary value)? loadingSummary,
    TResult Function(AISummaryReady value)? summaryReady,
    TResult Function(AIError value)? error,
    required TResult orElse(),
  }) {
    if (loadingSummary != null) {
      return loadingSummary(this);
    }
    return orElse();
  }
}

abstract class AILoadingSummary implements AIState {
  const factory AILoadingSummary() = _$AILoadingSummaryImpl;
}

/// @nodoc
abstract class _$$AISummaryReadyImplCopyWith<$Res> {
  factory _$$AISummaryReadyImplCopyWith(_$AISummaryReadyImpl value,
          $Res Function(_$AISummaryReadyImpl) then) =
      __$$AISummaryReadyImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String epitaphText});
}

/// @nodoc
class __$$AISummaryReadyImplCopyWithImpl<$Res>
    extends _$AIStateCopyWithImpl<$Res, _$AISummaryReadyImpl>
    implements _$$AISummaryReadyImplCopyWith<$Res> {
  __$$AISummaryReadyImplCopyWithImpl(
      _$AISummaryReadyImpl _value, $Res Function(_$AISummaryReadyImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? epitaphText = null,
  }) {
    return _then(_$AISummaryReadyImpl(
      epitaphText: null == epitaphText
          ? _value.epitaphText
          : epitaphText // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$AISummaryReadyImpl implements AISummaryReady {
  const _$AISummaryReadyImpl({required this.epitaphText});

  @override
  final String epitaphText;

  @override
  String toString() {
    return 'AIState.summaryReady(epitaphText: $epitaphText)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AISummaryReadyImpl &&
            (identical(other.epitaphText, epitaphText) ||
                other.epitaphText == epitaphText));
  }

  @override
  int get hashCode => Object.hash(runtimeType, epitaphText);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AISummaryReadyImplCopyWith<_$AISummaryReadyImpl> get copyWith =>
      __$$AISummaryReadyImplCopyWithImpl<_$AISummaryReadyImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function() loadingEvent,
    required TResult Function(EventModel event) eventReady,
    required TResult Function() loadingOutcome,
    required TResult Function(OutcomeModel outcome) outcomeReady,
    required TResult Function() loadingSummary,
    required TResult Function(String epitaphText) summaryReady,
    required TResult Function(String message) error,
  }) {
    return summaryReady(epitaphText);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function()? loadingEvent,
    TResult? Function(EventModel event)? eventReady,
    TResult? Function()? loadingOutcome,
    TResult? Function(OutcomeModel outcome)? outcomeReady,
    TResult? Function()? loadingSummary,
    TResult? Function(String epitaphText)? summaryReady,
    TResult? Function(String message)? error,
  }) {
    return summaryReady?.call(epitaphText);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function()? loadingEvent,
    TResult Function(EventModel event)? eventReady,
    TResult Function()? loadingOutcome,
    TResult Function(OutcomeModel outcome)? outcomeReady,
    TResult Function()? loadingSummary,
    TResult Function(String epitaphText)? summaryReady,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (summaryReady != null) {
      return summaryReady(epitaphText);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AIIdle value) idle,
    required TResult Function(AILoadingEvent value) loadingEvent,
    required TResult Function(AIEventReady value) eventReady,
    required TResult Function(AILoadingOutcome value) loadingOutcome,
    required TResult Function(AIOutcomeReady value) outcomeReady,
    required TResult Function(AILoadingSummary value) loadingSummary,
    required TResult Function(AISummaryReady value) summaryReady,
    required TResult Function(AIError value) error,
  }) {
    return summaryReady(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AIIdle value)? idle,
    TResult? Function(AILoadingEvent value)? loadingEvent,
    TResult? Function(AIEventReady value)? eventReady,
    TResult? Function(AILoadingOutcome value)? loadingOutcome,
    TResult? Function(AIOutcomeReady value)? outcomeReady,
    TResult? Function(AILoadingSummary value)? loadingSummary,
    TResult? Function(AISummaryReady value)? summaryReady,
    TResult? Function(AIError value)? error,
  }) {
    return summaryReady?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AIIdle value)? idle,
    TResult Function(AILoadingEvent value)? loadingEvent,
    TResult Function(AIEventReady value)? eventReady,
    TResult Function(AILoadingOutcome value)? loadingOutcome,
    TResult Function(AIOutcomeReady value)? outcomeReady,
    TResult Function(AILoadingSummary value)? loadingSummary,
    TResult Function(AISummaryReady value)? summaryReady,
    TResult Function(AIError value)? error,
    required TResult orElse(),
  }) {
    if (summaryReady != null) {
      return summaryReady(this);
    }
    return orElse();
  }
}

abstract class AISummaryReady implements AIState {
  const factory AISummaryReady({required final String epitaphText}) =
      _$AISummaryReadyImpl;

  String get epitaphText;
  @JsonKey(ignore: true)
  _$$AISummaryReadyImplCopyWith<_$AISummaryReadyImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$AIErrorImplCopyWith<$Res> {
  factory _$$AIErrorImplCopyWith(
          _$AIErrorImpl value, $Res Function(_$AIErrorImpl) then) =
      __$$AIErrorImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String message});
}

/// @nodoc
class __$$AIErrorImplCopyWithImpl<$Res>
    extends _$AIStateCopyWithImpl<$Res, _$AIErrorImpl>
    implements _$$AIErrorImplCopyWith<$Res> {
  __$$AIErrorImplCopyWithImpl(
      _$AIErrorImpl _value, $Res Function(_$AIErrorImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
  }) {
    return _then(_$AIErrorImpl(
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$AIErrorImpl implements AIError {
  const _$AIErrorImpl({required this.message});

  @override
  final String message;

  @override
  String toString() {
    return 'AIState.error(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AIErrorImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AIErrorImplCopyWith<_$AIErrorImpl> get copyWith =>
      __$$AIErrorImplCopyWithImpl<_$AIErrorImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() idle,
    required TResult Function() loadingEvent,
    required TResult Function(EventModel event) eventReady,
    required TResult Function() loadingOutcome,
    required TResult Function(OutcomeModel outcome) outcomeReady,
    required TResult Function() loadingSummary,
    required TResult Function(String epitaphText) summaryReady,
    required TResult Function(String message) error,
  }) {
    return error(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? idle,
    TResult? Function()? loadingEvent,
    TResult? Function(EventModel event)? eventReady,
    TResult? Function()? loadingOutcome,
    TResult? Function(OutcomeModel outcome)? outcomeReady,
    TResult? Function()? loadingSummary,
    TResult? Function(String epitaphText)? summaryReady,
    TResult? Function(String message)? error,
  }) {
    return error?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? idle,
    TResult Function()? loadingEvent,
    TResult Function(EventModel event)? eventReady,
    TResult Function()? loadingOutcome,
    TResult Function(OutcomeModel outcome)? outcomeReady,
    TResult Function()? loadingSummary,
    TResult Function(String epitaphText)? summaryReady,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AIIdle value) idle,
    required TResult Function(AILoadingEvent value) loadingEvent,
    required TResult Function(AIEventReady value) eventReady,
    required TResult Function(AILoadingOutcome value) loadingOutcome,
    required TResult Function(AIOutcomeReady value) outcomeReady,
    required TResult Function(AILoadingSummary value) loadingSummary,
    required TResult Function(AISummaryReady value) summaryReady,
    required TResult Function(AIError value) error,
  }) {
    return error(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AIIdle value)? idle,
    TResult? Function(AILoadingEvent value)? loadingEvent,
    TResult? Function(AIEventReady value)? eventReady,
    TResult? Function(AILoadingOutcome value)? loadingOutcome,
    TResult? Function(AIOutcomeReady value)? outcomeReady,
    TResult? Function(AILoadingSummary value)? loadingSummary,
    TResult? Function(AISummaryReady value)? summaryReady,
    TResult? Function(AIError value)? error,
  }) {
    return error?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AIIdle value)? idle,
    TResult Function(AILoadingEvent value)? loadingEvent,
    TResult Function(AIEventReady value)? eventReady,
    TResult Function(AILoadingOutcome value)? loadingOutcome,
    TResult Function(AIOutcomeReady value)? outcomeReady,
    TResult Function(AILoadingSummary value)? loadingSummary,
    TResult Function(AISummaryReady value)? summaryReady,
    TResult Function(AIError value)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this);
    }
    return orElse();
  }
}

abstract class AIError implements AIState {
  const factory AIError({required final String message}) = _$AIErrorImpl;

  String get message;
  @JsonKey(ignore: true)
  _$$AIErrorImplCopyWith<_$AIErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

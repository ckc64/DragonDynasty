// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'game_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$GameState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() selectingDragon,
    required TResult Function(DragonType selectedType) creatingCharacter,
    required TResult Function() loadingTurn,
    required TResult Function(EventModel event) awaitingChoice,
    required TResult Function() resolvingChoice,
    required TResult Function(OutcomeModel outcome, int previousAge, int newAge,
            LifeStage previousLifeStage, LifeStage newLifeStage)
        showingOutcome,
    required TResult Function(PlayerModel player) gameOver,
    required TResult Function() loadingSummary,
    required TResult Function(PlayerModel player, String epitaphText)
        showingSummary,
    required TResult Function(String message) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? selectingDragon,
    TResult? Function(DragonType selectedType)? creatingCharacter,
    TResult? Function()? loadingTurn,
    TResult? Function(EventModel event)? awaitingChoice,
    TResult? Function()? resolvingChoice,
    TResult? Function(OutcomeModel outcome, int previousAge, int newAge,
            LifeStage previousLifeStage, LifeStage newLifeStage)?
        showingOutcome,
    TResult? Function(PlayerModel player)? gameOver,
    TResult? Function()? loadingSummary,
    TResult? Function(PlayerModel player, String epitaphText)? showingSummary,
    TResult? Function(String message)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? selectingDragon,
    TResult Function(DragonType selectedType)? creatingCharacter,
    TResult Function()? loadingTurn,
    TResult Function(EventModel event)? awaitingChoice,
    TResult Function()? resolvingChoice,
    TResult Function(OutcomeModel outcome, int previousAge, int newAge,
            LifeStage previousLifeStage, LifeStage newLifeStage)?
        showingOutcome,
    TResult Function(PlayerModel player)? gameOver,
    TResult Function()? loadingSummary,
    TResult Function(PlayerModel player, String epitaphText)? showingSummary,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GameInitial value) initial,
    required TResult Function(GameSelectingDragon value) selectingDragon,
    required TResult Function(GameCreatingCharacter value) creatingCharacter,
    required TResult Function(GameLoadingTurn value) loadingTurn,
    required TResult Function(GameAwaitingChoice value) awaitingChoice,
    required TResult Function(GameResolvingChoice value) resolvingChoice,
    required TResult Function(GameShowingOutcome value) showingOutcome,
    required TResult Function(GameGameOver value) gameOver,
    required TResult Function(GameLoadingSummary value) loadingSummary,
    required TResult Function(GameShowingSummary value) showingSummary,
    required TResult Function(GameError value) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GameInitial value)? initial,
    TResult? Function(GameSelectingDragon value)? selectingDragon,
    TResult? Function(GameCreatingCharacter value)? creatingCharacter,
    TResult? Function(GameLoadingTurn value)? loadingTurn,
    TResult? Function(GameAwaitingChoice value)? awaitingChoice,
    TResult? Function(GameResolvingChoice value)? resolvingChoice,
    TResult? Function(GameShowingOutcome value)? showingOutcome,
    TResult? Function(GameGameOver value)? gameOver,
    TResult? Function(GameLoadingSummary value)? loadingSummary,
    TResult? Function(GameShowingSummary value)? showingSummary,
    TResult? Function(GameError value)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GameInitial value)? initial,
    TResult Function(GameSelectingDragon value)? selectingDragon,
    TResult Function(GameCreatingCharacter value)? creatingCharacter,
    TResult Function(GameLoadingTurn value)? loadingTurn,
    TResult Function(GameAwaitingChoice value)? awaitingChoice,
    TResult Function(GameResolvingChoice value)? resolvingChoice,
    TResult Function(GameShowingOutcome value)? showingOutcome,
    TResult Function(GameGameOver value)? gameOver,
    TResult Function(GameLoadingSummary value)? loadingSummary,
    TResult Function(GameShowingSummary value)? showingSummary,
    TResult Function(GameError value)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GameStateCopyWith<$Res> {
  factory $GameStateCopyWith(GameState value, $Res Function(GameState) then) =
      _$GameStateCopyWithImpl<$Res, GameState>;
}

/// @nodoc
class _$GameStateCopyWithImpl<$Res, $Val extends GameState>
    implements $GameStateCopyWith<$Res> {
  _$GameStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$GameInitialImplCopyWith<$Res> {
  factory _$$GameInitialImplCopyWith(
          _$GameInitialImpl value, $Res Function(_$GameInitialImpl) then) =
      __$$GameInitialImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$GameInitialImplCopyWithImpl<$Res>
    extends _$GameStateCopyWithImpl<$Res, _$GameInitialImpl>
    implements _$$GameInitialImplCopyWith<$Res> {
  __$$GameInitialImplCopyWithImpl(
      _$GameInitialImpl _value, $Res Function(_$GameInitialImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$GameInitialImpl implements GameInitial {
  const _$GameInitialImpl();

  @override
  String toString() {
    return 'GameState.initial()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$GameInitialImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() selectingDragon,
    required TResult Function(DragonType selectedType) creatingCharacter,
    required TResult Function() loadingTurn,
    required TResult Function(EventModel event) awaitingChoice,
    required TResult Function() resolvingChoice,
    required TResult Function(OutcomeModel outcome, int previousAge, int newAge,
            LifeStage previousLifeStage, LifeStage newLifeStage)
        showingOutcome,
    required TResult Function(PlayerModel player) gameOver,
    required TResult Function() loadingSummary,
    required TResult Function(PlayerModel player, String epitaphText)
        showingSummary,
    required TResult Function(String message) error,
  }) {
    return initial();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? selectingDragon,
    TResult? Function(DragonType selectedType)? creatingCharacter,
    TResult? Function()? loadingTurn,
    TResult? Function(EventModel event)? awaitingChoice,
    TResult? Function()? resolvingChoice,
    TResult? Function(OutcomeModel outcome, int previousAge, int newAge,
            LifeStage previousLifeStage, LifeStage newLifeStage)?
        showingOutcome,
    TResult? Function(PlayerModel player)? gameOver,
    TResult? Function()? loadingSummary,
    TResult? Function(PlayerModel player, String epitaphText)? showingSummary,
    TResult? Function(String message)? error,
  }) {
    return initial?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? selectingDragon,
    TResult Function(DragonType selectedType)? creatingCharacter,
    TResult Function()? loadingTurn,
    TResult Function(EventModel event)? awaitingChoice,
    TResult Function()? resolvingChoice,
    TResult Function(OutcomeModel outcome, int previousAge, int newAge,
            LifeStage previousLifeStage, LifeStage newLifeStage)?
        showingOutcome,
    TResult Function(PlayerModel player)? gameOver,
    TResult Function()? loadingSummary,
    TResult Function(PlayerModel player, String epitaphText)? showingSummary,
    TResult Function(String message)? error,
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
    required TResult Function(GameInitial value) initial,
    required TResult Function(GameSelectingDragon value) selectingDragon,
    required TResult Function(GameCreatingCharacter value) creatingCharacter,
    required TResult Function(GameLoadingTurn value) loadingTurn,
    required TResult Function(GameAwaitingChoice value) awaitingChoice,
    required TResult Function(GameResolvingChoice value) resolvingChoice,
    required TResult Function(GameShowingOutcome value) showingOutcome,
    required TResult Function(GameGameOver value) gameOver,
    required TResult Function(GameLoadingSummary value) loadingSummary,
    required TResult Function(GameShowingSummary value) showingSummary,
    required TResult Function(GameError value) error,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GameInitial value)? initial,
    TResult? Function(GameSelectingDragon value)? selectingDragon,
    TResult? Function(GameCreatingCharacter value)? creatingCharacter,
    TResult? Function(GameLoadingTurn value)? loadingTurn,
    TResult? Function(GameAwaitingChoice value)? awaitingChoice,
    TResult? Function(GameResolvingChoice value)? resolvingChoice,
    TResult? Function(GameShowingOutcome value)? showingOutcome,
    TResult? Function(GameGameOver value)? gameOver,
    TResult? Function(GameLoadingSummary value)? loadingSummary,
    TResult? Function(GameShowingSummary value)? showingSummary,
    TResult? Function(GameError value)? error,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GameInitial value)? initial,
    TResult Function(GameSelectingDragon value)? selectingDragon,
    TResult Function(GameCreatingCharacter value)? creatingCharacter,
    TResult Function(GameLoadingTurn value)? loadingTurn,
    TResult Function(GameAwaitingChoice value)? awaitingChoice,
    TResult Function(GameResolvingChoice value)? resolvingChoice,
    TResult Function(GameShowingOutcome value)? showingOutcome,
    TResult Function(GameGameOver value)? gameOver,
    TResult Function(GameLoadingSummary value)? loadingSummary,
    TResult Function(GameShowingSummary value)? showingSummary,
    TResult Function(GameError value)? error,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class GameInitial implements GameState {
  const factory GameInitial() = _$GameInitialImpl;
}

/// @nodoc
abstract class _$$GameSelectingDragonImplCopyWith<$Res> {
  factory _$$GameSelectingDragonImplCopyWith(_$GameSelectingDragonImpl value,
          $Res Function(_$GameSelectingDragonImpl) then) =
      __$$GameSelectingDragonImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$GameSelectingDragonImplCopyWithImpl<$Res>
    extends _$GameStateCopyWithImpl<$Res, _$GameSelectingDragonImpl>
    implements _$$GameSelectingDragonImplCopyWith<$Res> {
  __$$GameSelectingDragonImplCopyWithImpl(_$GameSelectingDragonImpl _value,
      $Res Function(_$GameSelectingDragonImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$GameSelectingDragonImpl implements GameSelectingDragon {
  const _$GameSelectingDragonImpl();

  @override
  String toString() {
    return 'GameState.selectingDragon()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GameSelectingDragonImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() selectingDragon,
    required TResult Function(DragonType selectedType) creatingCharacter,
    required TResult Function() loadingTurn,
    required TResult Function(EventModel event) awaitingChoice,
    required TResult Function() resolvingChoice,
    required TResult Function(OutcomeModel outcome, int previousAge, int newAge,
            LifeStage previousLifeStage, LifeStage newLifeStage)
        showingOutcome,
    required TResult Function(PlayerModel player) gameOver,
    required TResult Function() loadingSummary,
    required TResult Function(PlayerModel player, String epitaphText)
        showingSummary,
    required TResult Function(String message) error,
  }) {
    return selectingDragon();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? selectingDragon,
    TResult? Function(DragonType selectedType)? creatingCharacter,
    TResult? Function()? loadingTurn,
    TResult? Function(EventModel event)? awaitingChoice,
    TResult? Function()? resolvingChoice,
    TResult? Function(OutcomeModel outcome, int previousAge, int newAge,
            LifeStage previousLifeStage, LifeStage newLifeStage)?
        showingOutcome,
    TResult? Function(PlayerModel player)? gameOver,
    TResult? Function()? loadingSummary,
    TResult? Function(PlayerModel player, String epitaphText)? showingSummary,
    TResult? Function(String message)? error,
  }) {
    return selectingDragon?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? selectingDragon,
    TResult Function(DragonType selectedType)? creatingCharacter,
    TResult Function()? loadingTurn,
    TResult Function(EventModel event)? awaitingChoice,
    TResult Function()? resolvingChoice,
    TResult Function(OutcomeModel outcome, int previousAge, int newAge,
            LifeStage previousLifeStage, LifeStage newLifeStage)?
        showingOutcome,
    TResult Function(PlayerModel player)? gameOver,
    TResult Function()? loadingSummary,
    TResult Function(PlayerModel player, String epitaphText)? showingSummary,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (selectingDragon != null) {
      return selectingDragon();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GameInitial value) initial,
    required TResult Function(GameSelectingDragon value) selectingDragon,
    required TResult Function(GameCreatingCharacter value) creatingCharacter,
    required TResult Function(GameLoadingTurn value) loadingTurn,
    required TResult Function(GameAwaitingChoice value) awaitingChoice,
    required TResult Function(GameResolvingChoice value) resolvingChoice,
    required TResult Function(GameShowingOutcome value) showingOutcome,
    required TResult Function(GameGameOver value) gameOver,
    required TResult Function(GameLoadingSummary value) loadingSummary,
    required TResult Function(GameShowingSummary value) showingSummary,
    required TResult Function(GameError value) error,
  }) {
    return selectingDragon(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GameInitial value)? initial,
    TResult? Function(GameSelectingDragon value)? selectingDragon,
    TResult? Function(GameCreatingCharacter value)? creatingCharacter,
    TResult? Function(GameLoadingTurn value)? loadingTurn,
    TResult? Function(GameAwaitingChoice value)? awaitingChoice,
    TResult? Function(GameResolvingChoice value)? resolvingChoice,
    TResult? Function(GameShowingOutcome value)? showingOutcome,
    TResult? Function(GameGameOver value)? gameOver,
    TResult? Function(GameLoadingSummary value)? loadingSummary,
    TResult? Function(GameShowingSummary value)? showingSummary,
    TResult? Function(GameError value)? error,
  }) {
    return selectingDragon?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GameInitial value)? initial,
    TResult Function(GameSelectingDragon value)? selectingDragon,
    TResult Function(GameCreatingCharacter value)? creatingCharacter,
    TResult Function(GameLoadingTurn value)? loadingTurn,
    TResult Function(GameAwaitingChoice value)? awaitingChoice,
    TResult Function(GameResolvingChoice value)? resolvingChoice,
    TResult Function(GameShowingOutcome value)? showingOutcome,
    TResult Function(GameGameOver value)? gameOver,
    TResult Function(GameLoadingSummary value)? loadingSummary,
    TResult Function(GameShowingSummary value)? showingSummary,
    TResult Function(GameError value)? error,
    required TResult orElse(),
  }) {
    if (selectingDragon != null) {
      return selectingDragon(this);
    }
    return orElse();
  }
}

abstract class GameSelectingDragon implements GameState {
  const factory GameSelectingDragon() = _$GameSelectingDragonImpl;
}

/// @nodoc
abstract class _$$GameCreatingCharacterImplCopyWith<$Res> {
  factory _$$GameCreatingCharacterImplCopyWith(
          _$GameCreatingCharacterImpl value,
          $Res Function(_$GameCreatingCharacterImpl) then) =
      __$$GameCreatingCharacterImplCopyWithImpl<$Res>;
  @useResult
  $Res call({DragonType selectedType});
}

/// @nodoc
class __$$GameCreatingCharacterImplCopyWithImpl<$Res>
    extends _$GameStateCopyWithImpl<$Res, _$GameCreatingCharacterImpl>
    implements _$$GameCreatingCharacterImplCopyWith<$Res> {
  __$$GameCreatingCharacterImplCopyWithImpl(_$GameCreatingCharacterImpl _value,
      $Res Function(_$GameCreatingCharacterImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? selectedType = null,
  }) {
    return _then(_$GameCreatingCharacterImpl(
      selectedType: null == selectedType
          ? _value.selectedType
          : selectedType // ignore: cast_nullable_to_non_nullable
              as DragonType,
    ));
  }
}

/// @nodoc

class _$GameCreatingCharacterImpl implements GameCreatingCharacter {
  const _$GameCreatingCharacterImpl({required this.selectedType});

  @override
  final DragonType selectedType;

  @override
  String toString() {
    return 'GameState.creatingCharacter(selectedType: $selectedType)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GameCreatingCharacterImpl &&
            (identical(other.selectedType, selectedType) ||
                other.selectedType == selectedType));
  }

  @override
  int get hashCode => Object.hash(runtimeType, selectedType);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$GameCreatingCharacterImplCopyWith<_$GameCreatingCharacterImpl>
      get copyWith => __$$GameCreatingCharacterImplCopyWithImpl<
          _$GameCreatingCharacterImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() selectingDragon,
    required TResult Function(DragonType selectedType) creatingCharacter,
    required TResult Function() loadingTurn,
    required TResult Function(EventModel event) awaitingChoice,
    required TResult Function() resolvingChoice,
    required TResult Function(OutcomeModel outcome, int previousAge, int newAge,
            LifeStage previousLifeStage, LifeStage newLifeStage)
        showingOutcome,
    required TResult Function(PlayerModel player) gameOver,
    required TResult Function() loadingSummary,
    required TResult Function(PlayerModel player, String epitaphText)
        showingSummary,
    required TResult Function(String message) error,
  }) {
    return creatingCharacter(selectedType);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? selectingDragon,
    TResult? Function(DragonType selectedType)? creatingCharacter,
    TResult? Function()? loadingTurn,
    TResult? Function(EventModel event)? awaitingChoice,
    TResult? Function()? resolvingChoice,
    TResult? Function(OutcomeModel outcome, int previousAge, int newAge,
            LifeStage previousLifeStage, LifeStage newLifeStage)?
        showingOutcome,
    TResult? Function(PlayerModel player)? gameOver,
    TResult? Function()? loadingSummary,
    TResult? Function(PlayerModel player, String epitaphText)? showingSummary,
    TResult? Function(String message)? error,
  }) {
    return creatingCharacter?.call(selectedType);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? selectingDragon,
    TResult Function(DragonType selectedType)? creatingCharacter,
    TResult Function()? loadingTurn,
    TResult Function(EventModel event)? awaitingChoice,
    TResult Function()? resolvingChoice,
    TResult Function(OutcomeModel outcome, int previousAge, int newAge,
            LifeStage previousLifeStage, LifeStage newLifeStage)?
        showingOutcome,
    TResult Function(PlayerModel player)? gameOver,
    TResult Function()? loadingSummary,
    TResult Function(PlayerModel player, String epitaphText)? showingSummary,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (creatingCharacter != null) {
      return creatingCharacter(selectedType);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GameInitial value) initial,
    required TResult Function(GameSelectingDragon value) selectingDragon,
    required TResult Function(GameCreatingCharacter value) creatingCharacter,
    required TResult Function(GameLoadingTurn value) loadingTurn,
    required TResult Function(GameAwaitingChoice value) awaitingChoice,
    required TResult Function(GameResolvingChoice value) resolvingChoice,
    required TResult Function(GameShowingOutcome value) showingOutcome,
    required TResult Function(GameGameOver value) gameOver,
    required TResult Function(GameLoadingSummary value) loadingSummary,
    required TResult Function(GameShowingSummary value) showingSummary,
    required TResult Function(GameError value) error,
  }) {
    return creatingCharacter(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GameInitial value)? initial,
    TResult? Function(GameSelectingDragon value)? selectingDragon,
    TResult? Function(GameCreatingCharacter value)? creatingCharacter,
    TResult? Function(GameLoadingTurn value)? loadingTurn,
    TResult? Function(GameAwaitingChoice value)? awaitingChoice,
    TResult? Function(GameResolvingChoice value)? resolvingChoice,
    TResult? Function(GameShowingOutcome value)? showingOutcome,
    TResult? Function(GameGameOver value)? gameOver,
    TResult? Function(GameLoadingSummary value)? loadingSummary,
    TResult? Function(GameShowingSummary value)? showingSummary,
    TResult? Function(GameError value)? error,
  }) {
    return creatingCharacter?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GameInitial value)? initial,
    TResult Function(GameSelectingDragon value)? selectingDragon,
    TResult Function(GameCreatingCharacter value)? creatingCharacter,
    TResult Function(GameLoadingTurn value)? loadingTurn,
    TResult Function(GameAwaitingChoice value)? awaitingChoice,
    TResult Function(GameResolvingChoice value)? resolvingChoice,
    TResult Function(GameShowingOutcome value)? showingOutcome,
    TResult Function(GameGameOver value)? gameOver,
    TResult Function(GameLoadingSummary value)? loadingSummary,
    TResult Function(GameShowingSummary value)? showingSummary,
    TResult Function(GameError value)? error,
    required TResult orElse(),
  }) {
    if (creatingCharacter != null) {
      return creatingCharacter(this);
    }
    return orElse();
  }
}

abstract class GameCreatingCharacter implements GameState {
  const factory GameCreatingCharacter(
      {required final DragonType selectedType}) = _$GameCreatingCharacterImpl;

  DragonType get selectedType;
  @JsonKey(ignore: true)
  _$$GameCreatingCharacterImplCopyWith<_$GameCreatingCharacterImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$GameLoadingTurnImplCopyWith<$Res> {
  factory _$$GameLoadingTurnImplCopyWith(_$GameLoadingTurnImpl value,
          $Res Function(_$GameLoadingTurnImpl) then) =
      __$$GameLoadingTurnImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$GameLoadingTurnImplCopyWithImpl<$Res>
    extends _$GameStateCopyWithImpl<$Res, _$GameLoadingTurnImpl>
    implements _$$GameLoadingTurnImplCopyWith<$Res> {
  __$$GameLoadingTurnImplCopyWithImpl(
      _$GameLoadingTurnImpl _value, $Res Function(_$GameLoadingTurnImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$GameLoadingTurnImpl implements GameLoadingTurn {
  const _$GameLoadingTurnImpl();

  @override
  String toString() {
    return 'GameState.loadingTurn()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$GameLoadingTurnImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() selectingDragon,
    required TResult Function(DragonType selectedType) creatingCharacter,
    required TResult Function() loadingTurn,
    required TResult Function(EventModel event) awaitingChoice,
    required TResult Function() resolvingChoice,
    required TResult Function(OutcomeModel outcome, int previousAge, int newAge,
            LifeStage previousLifeStage, LifeStage newLifeStage)
        showingOutcome,
    required TResult Function(PlayerModel player) gameOver,
    required TResult Function() loadingSummary,
    required TResult Function(PlayerModel player, String epitaphText)
        showingSummary,
    required TResult Function(String message) error,
  }) {
    return loadingTurn();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? selectingDragon,
    TResult? Function(DragonType selectedType)? creatingCharacter,
    TResult? Function()? loadingTurn,
    TResult? Function(EventModel event)? awaitingChoice,
    TResult? Function()? resolvingChoice,
    TResult? Function(OutcomeModel outcome, int previousAge, int newAge,
            LifeStage previousLifeStage, LifeStage newLifeStage)?
        showingOutcome,
    TResult? Function(PlayerModel player)? gameOver,
    TResult? Function()? loadingSummary,
    TResult? Function(PlayerModel player, String epitaphText)? showingSummary,
    TResult? Function(String message)? error,
  }) {
    return loadingTurn?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? selectingDragon,
    TResult Function(DragonType selectedType)? creatingCharacter,
    TResult Function()? loadingTurn,
    TResult Function(EventModel event)? awaitingChoice,
    TResult Function()? resolvingChoice,
    TResult Function(OutcomeModel outcome, int previousAge, int newAge,
            LifeStage previousLifeStage, LifeStage newLifeStage)?
        showingOutcome,
    TResult Function(PlayerModel player)? gameOver,
    TResult Function()? loadingSummary,
    TResult Function(PlayerModel player, String epitaphText)? showingSummary,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (loadingTurn != null) {
      return loadingTurn();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GameInitial value) initial,
    required TResult Function(GameSelectingDragon value) selectingDragon,
    required TResult Function(GameCreatingCharacter value) creatingCharacter,
    required TResult Function(GameLoadingTurn value) loadingTurn,
    required TResult Function(GameAwaitingChoice value) awaitingChoice,
    required TResult Function(GameResolvingChoice value) resolvingChoice,
    required TResult Function(GameShowingOutcome value) showingOutcome,
    required TResult Function(GameGameOver value) gameOver,
    required TResult Function(GameLoadingSummary value) loadingSummary,
    required TResult Function(GameShowingSummary value) showingSummary,
    required TResult Function(GameError value) error,
  }) {
    return loadingTurn(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GameInitial value)? initial,
    TResult? Function(GameSelectingDragon value)? selectingDragon,
    TResult? Function(GameCreatingCharacter value)? creatingCharacter,
    TResult? Function(GameLoadingTurn value)? loadingTurn,
    TResult? Function(GameAwaitingChoice value)? awaitingChoice,
    TResult? Function(GameResolvingChoice value)? resolvingChoice,
    TResult? Function(GameShowingOutcome value)? showingOutcome,
    TResult? Function(GameGameOver value)? gameOver,
    TResult? Function(GameLoadingSummary value)? loadingSummary,
    TResult? Function(GameShowingSummary value)? showingSummary,
    TResult? Function(GameError value)? error,
  }) {
    return loadingTurn?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GameInitial value)? initial,
    TResult Function(GameSelectingDragon value)? selectingDragon,
    TResult Function(GameCreatingCharacter value)? creatingCharacter,
    TResult Function(GameLoadingTurn value)? loadingTurn,
    TResult Function(GameAwaitingChoice value)? awaitingChoice,
    TResult Function(GameResolvingChoice value)? resolvingChoice,
    TResult Function(GameShowingOutcome value)? showingOutcome,
    TResult Function(GameGameOver value)? gameOver,
    TResult Function(GameLoadingSummary value)? loadingSummary,
    TResult Function(GameShowingSummary value)? showingSummary,
    TResult Function(GameError value)? error,
    required TResult orElse(),
  }) {
    if (loadingTurn != null) {
      return loadingTurn(this);
    }
    return orElse();
  }
}

abstract class GameLoadingTurn implements GameState {
  const factory GameLoadingTurn() = _$GameLoadingTurnImpl;
}

/// @nodoc
abstract class _$$GameAwaitingChoiceImplCopyWith<$Res> {
  factory _$$GameAwaitingChoiceImplCopyWith(_$GameAwaitingChoiceImpl value,
          $Res Function(_$GameAwaitingChoiceImpl) then) =
      __$$GameAwaitingChoiceImplCopyWithImpl<$Res>;
  @useResult
  $Res call({EventModel event});

  $EventModelCopyWith<$Res> get event;
}

/// @nodoc
class __$$GameAwaitingChoiceImplCopyWithImpl<$Res>
    extends _$GameStateCopyWithImpl<$Res, _$GameAwaitingChoiceImpl>
    implements _$$GameAwaitingChoiceImplCopyWith<$Res> {
  __$$GameAwaitingChoiceImplCopyWithImpl(_$GameAwaitingChoiceImpl _value,
      $Res Function(_$GameAwaitingChoiceImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? event = null,
  }) {
    return _then(_$GameAwaitingChoiceImpl(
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

class _$GameAwaitingChoiceImpl implements GameAwaitingChoice {
  const _$GameAwaitingChoiceImpl({required this.event});

  @override
  final EventModel event;

  @override
  String toString() {
    return 'GameState.awaitingChoice(event: $event)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GameAwaitingChoiceImpl &&
            (identical(other.event, event) || other.event == event));
  }

  @override
  int get hashCode => Object.hash(runtimeType, event);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$GameAwaitingChoiceImplCopyWith<_$GameAwaitingChoiceImpl> get copyWith =>
      __$$GameAwaitingChoiceImplCopyWithImpl<_$GameAwaitingChoiceImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() selectingDragon,
    required TResult Function(DragonType selectedType) creatingCharacter,
    required TResult Function() loadingTurn,
    required TResult Function(EventModel event) awaitingChoice,
    required TResult Function() resolvingChoice,
    required TResult Function(OutcomeModel outcome, int previousAge, int newAge,
            LifeStage previousLifeStage, LifeStage newLifeStage)
        showingOutcome,
    required TResult Function(PlayerModel player) gameOver,
    required TResult Function() loadingSummary,
    required TResult Function(PlayerModel player, String epitaphText)
        showingSummary,
    required TResult Function(String message) error,
  }) {
    return awaitingChoice(event);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? selectingDragon,
    TResult? Function(DragonType selectedType)? creatingCharacter,
    TResult? Function()? loadingTurn,
    TResult? Function(EventModel event)? awaitingChoice,
    TResult? Function()? resolvingChoice,
    TResult? Function(OutcomeModel outcome, int previousAge, int newAge,
            LifeStage previousLifeStage, LifeStage newLifeStage)?
        showingOutcome,
    TResult? Function(PlayerModel player)? gameOver,
    TResult? Function()? loadingSummary,
    TResult? Function(PlayerModel player, String epitaphText)? showingSummary,
    TResult? Function(String message)? error,
  }) {
    return awaitingChoice?.call(event);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? selectingDragon,
    TResult Function(DragonType selectedType)? creatingCharacter,
    TResult Function()? loadingTurn,
    TResult Function(EventModel event)? awaitingChoice,
    TResult Function()? resolvingChoice,
    TResult Function(OutcomeModel outcome, int previousAge, int newAge,
            LifeStage previousLifeStage, LifeStage newLifeStage)?
        showingOutcome,
    TResult Function(PlayerModel player)? gameOver,
    TResult Function()? loadingSummary,
    TResult Function(PlayerModel player, String epitaphText)? showingSummary,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (awaitingChoice != null) {
      return awaitingChoice(event);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GameInitial value) initial,
    required TResult Function(GameSelectingDragon value) selectingDragon,
    required TResult Function(GameCreatingCharacter value) creatingCharacter,
    required TResult Function(GameLoadingTurn value) loadingTurn,
    required TResult Function(GameAwaitingChoice value) awaitingChoice,
    required TResult Function(GameResolvingChoice value) resolvingChoice,
    required TResult Function(GameShowingOutcome value) showingOutcome,
    required TResult Function(GameGameOver value) gameOver,
    required TResult Function(GameLoadingSummary value) loadingSummary,
    required TResult Function(GameShowingSummary value) showingSummary,
    required TResult Function(GameError value) error,
  }) {
    return awaitingChoice(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GameInitial value)? initial,
    TResult? Function(GameSelectingDragon value)? selectingDragon,
    TResult? Function(GameCreatingCharacter value)? creatingCharacter,
    TResult? Function(GameLoadingTurn value)? loadingTurn,
    TResult? Function(GameAwaitingChoice value)? awaitingChoice,
    TResult? Function(GameResolvingChoice value)? resolvingChoice,
    TResult? Function(GameShowingOutcome value)? showingOutcome,
    TResult? Function(GameGameOver value)? gameOver,
    TResult? Function(GameLoadingSummary value)? loadingSummary,
    TResult? Function(GameShowingSummary value)? showingSummary,
    TResult? Function(GameError value)? error,
  }) {
    return awaitingChoice?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GameInitial value)? initial,
    TResult Function(GameSelectingDragon value)? selectingDragon,
    TResult Function(GameCreatingCharacter value)? creatingCharacter,
    TResult Function(GameLoadingTurn value)? loadingTurn,
    TResult Function(GameAwaitingChoice value)? awaitingChoice,
    TResult Function(GameResolvingChoice value)? resolvingChoice,
    TResult Function(GameShowingOutcome value)? showingOutcome,
    TResult Function(GameGameOver value)? gameOver,
    TResult Function(GameLoadingSummary value)? loadingSummary,
    TResult Function(GameShowingSummary value)? showingSummary,
    TResult Function(GameError value)? error,
    required TResult orElse(),
  }) {
    if (awaitingChoice != null) {
      return awaitingChoice(this);
    }
    return orElse();
  }
}

abstract class GameAwaitingChoice implements GameState {
  const factory GameAwaitingChoice({required final EventModel event}) =
      _$GameAwaitingChoiceImpl;

  EventModel get event;
  @JsonKey(ignore: true)
  _$$GameAwaitingChoiceImplCopyWith<_$GameAwaitingChoiceImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$GameResolvingChoiceImplCopyWith<$Res> {
  factory _$$GameResolvingChoiceImplCopyWith(_$GameResolvingChoiceImpl value,
          $Res Function(_$GameResolvingChoiceImpl) then) =
      __$$GameResolvingChoiceImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$GameResolvingChoiceImplCopyWithImpl<$Res>
    extends _$GameStateCopyWithImpl<$Res, _$GameResolvingChoiceImpl>
    implements _$$GameResolvingChoiceImplCopyWith<$Res> {
  __$$GameResolvingChoiceImplCopyWithImpl(_$GameResolvingChoiceImpl _value,
      $Res Function(_$GameResolvingChoiceImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$GameResolvingChoiceImpl implements GameResolvingChoice {
  const _$GameResolvingChoiceImpl();

  @override
  String toString() {
    return 'GameState.resolvingChoice()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GameResolvingChoiceImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() selectingDragon,
    required TResult Function(DragonType selectedType) creatingCharacter,
    required TResult Function() loadingTurn,
    required TResult Function(EventModel event) awaitingChoice,
    required TResult Function() resolvingChoice,
    required TResult Function(OutcomeModel outcome, int previousAge, int newAge,
            LifeStage previousLifeStage, LifeStage newLifeStage)
        showingOutcome,
    required TResult Function(PlayerModel player) gameOver,
    required TResult Function() loadingSummary,
    required TResult Function(PlayerModel player, String epitaphText)
        showingSummary,
    required TResult Function(String message) error,
  }) {
    return resolvingChoice();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? selectingDragon,
    TResult? Function(DragonType selectedType)? creatingCharacter,
    TResult? Function()? loadingTurn,
    TResult? Function(EventModel event)? awaitingChoice,
    TResult? Function()? resolvingChoice,
    TResult? Function(OutcomeModel outcome, int previousAge, int newAge,
            LifeStage previousLifeStage, LifeStage newLifeStage)?
        showingOutcome,
    TResult? Function(PlayerModel player)? gameOver,
    TResult? Function()? loadingSummary,
    TResult? Function(PlayerModel player, String epitaphText)? showingSummary,
    TResult? Function(String message)? error,
  }) {
    return resolvingChoice?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? selectingDragon,
    TResult Function(DragonType selectedType)? creatingCharacter,
    TResult Function()? loadingTurn,
    TResult Function(EventModel event)? awaitingChoice,
    TResult Function()? resolvingChoice,
    TResult Function(OutcomeModel outcome, int previousAge, int newAge,
            LifeStage previousLifeStage, LifeStage newLifeStage)?
        showingOutcome,
    TResult Function(PlayerModel player)? gameOver,
    TResult Function()? loadingSummary,
    TResult Function(PlayerModel player, String epitaphText)? showingSummary,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (resolvingChoice != null) {
      return resolvingChoice();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GameInitial value) initial,
    required TResult Function(GameSelectingDragon value) selectingDragon,
    required TResult Function(GameCreatingCharacter value) creatingCharacter,
    required TResult Function(GameLoadingTurn value) loadingTurn,
    required TResult Function(GameAwaitingChoice value) awaitingChoice,
    required TResult Function(GameResolvingChoice value) resolvingChoice,
    required TResult Function(GameShowingOutcome value) showingOutcome,
    required TResult Function(GameGameOver value) gameOver,
    required TResult Function(GameLoadingSummary value) loadingSummary,
    required TResult Function(GameShowingSummary value) showingSummary,
    required TResult Function(GameError value) error,
  }) {
    return resolvingChoice(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GameInitial value)? initial,
    TResult? Function(GameSelectingDragon value)? selectingDragon,
    TResult? Function(GameCreatingCharacter value)? creatingCharacter,
    TResult? Function(GameLoadingTurn value)? loadingTurn,
    TResult? Function(GameAwaitingChoice value)? awaitingChoice,
    TResult? Function(GameResolvingChoice value)? resolvingChoice,
    TResult? Function(GameShowingOutcome value)? showingOutcome,
    TResult? Function(GameGameOver value)? gameOver,
    TResult? Function(GameLoadingSummary value)? loadingSummary,
    TResult? Function(GameShowingSummary value)? showingSummary,
    TResult? Function(GameError value)? error,
  }) {
    return resolvingChoice?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GameInitial value)? initial,
    TResult Function(GameSelectingDragon value)? selectingDragon,
    TResult Function(GameCreatingCharacter value)? creatingCharacter,
    TResult Function(GameLoadingTurn value)? loadingTurn,
    TResult Function(GameAwaitingChoice value)? awaitingChoice,
    TResult Function(GameResolvingChoice value)? resolvingChoice,
    TResult Function(GameShowingOutcome value)? showingOutcome,
    TResult Function(GameGameOver value)? gameOver,
    TResult Function(GameLoadingSummary value)? loadingSummary,
    TResult Function(GameShowingSummary value)? showingSummary,
    TResult Function(GameError value)? error,
    required TResult orElse(),
  }) {
    if (resolvingChoice != null) {
      return resolvingChoice(this);
    }
    return orElse();
  }
}

abstract class GameResolvingChoice implements GameState {
  const factory GameResolvingChoice() = _$GameResolvingChoiceImpl;
}

/// @nodoc
abstract class _$$GameShowingOutcomeImplCopyWith<$Res> {
  factory _$$GameShowingOutcomeImplCopyWith(_$GameShowingOutcomeImpl value,
          $Res Function(_$GameShowingOutcomeImpl) then) =
      __$$GameShowingOutcomeImplCopyWithImpl<$Res>;
  @useResult
  $Res call(
      {OutcomeModel outcome,
      int previousAge,
      int newAge,
      LifeStage previousLifeStage,
      LifeStage newLifeStage});

  $OutcomeModelCopyWith<$Res> get outcome;
}

/// @nodoc
class __$$GameShowingOutcomeImplCopyWithImpl<$Res>
    extends _$GameStateCopyWithImpl<$Res, _$GameShowingOutcomeImpl>
    implements _$$GameShowingOutcomeImplCopyWith<$Res> {
  __$$GameShowingOutcomeImplCopyWithImpl(_$GameShowingOutcomeImpl _value,
      $Res Function(_$GameShowingOutcomeImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? outcome = null,
    Object? previousAge = null,
    Object? newAge = null,
    Object? previousLifeStage = null,
    Object? newLifeStage = null,
  }) {
    return _then(_$GameShowingOutcomeImpl(
      outcome: null == outcome
          ? _value.outcome
          : outcome // ignore: cast_nullable_to_non_nullable
              as OutcomeModel,
      previousAge: null == previousAge
          ? _value.previousAge
          : previousAge // ignore: cast_nullable_to_non_nullable
              as int,
      newAge: null == newAge
          ? _value.newAge
          : newAge // ignore: cast_nullable_to_non_nullable
              as int,
      previousLifeStage: null == previousLifeStage
          ? _value.previousLifeStage
          : previousLifeStage // ignore: cast_nullable_to_non_nullable
              as LifeStage,
      newLifeStage: null == newLifeStage
          ? _value.newLifeStage
          : newLifeStage // ignore: cast_nullable_to_non_nullable
              as LifeStage,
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

class _$GameShowingOutcomeImpl implements GameShowingOutcome {
  const _$GameShowingOutcomeImpl(
      {required this.outcome,
      required this.previousAge,
      required this.newAge,
      required this.previousLifeStage,
      required this.newLifeStage});

  @override
  final OutcomeModel outcome;
  @override
  final int previousAge;
  @override
  final int newAge;
  @override
  final LifeStage previousLifeStage;
  @override
  final LifeStage newLifeStage;

  @override
  String toString() {
    return 'GameState.showingOutcome(outcome: $outcome, previousAge: $previousAge, newAge: $newAge, previousLifeStage: $previousLifeStage, newLifeStage: $newLifeStage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GameShowingOutcomeImpl &&
            (identical(other.outcome, outcome) || other.outcome == outcome) &&
            (identical(other.previousAge, previousAge) ||
                other.previousAge == previousAge) &&
            (identical(other.newAge, newAge) || other.newAge == newAge) &&
            (identical(other.previousLifeStage, previousLifeStage) ||
                other.previousLifeStage == previousLifeStage) &&
            (identical(other.newLifeStage, newLifeStage) ||
                other.newLifeStage == newLifeStage));
  }

  @override
  int get hashCode => Object.hash(runtimeType, outcome, previousAge, newAge,
      previousLifeStage, newLifeStage);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$GameShowingOutcomeImplCopyWith<_$GameShowingOutcomeImpl> get copyWith =>
      __$$GameShowingOutcomeImplCopyWithImpl<_$GameShowingOutcomeImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() selectingDragon,
    required TResult Function(DragonType selectedType) creatingCharacter,
    required TResult Function() loadingTurn,
    required TResult Function(EventModel event) awaitingChoice,
    required TResult Function() resolvingChoice,
    required TResult Function(OutcomeModel outcome, int previousAge, int newAge,
            LifeStage previousLifeStage, LifeStage newLifeStage)
        showingOutcome,
    required TResult Function(PlayerModel player) gameOver,
    required TResult Function() loadingSummary,
    required TResult Function(PlayerModel player, String epitaphText)
        showingSummary,
    required TResult Function(String message) error,
  }) {
    return showingOutcome(
        outcome, previousAge, newAge, previousLifeStage, newLifeStage);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? selectingDragon,
    TResult? Function(DragonType selectedType)? creatingCharacter,
    TResult? Function()? loadingTurn,
    TResult? Function(EventModel event)? awaitingChoice,
    TResult? Function()? resolvingChoice,
    TResult? Function(OutcomeModel outcome, int previousAge, int newAge,
            LifeStage previousLifeStage, LifeStage newLifeStage)?
        showingOutcome,
    TResult? Function(PlayerModel player)? gameOver,
    TResult? Function()? loadingSummary,
    TResult? Function(PlayerModel player, String epitaphText)? showingSummary,
    TResult? Function(String message)? error,
  }) {
    return showingOutcome?.call(
        outcome, previousAge, newAge, previousLifeStage, newLifeStage);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? selectingDragon,
    TResult Function(DragonType selectedType)? creatingCharacter,
    TResult Function()? loadingTurn,
    TResult Function(EventModel event)? awaitingChoice,
    TResult Function()? resolvingChoice,
    TResult Function(OutcomeModel outcome, int previousAge, int newAge,
            LifeStage previousLifeStage, LifeStage newLifeStage)?
        showingOutcome,
    TResult Function(PlayerModel player)? gameOver,
    TResult Function()? loadingSummary,
    TResult Function(PlayerModel player, String epitaphText)? showingSummary,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (showingOutcome != null) {
      return showingOutcome(
          outcome, previousAge, newAge, previousLifeStage, newLifeStage);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GameInitial value) initial,
    required TResult Function(GameSelectingDragon value) selectingDragon,
    required TResult Function(GameCreatingCharacter value) creatingCharacter,
    required TResult Function(GameLoadingTurn value) loadingTurn,
    required TResult Function(GameAwaitingChoice value) awaitingChoice,
    required TResult Function(GameResolvingChoice value) resolvingChoice,
    required TResult Function(GameShowingOutcome value) showingOutcome,
    required TResult Function(GameGameOver value) gameOver,
    required TResult Function(GameLoadingSummary value) loadingSummary,
    required TResult Function(GameShowingSummary value) showingSummary,
    required TResult Function(GameError value) error,
  }) {
    return showingOutcome(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GameInitial value)? initial,
    TResult? Function(GameSelectingDragon value)? selectingDragon,
    TResult? Function(GameCreatingCharacter value)? creatingCharacter,
    TResult? Function(GameLoadingTurn value)? loadingTurn,
    TResult? Function(GameAwaitingChoice value)? awaitingChoice,
    TResult? Function(GameResolvingChoice value)? resolvingChoice,
    TResult? Function(GameShowingOutcome value)? showingOutcome,
    TResult? Function(GameGameOver value)? gameOver,
    TResult? Function(GameLoadingSummary value)? loadingSummary,
    TResult? Function(GameShowingSummary value)? showingSummary,
    TResult? Function(GameError value)? error,
  }) {
    return showingOutcome?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GameInitial value)? initial,
    TResult Function(GameSelectingDragon value)? selectingDragon,
    TResult Function(GameCreatingCharacter value)? creatingCharacter,
    TResult Function(GameLoadingTurn value)? loadingTurn,
    TResult Function(GameAwaitingChoice value)? awaitingChoice,
    TResult Function(GameResolvingChoice value)? resolvingChoice,
    TResult Function(GameShowingOutcome value)? showingOutcome,
    TResult Function(GameGameOver value)? gameOver,
    TResult Function(GameLoadingSummary value)? loadingSummary,
    TResult Function(GameShowingSummary value)? showingSummary,
    TResult Function(GameError value)? error,
    required TResult orElse(),
  }) {
    if (showingOutcome != null) {
      return showingOutcome(this);
    }
    return orElse();
  }
}

abstract class GameShowingOutcome implements GameState {
  const factory GameShowingOutcome(
      {required final OutcomeModel outcome,
      required final int previousAge,
      required final int newAge,
      required final LifeStage previousLifeStage,
      required final LifeStage newLifeStage}) = _$GameShowingOutcomeImpl;

  OutcomeModel get outcome;
  int get previousAge;
  int get newAge;
  LifeStage get previousLifeStage;
  LifeStage get newLifeStage;
  @JsonKey(ignore: true)
  _$$GameShowingOutcomeImplCopyWith<_$GameShowingOutcomeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$GameGameOverImplCopyWith<$Res> {
  factory _$$GameGameOverImplCopyWith(
          _$GameGameOverImpl value, $Res Function(_$GameGameOverImpl) then) =
      __$$GameGameOverImplCopyWithImpl<$Res>;
  @useResult
  $Res call({PlayerModel player});

  $PlayerModelCopyWith<$Res> get player;
}

/// @nodoc
class __$$GameGameOverImplCopyWithImpl<$Res>
    extends _$GameStateCopyWithImpl<$Res, _$GameGameOverImpl>
    implements _$$GameGameOverImplCopyWith<$Res> {
  __$$GameGameOverImplCopyWithImpl(
      _$GameGameOverImpl _value, $Res Function(_$GameGameOverImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? player = null,
  }) {
    return _then(_$GameGameOverImpl(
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

class _$GameGameOverImpl implements GameGameOver {
  const _$GameGameOverImpl({required this.player});

  @override
  final PlayerModel player;

  @override
  String toString() {
    return 'GameState.gameOver(player: $player)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GameGameOverImpl &&
            (identical(other.player, player) || other.player == player));
  }

  @override
  int get hashCode => Object.hash(runtimeType, player);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$GameGameOverImplCopyWith<_$GameGameOverImpl> get copyWith =>
      __$$GameGameOverImplCopyWithImpl<_$GameGameOverImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() selectingDragon,
    required TResult Function(DragonType selectedType) creatingCharacter,
    required TResult Function() loadingTurn,
    required TResult Function(EventModel event) awaitingChoice,
    required TResult Function() resolvingChoice,
    required TResult Function(OutcomeModel outcome, int previousAge, int newAge,
            LifeStage previousLifeStage, LifeStage newLifeStage)
        showingOutcome,
    required TResult Function(PlayerModel player) gameOver,
    required TResult Function() loadingSummary,
    required TResult Function(PlayerModel player, String epitaphText)
        showingSummary,
    required TResult Function(String message) error,
  }) {
    return gameOver(player);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? selectingDragon,
    TResult? Function(DragonType selectedType)? creatingCharacter,
    TResult? Function()? loadingTurn,
    TResult? Function(EventModel event)? awaitingChoice,
    TResult? Function()? resolvingChoice,
    TResult? Function(OutcomeModel outcome, int previousAge, int newAge,
            LifeStage previousLifeStage, LifeStage newLifeStage)?
        showingOutcome,
    TResult? Function(PlayerModel player)? gameOver,
    TResult? Function()? loadingSummary,
    TResult? Function(PlayerModel player, String epitaphText)? showingSummary,
    TResult? Function(String message)? error,
  }) {
    return gameOver?.call(player);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? selectingDragon,
    TResult Function(DragonType selectedType)? creatingCharacter,
    TResult Function()? loadingTurn,
    TResult Function(EventModel event)? awaitingChoice,
    TResult Function()? resolvingChoice,
    TResult Function(OutcomeModel outcome, int previousAge, int newAge,
            LifeStage previousLifeStage, LifeStage newLifeStage)?
        showingOutcome,
    TResult Function(PlayerModel player)? gameOver,
    TResult Function()? loadingSummary,
    TResult Function(PlayerModel player, String epitaphText)? showingSummary,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (gameOver != null) {
      return gameOver(player);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GameInitial value) initial,
    required TResult Function(GameSelectingDragon value) selectingDragon,
    required TResult Function(GameCreatingCharacter value) creatingCharacter,
    required TResult Function(GameLoadingTurn value) loadingTurn,
    required TResult Function(GameAwaitingChoice value) awaitingChoice,
    required TResult Function(GameResolvingChoice value) resolvingChoice,
    required TResult Function(GameShowingOutcome value) showingOutcome,
    required TResult Function(GameGameOver value) gameOver,
    required TResult Function(GameLoadingSummary value) loadingSummary,
    required TResult Function(GameShowingSummary value) showingSummary,
    required TResult Function(GameError value) error,
  }) {
    return gameOver(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GameInitial value)? initial,
    TResult? Function(GameSelectingDragon value)? selectingDragon,
    TResult? Function(GameCreatingCharacter value)? creatingCharacter,
    TResult? Function(GameLoadingTurn value)? loadingTurn,
    TResult? Function(GameAwaitingChoice value)? awaitingChoice,
    TResult? Function(GameResolvingChoice value)? resolvingChoice,
    TResult? Function(GameShowingOutcome value)? showingOutcome,
    TResult? Function(GameGameOver value)? gameOver,
    TResult? Function(GameLoadingSummary value)? loadingSummary,
    TResult? Function(GameShowingSummary value)? showingSummary,
    TResult? Function(GameError value)? error,
  }) {
    return gameOver?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GameInitial value)? initial,
    TResult Function(GameSelectingDragon value)? selectingDragon,
    TResult Function(GameCreatingCharacter value)? creatingCharacter,
    TResult Function(GameLoadingTurn value)? loadingTurn,
    TResult Function(GameAwaitingChoice value)? awaitingChoice,
    TResult Function(GameResolvingChoice value)? resolvingChoice,
    TResult Function(GameShowingOutcome value)? showingOutcome,
    TResult Function(GameGameOver value)? gameOver,
    TResult Function(GameLoadingSummary value)? loadingSummary,
    TResult Function(GameShowingSummary value)? showingSummary,
    TResult Function(GameError value)? error,
    required TResult orElse(),
  }) {
    if (gameOver != null) {
      return gameOver(this);
    }
    return orElse();
  }
}

abstract class GameGameOver implements GameState {
  const factory GameGameOver({required final PlayerModel player}) =
      _$GameGameOverImpl;

  PlayerModel get player;
  @JsonKey(ignore: true)
  _$$GameGameOverImplCopyWith<_$GameGameOverImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$GameLoadingSummaryImplCopyWith<$Res> {
  factory _$$GameLoadingSummaryImplCopyWith(_$GameLoadingSummaryImpl value,
          $Res Function(_$GameLoadingSummaryImpl) then) =
      __$$GameLoadingSummaryImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$GameLoadingSummaryImplCopyWithImpl<$Res>
    extends _$GameStateCopyWithImpl<$Res, _$GameLoadingSummaryImpl>
    implements _$$GameLoadingSummaryImplCopyWith<$Res> {
  __$$GameLoadingSummaryImplCopyWithImpl(_$GameLoadingSummaryImpl _value,
      $Res Function(_$GameLoadingSummaryImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$GameLoadingSummaryImpl implements GameLoadingSummary {
  const _$GameLoadingSummaryImpl();

  @override
  String toString() {
    return 'GameState.loadingSummary()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$GameLoadingSummaryImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() selectingDragon,
    required TResult Function(DragonType selectedType) creatingCharacter,
    required TResult Function() loadingTurn,
    required TResult Function(EventModel event) awaitingChoice,
    required TResult Function() resolvingChoice,
    required TResult Function(OutcomeModel outcome, int previousAge, int newAge,
            LifeStage previousLifeStage, LifeStage newLifeStage)
        showingOutcome,
    required TResult Function(PlayerModel player) gameOver,
    required TResult Function() loadingSummary,
    required TResult Function(PlayerModel player, String epitaphText)
        showingSummary,
    required TResult Function(String message) error,
  }) {
    return loadingSummary();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? selectingDragon,
    TResult? Function(DragonType selectedType)? creatingCharacter,
    TResult? Function()? loadingTurn,
    TResult? Function(EventModel event)? awaitingChoice,
    TResult? Function()? resolvingChoice,
    TResult? Function(OutcomeModel outcome, int previousAge, int newAge,
            LifeStage previousLifeStage, LifeStage newLifeStage)?
        showingOutcome,
    TResult? Function(PlayerModel player)? gameOver,
    TResult? Function()? loadingSummary,
    TResult? Function(PlayerModel player, String epitaphText)? showingSummary,
    TResult? Function(String message)? error,
  }) {
    return loadingSummary?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? selectingDragon,
    TResult Function(DragonType selectedType)? creatingCharacter,
    TResult Function()? loadingTurn,
    TResult Function(EventModel event)? awaitingChoice,
    TResult Function()? resolvingChoice,
    TResult Function(OutcomeModel outcome, int previousAge, int newAge,
            LifeStage previousLifeStage, LifeStage newLifeStage)?
        showingOutcome,
    TResult Function(PlayerModel player)? gameOver,
    TResult Function()? loadingSummary,
    TResult Function(PlayerModel player, String epitaphText)? showingSummary,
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
    required TResult Function(GameInitial value) initial,
    required TResult Function(GameSelectingDragon value) selectingDragon,
    required TResult Function(GameCreatingCharacter value) creatingCharacter,
    required TResult Function(GameLoadingTurn value) loadingTurn,
    required TResult Function(GameAwaitingChoice value) awaitingChoice,
    required TResult Function(GameResolvingChoice value) resolvingChoice,
    required TResult Function(GameShowingOutcome value) showingOutcome,
    required TResult Function(GameGameOver value) gameOver,
    required TResult Function(GameLoadingSummary value) loadingSummary,
    required TResult Function(GameShowingSummary value) showingSummary,
    required TResult Function(GameError value) error,
  }) {
    return loadingSummary(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GameInitial value)? initial,
    TResult? Function(GameSelectingDragon value)? selectingDragon,
    TResult? Function(GameCreatingCharacter value)? creatingCharacter,
    TResult? Function(GameLoadingTurn value)? loadingTurn,
    TResult? Function(GameAwaitingChoice value)? awaitingChoice,
    TResult? Function(GameResolvingChoice value)? resolvingChoice,
    TResult? Function(GameShowingOutcome value)? showingOutcome,
    TResult? Function(GameGameOver value)? gameOver,
    TResult? Function(GameLoadingSummary value)? loadingSummary,
    TResult? Function(GameShowingSummary value)? showingSummary,
    TResult? Function(GameError value)? error,
  }) {
    return loadingSummary?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GameInitial value)? initial,
    TResult Function(GameSelectingDragon value)? selectingDragon,
    TResult Function(GameCreatingCharacter value)? creatingCharacter,
    TResult Function(GameLoadingTurn value)? loadingTurn,
    TResult Function(GameAwaitingChoice value)? awaitingChoice,
    TResult Function(GameResolvingChoice value)? resolvingChoice,
    TResult Function(GameShowingOutcome value)? showingOutcome,
    TResult Function(GameGameOver value)? gameOver,
    TResult Function(GameLoadingSummary value)? loadingSummary,
    TResult Function(GameShowingSummary value)? showingSummary,
    TResult Function(GameError value)? error,
    required TResult orElse(),
  }) {
    if (loadingSummary != null) {
      return loadingSummary(this);
    }
    return orElse();
  }
}

abstract class GameLoadingSummary implements GameState {
  const factory GameLoadingSummary() = _$GameLoadingSummaryImpl;
}

/// @nodoc
abstract class _$$GameShowingSummaryImplCopyWith<$Res> {
  factory _$$GameShowingSummaryImplCopyWith(_$GameShowingSummaryImpl value,
          $Res Function(_$GameShowingSummaryImpl) then) =
      __$$GameShowingSummaryImplCopyWithImpl<$Res>;
  @useResult
  $Res call({PlayerModel player, String epitaphText});

  $PlayerModelCopyWith<$Res> get player;
}

/// @nodoc
class __$$GameShowingSummaryImplCopyWithImpl<$Res>
    extends _$GameStateCopyWithImpl<$Res, _$GameShowingSummaryImpl>
    implements _$$GameShowingSummaryImplCopyWith<$Res> {
  __$$GameShowingSummaryImplCopyWithImpl(_$GameShowingSummaryImpl _value,
      $Res Function(_$GameShowingSummaryImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? player = null,
    Object? epitaphText = null,
  }) {
    return _then(_$GameShowingSummaryImpl(
      player: null == player
          ? _value.player
          : player // ignore: cast_nullable_to_non_nullable
              as PlayerModel,
      epitaphText: null == epitaphText
          ? _value.epitaphText
          : epitaphText // ignore: cast_nullable_to_non_nullable
              as String,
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

class _$GameShowingSummaryImpl implements GameShowingSummary {
  const _$GameShowingSummaryImpl(
      {required this.player, required this.epitaphText});

  @override
  final PlayerModel player;
  @override
  final String epitaphText;

  @override
  String toString() {
    return 'GameState.showingSummary(player: $player, epitaphText: $epitaphText)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GameShowingSummaryImpl &&
            (identical(other.player, player) || other.player == player) &&
            (identical(other.epitaphText, epitaphText) ||
                other.epitaphText == epitaphText));
  }

  @override
  int get hashCode => Object.hash(runtimeType, player, epitaphText);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$GameShowingSummaryImplCopyWith<_$GameShowingSummaryImpl> get copyWith =>
      __$$GameShowingSummaryImplCopyWithImpl<_$GameShowingSummaryImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() selectingDragon,
    required TResult Function(DragonType selectedType) creatingCharacter,
    required TResult Function() loadingTurn,
    required TResult Function(EventModel event) awaitingChoice,
    required TResult Function() resolvingChoice,
    required TResult Function(OutcomeModel outcome, int previousAge, int newAge,
            LifeStage previousLifeStage, LifeStage newLifeStage)
        showingOutcome,
    required TResult Function(PlayerModel player) gameOver,
    required TResult Function() loadingSummary,
    required TResult Function(PlayerModel player, String epitaphText)
        showingSummary,
    required TResult Function(String message) error,
  }) {
    return showingSummary(player, epitaphText);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? selectingDragon,
    TResult? Function(DragonType selectedType)? creatingCharacter,
    TResult? Function()? loadingTurn,
    TResult? Function(EventModel event)? awaitingChoice,
    TResult? Function()? resolvingChoice,
    TResult? Function(OutcomeModel outcome, int previousAge, int newAge,
            LifeStage previousLifeStage, LifeStage newLifeStage)?
        showingOutcome,
    TResult? Function(PlayerModel player)? gameOver,
    TResult? Function()? loadingSummary,
    TResult? Function(PlayerModel player, String epitaphText)? showingSummary,
    TResult? Function(String message)? error,
  }) {
    return showingSummary?.call(player, epitaphText);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? selectingDragon,
    TResult Function(DragonType selectedType)? creatingCharacter,
    TResult Function()? loadingTurn,
    TResult Function(EventModel event)? awaitingChoice,
    TResult Function()? resolvingChoice,
    TResult Function(OutcomeModel outcome, int previousAge, int newAge,
            LifeStage previousLifeStage, LifeStage newLifeStage)?
        showingOutcome,
    TResult Function(PlayerModel player)? gameOver,
    TResult Function()? loadingSummary,
    TResult Function(PlayerModel player, String epitaphText)? showingSummary,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (showingSummary != null) {
      return showingSummary(player, epitaphText);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GameInitial value) initial,
    required TResult Function(GameSelectingDragon value) selectingDragon,
    required TResult Function(GameCreatingCharacter value) creatingCharacter,
    required TResult Function(GameLoadingTurn value) loadingTurn,
    required TResult Function(GameAwaitingChoice value) awaitingChoice,
    required TResult Function(GameResolvingChoice value) resolvingChoice,
    required TResult Function(GameShowingOutcome value) showingOutcome,
    required TResult Function(GameGameOver value) gameOver,
    required TResult Function(GameLoadingSummary value) loadingSummary,
    required TResult Function(GameShowingSummary value) showingSummary,
    required TResult Function(GameError value) error,
  }) {
    return showingSummary(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GameInitial value)? initial,
    TResult? Function(GameSelectingDragon value)? selectingDragon,
    TResult? Function(GameCreatingCharacter value)? creatingCharacter,
    TResult? Function(GameLoadingTurn value)? loadingTurn,
    TResult? Function(GameAwaitingChoice value)? awaitingChoice,
    TResult? Function(GameResolvingChoice value)? resolvingChoice,
    TResult? Function(GameShowingOutcome value)? showingOutcome,
    TResult? Function(GameGameOver value)? gameOver,
    TResult? Function(GameLoadingSummary value)? loadingSummary,
    TResult? Function(GameShowingSummary value)? showingSummary,
    TResult? Function(GameError value)? error,
  }) {
    return showingSummary?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GameInitial value)? initial,
    TResult Function(GameSelectingDragon value)? selectingDragon,
    TResult Function(GameCreatingCharacter value)? creatingCharacter,
    TResult Function(GameLoadingTurn value)? loadingTurn,
    TResult Function(GameAwaitingChoice value)? awaitingChoice,
    TResult Function(GameResolvingChoice value)? resolvingChoice,
    TResult Function(GameShowingOutcome value)? showingOutcome,
    TResult Function(GameGameOver value)? gameOver,
    TResult Function(GameLoadingSummary value)? loadingSummary,
    TResult Function(GameShowingSummary value)? showingSummary,
    TResult Function(GameError value)? error,
    required TResult orElse(),
  }) {
    if (showingSummary != null) {
      return showingSummary(this);
    }
    return orElse();
  }
}

abstract class GameShowingSummary implements GameState {
  const factory GameShowingSummary(
      {required final PlayerModel player,
      required final String epitaphText}) = _$GameShowingSummaryImpl;

  PlayerModel get player;
  String get epitaphText;
  @JsonKey(ignore: true)
  _$$GameShowingSummaryImplCopyWith<_$GameShowingSummaryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$GameErrorImplCopyWith<$Res> {
  factory _$$GameErrorImplCopyWith(
          _$GameErrorImpl value, $Res Function(_$GameErrorImpl) then) =
      __$$GameErrorImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String message});
}

/// @nodoc
class __$$GameErrorImplCopyWithImpl<$Res>
    extends _$GameStateCopyWithImpl<$Res, _$GameErrorImpl>
    implements _$$GameErrorImplCopyWith<$Res> {
  __$$GameErrorImplCopyWithImpl(
      _$GameErrorImpl _value, $Res Function(_$GameErrorImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
  }) {
    return _then(_$GameErrorImpl(
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$GameErrorImpl implements GameError {
  const _$GameErrorImpl({required this.message});

  @override
  final String message;

  @override
  String toString() {
    return 'GameState.error(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GameErrorImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$GameErrorImplCopyWith<_$GameErrorImpl> get copyWith =>
      __$$GameErrorImplCopyWithImpl<_$GameErrorImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() selectingDragon,
    required TResult Function(DragonType selectedType) creatingCharacter,
    required TResult Function() loadingTurn,
    required TResult Function(EventModel event) awaitingChoice,
    required TResult Function() resolvingChoice,
    required TResult Function(OutcomeModel outcome, int previousAge, int newAge,
            LifeStage previousLifeStage, LifeStage newLifeStage)
        showingOutcome,
    required TResult Function(PlayerModel player) gameOver,
    required TResult Function() loadingSummary,
    required TResult Function(PlayerModel player, String epitaphText)
        showingSummary,
    required TResult Function(String message) error,
  }) {
    return error(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? selectingDragon,
    TResult? Function(DragonType selectedType)? creatingCharacter,
    TResult? Function()? loadingTurn,
    TResult? Function(EventModel event)? awaitingChoice,
    TResult? Function()? resolvingChoice,
    TResult? Function(OutcomeModel outcome, int previousAge, int newAge,
            LifeStage previousLifeStage, LifeStage newLifeStage)?
        showingOutcome,
    TResult? Function(PlayerModel player)? gameOver,
    TResult? Function()? loadingSummary,
    TResult? Function(PlayerModel player, String epitaphText)? showingSummary,
    TResult? Function(String message)? error,
  }) {
    return error?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? selectingDragon,
    TResult Function(DragonType selectedType)? creatingCharacter,
    TResult Function()? loadingTurn,
    TResult Function(EventModel event)? awaitingChoice,
    TResult Function()? resolvingChoice,
    TResult Function(OutcomeModel outcome, int previousAge, int newAge,
            LifeStage previousLifeStage, LifeStage newLifeStage)?
        showingOutcome,
    TResult Function(PlayerModel player)? gameOver,
    TResult Function()? loadingSummary,
    TResult Function(PlayerModel player, String epitaphText)? showingSummary,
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
    required TResult Function(GameInitial value) initial,
    required TResult Function(GameSelectingDragon value) selectingDragon,
    required TResult Function(GameCreatingCharacter value) creatingCharacter,
    required TResult Function(GameLoadingTurn value) loadingTurn,
    required TResult Function(GameAwaitingChoice value) awaitingChoice,
    required TResult Function(GameResolvingChoice value) resolvingChoice,
    required TResult Function(GameShowingOutcome value) showingOutcome,
    required TResult Function(GameGameOver value) gameOver,
    required TResult Function(GameLoadingSummary value) loadingSummary,
    required TResult Function(GameShowingSummary value) showingSummary,
    required TResult Function(GameError value) error,
  }) {
    return error(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GameInitial value)? initial,
    TResult? Function(GameSelectingDragon value)? selectingDragon,
    TResult? Function(GameCreatingCharacter value)? creatingCharacter,
    TResult? Function(GameLoadingTurn value)? loadingTurn,
    TResult? Function(GameAwaitingChoice value)? awaitingChoice,
    TResult? Function(GameResolvingChoice value)? resolvingChoice,
    TResult? Function(GameShowingOutcome value)? showingOutcome,
    TResult? Function(GameGameOver value)? gameOver,
    TResult? Function(GameLoadingSummary value)? loadingSummary,
    TResult? Function(GameShowingSummary value)? showingSummary,
    TResult? Function(GameError value)? error,
  }) {
    return error?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GameInitial value)? initial,
    TResult Function(GameSelectingDragon value)? selectingDragon,
    TResult Function(GameCreatingCharacter value)? creatingCharacter,
    TResult Function(GameLoadingTurn value)? loadingTurn,
    TResult Function(GameAwaitingChoice value)? awaitingChoice,
    TResult Function(GameResolvingChoice value)? resolvingChoice,
    TResult Function(GameShowingOutcome value)? showingOutcome,
    TResult Function(GameGameOver value)? gameOver,
    TResult Function(GameLoadingSummary value)? loadingSummary,
    TResult Function(GameShowingSummary value)? showingSummary,
    TResult Function(GameError value)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this);
    }
    return orElse();
  }
}

abstract class GameError implements GameState {
  const factory GameError({required final String message}) = _$GameErrorImpl;

  String get message;
  @JsonKey(ignore: true)
  _$$GameErrorImplCopyWith<_$GameErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

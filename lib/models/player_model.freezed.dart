// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'player_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PlayerModel _$PlayerModelFromJson(Map<String, dynamic> json) {
  return _PlayerModel.fromJson(json);
}

/// @nodoc
mixin _$PlayerModel {
  @HiveField(0)
  String get name => throw _privateConstructorUsedError;
  @HiveField(1)
  DragonType get dragonType => throw _privateConstructorUsedError;
  @HiveField(2)
  Era get era => throw _privateConstructorUsedError;
  @HiveField(3)
  int get age => throw _privateConstructorUsedError;
  @HiveField(4)
  LifeStage get lifeStage => throw _privateConstructorUsedError;
  @HiveField(5)
  int get strength => throw _privateConstructorUsedError;
  @HiveField(6)
  int get stealth => throw _privateConstructorUsedError;
  @HiveField(7)
  int get wisdom => throw _privateConstructorUsedError;
  @HiveField(8)
  int get fear => throw _privateConstructorUsedError;
  @HiveField(9)
  int get hoard => throw _privateConstructorUsedError;
  @HiveField(10)
  int get turnCount => throw _privateConstructorUsedError;
  @HiveField(11)
  bool get isAlive => throw _privateConstructorUsedError;
  @HiveField(12)
  String? get causeOfDeath => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PlayerModelCopyWith<PlayerModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PlayerModelCopyWith<$Res> {
  factory $PlayerModelCopyWith(
          PlayerModel value, $Res Function(PlayerModel) then) =
      _$PlayerModelCopyWithImpl<$Res, PlayerModel>;
  @useResult
  $Res call(
      {@HiveField(0) String name,
      @HiveField(1) DragonType dragonType,
      @HiveField(2) Era era,
      @HiveField(3) int age,
      @HiveField(4) LifeStage lifeStage,
      @HiveField(5) int strength,
      @HiveField(6) int stealth,
      @HiveField(7) int wisdom,
      @HiveField(8) int fear,
      @HiveField(9) int hoard,
      @HiveField(10) int turnCount,
      @HiveField(11) bool isAlive,
      @HiveField(12) String? causeOfDeath});
}

/// @nodoc
class _$PlayerModelCopyWithImpl<$Res, $Val extends PlayerModel>
    implements $PlayerModelCopyWith<$Res> {
  _$PlayerModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? dragonType = null,
    Object? era = null,
    Object? age = null,
    Object? lifeStage = null,
    Object? strength = null,
    Object? stealth = null,
    Object? wisdom = null,
    Object? fear = null,
    Object? hoard = null,
    Object? turnCount = null,
    Object? isAlive = null,
    Object? causeOfDeath = freezed,
  }) {
    return _then(_value.copyWith(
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
      age: null == age
          ? _value.age
          : age // ignore: cast_nullable_to_non_nullable
              as int,
      lifeStage: null == lifeStage
          ? _value.lifeStage
          : lifeStage // ignore: cast_nullable_to_non_nullable
              as LifeStage,
      strength: null == strength
          ? _value.strength
          : strength // ignore: cast_nullable_to_non_nullable
              as int,
      stealth: null == stealth
          ? _value.stealth
          : stealth // ignore: cast_nullable_to_non_nullable
              as int,
      wisdom: null == wisdom
          ? _value.wisdom
          : wisdom // ignore: cast_nullable_to_non_nullable
              as int,
      fear: null == fear
          ? _value.fear
          : fear // ignore: cast_nullable_to_non_nullable
              as int,
      hoard: null == hoard
          ? _value.hoard
          : hoard // ignore: cast_nullable_to_non_nullable
              as int,
      turnCount: null == turnCount
          ? _value.turnCount
          : turnCount // ignore: cast_nullable_to_non_nullable
              as int,
      isAlive: null == isAlive
          ? _value.isAlive
          : isAlive // ignore: cast_nullable_to_non_nullable
              as bool,
      causeOfDeath: freezed == causeOfDeath
          ? _value.causeOfDeath
          : causeOfDeath // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PlayerModelImplCopyWith<$Res>
    implements $PlayerModelCopyWith<$Res> {
  factory _$$PlayerModelImplCopyWith(
          _$PlayerModelImpl value, $Res Function(_$PlayerModelImpl) then) =
      __$$PlayerModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) String name,
      @HiveField(1) DragonType dragonType,
      @HiveField(2) Era era,
      @HiveField(3) int age,
      @HiveField(4) LifeStage lifeStage,
      @HiveField(5) int strength,
      @HiveField(6) int stealth,
      @HiveField(7) int wisdom,
      @HiveField(8) int fear,
      @HiveField(9) int hoard,
      @HiveField(10) int turnCount,
      @HiveField(11) bool isAlive,
      @HiveField(12) String? causeOfDeath});
}

/// @nodoc
class __$$PlayerModelImplCopyWithImpl<$Res>
    extends _$PlayerModelCopyWithImpl<$Res, _$PlayerModelImpl>
    implements _$$PlayerModelImplCopyWith<$Res> {
  __$$PlayerModelImplCopyWithImpl(
      _$PlayerModelImpl _value, $Res Function(_$PlayerModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? dragonType = null,
    Object? era = null,
    Object? age = null,
    Object? lifeStage = null,
    Object? strength = null,
    Object? stealth = null,
    Object? wisdom = null,
    Object? fear = null,
    Object? hoard = null,
    Object? turnCount = null,
    Object? isAlive = null,
    Object? causeOfDeath = freezed,
  }) {
    return _then(_$PlayerModelImpl(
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
      age: null == age
          ? _value.age
          : age // ignore: cast_nullable_to_non_nullable
              as int,
      lifeStage: null == lifeStage
          ? _value.lifeStage
          : lifeStage // ignore: cast_nullable_to_non_nullable
              as LifeStage,
      strength: null == strength
          ? _value.strength
          : strength // ignore: cast_nullable_to_non_nullable
              as int,
      stealth: null == stealth
          ? _value.stealth
          : stealth // ignore: cast_nullable_to_non_nullable
              as int,
      wisdom: null == wisdom
          ? _value.wisdom
          : wisdom // ignore: cast_nullable_to_non_nullable
              as int,
      fear: null == fear
          ? _value.fear
          : fear // ignore: cast_nullable_to_non_nullable
              as int,
      hoard: null == hoard
          ? _value.hoard
          : hoard // ignore: cast_nullable_to_non_nullable
              as int,
      turnCount: null == turnCount
          ? _value.turnCount
          : turnCount // ignore: cast_nullable_to_non_nullable
              as int,
      isAlive: null == isAlive
          ? _value.isAlive
          : isAlive // ignore: cast_nullable_to_non_nullable
              as bool,
      causeOfDeath: freezed == causeOfDeath
          ? _value.causeOfDeath
          : causeOfDeath // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
@HiveType(typeId: 0, adapterName: 'PlayerModelAdapter')
class _$PlayerModelImpl extends _PlayerModel {
  const _$PlayerModelImpl(
      {@HiveField(0) required this.name,
      @HiveField(1) required this.dragonType,
      @HiveField(2) required this.era,
      @HiveField(3) required this.age,
      @HiveField(4) required this.lifeStage,
      @HiveField(5) required this.strength,
      @HiveField(6) required this.stealth,
      @HiveField(7) required this.wisdom,
      @HiveField(8) required this.fear,
      @HiveField(9) required this.hoard,
      @HiveField(10) required this.turnCount,
      @HiveField(11) required this.isAlive,
      @HiveField(12) this.causeOfDeath})
      : super._();

  factory _$PlayerModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PlayerModelImplFromJson(json);

  @override
  @HiveField(0)
  final String name;
  @override
  @HiveField(1)
  final DragonType dragonType;
  @override
  @HiveField(2)
  final Era era;
  @override
  @HiveField(3)
  final int age;
  @override
  @HiveField(4)
  final LifeStage lifeStage;
  @override
  @HiveField(5)
  final int strength;
  @override
  @HiveField(6)
  final int stealth;
  @override
  @HiveField(7)
  final int wisdom;
  @override
  @HiveField(8)
  final int fear;
  @override
  @HiveField(9)
  final int hoard;
  @override
  @HiveField(10)
  final int turnCount;
  @override
  @HiveField(11)
  final bool isAlive;
  @override
  @HiveField(12)
  final String? causeOfDeath;

  @override
  String toString() {
    return 'PlayerModel(name: $name, dragonType: $dragonType, era: $era, age: $age, lifeStage: $lifeStage, strength: $strength, stealth: $stealth, wisdom: $wisdom, fear: $fear, hoard: $hoard, turnCount: $turnCount, isAlive: $isAlive, causeOfDeath: $causeOfDeath)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PlayerModelImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.dragonType, dragonType) ||
                other.dragonType == dragonType) &&
            (identical(other.era, era) || other.era == era) &&
            (identical(other.age, age) || other.age == age) &&
            (identical(other.lifeStage, lifeStage) ||
                other.lifeStage == lifeStage) &&
            (identical(other.strength, strength) ||
                other.strength == strength) &&
            (identical(other.stealth, stealth) || other.stealth == stealth) &&
            (identical(other.wisdom, wisdom) || other.wisdom == wisdom) &&
            (identical(other.fear, fear) || other.fear == fear) &&
            (identical(other.hoard, hoard) || other.hoard == hoard) &&
            (identical(other.turnCount, turnCount) ||
                other.turnCount == turnCount) &&
            (identical(other.isAlive, isAlive) || other.isAlive == isAlive) &&
            (identical(other.causeOfDeath, causeOfDeath) ||
                other.causeOfDeath == causeOfDeath));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      name,
      dragonType,
      era,
      age,
      lifeStage,
      strength,
      stealth,
      wisdom,
      fear,
      hoard,
      turnCount,
      isAlive,
      causeOfDeath);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PlayerModelImplCopyWith<_$PlayerModelImpl> get copyWith =>
      __$$PlayerModelImplCopyWithImpl<_$PlayerModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PlayerModelImplToJson(
      this,
    );
  }
}

abstract class _PlayerModel extends PlayerModel {
  const factory _PlayerModel(
      {@HiveField(0) required final String name,
      @HiveField(1) required final DragonType dragonType,
      @HiveField(2) required final Era era,
      @HiveField(3) required final int age,
      @HiveField(4) required final LifeStage lifeStage,
      @HiveField(5) required final int strength,
      @HiveField(6) required final int stealth,
      @HiveField(7) required final int wisdom,
      @HiveField(8) required final int fear,
      @HiveField(9) required final int hoard,
      @HiveField(10) required final int turnCount,
      @HiveField(11) required final bool isAlive,
      @HiveField(12) final String? causeOfDeath}) = _$PlayerModelImpl;
  const _PlayerModel._() : super._();

  factory _PlayerModel.fromJson(Map<String, dynamic> json) =
      _$PlayerModelImpl.fromJson;

  @override
  @HiveField(0)
  String get name;
  @override
  @HiveField(1)
  DragonType get dragonType;
  @override
  @HiveField(2)
  Era get era;
  @override
  @HiveField(3)
  int get age;
  @override
  @HiveField(4)
  LifeStage get lifeStage;
  @override
  @HiveField(5)
  int get strength;
  @override
  @HiveField(6)
  int get stealth;
  @override
  @HiveField(7)
  int get wisdom;
  @override
  @HiveField(8)
  int get fear;
  @override
  @HiveField(9)
  int get hoard;
  @override
  @HiveField(10)
  int get turnCount;
  @override
  @HiveField(11)
  bool get isAlive;
  @override
  @HiveField(12)
  String? get causeOfDeath;
  @override
  @JsonKey(ignore: true)
  _$$PlayerModelImplCopyWith<_$PlayerModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'choice_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ChoiceModel _$ChoiceModelFromJson(Map<String, dynamic> json) {
  return _ChoiceModel.fromJson(json);
}

/// @nodoc
mixin _$ChoiceModel {
  String get id => throw _privateConstructorUsedError;
  String get text => throw _privateConstructorUsedError;
  @JsonKey(readValue: _readStrength)
  int get strengthChange => throw _privateConstructorUsedError;
  @JsonKey(readValue: _readStealth)
  int get stealthChange => throw _privateConstructorUsedError;
  @JsonKey(readValue: _readWisdom)
  int get wisdomChange => throw _privateConstructorUsedError;
  @JsonKey(readValue: _readFear)
  int get fearChange => throw _privateConstructorUsedError;
  @JsonKey(readValue: _readHoard)
  int get hoardChange => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ChoiceModelCopyWith<ChoiceModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ChoiceModelCopyWith<$Res> {
  factory $ChoiceModelCopyWith(
          ChoiceModel value, $Res Function(ChoiceModel) then) =
      _$ChoiceModelCopyWithImpl<$Res, ChoiceModel>;
  @useResult
  $Res call(
      {String id,
      String text,
      @JsonKey(readValue: _readStrength) int strengthChange,
      @JsonKey(readValue: _readStealth) int stealthChange,
      @JsonKey(readValue: _readWisdom) int wisdomChange,
      @JsonKey(readValue: _readFear) int fearChange,
      @JsonKey(readValue: _readHoard) int hoardChange});
}

/// @nodoc
class _$ChoiceModelCopyWithImpl<$Res, $Val extends ChoiceModel>
    implements $ChoiceModelCopyWith<$Res> {
  _$ChoiceModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? text = null,
    Object? strengthChange = null,
    Object? stealthChange = null,
    Object? wisdomChange = null,
    Object? fearChange = null,
    Object? hoardChange = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      text: null == text
          ? _value.text
          : text // ignore: cast_nullable_to_non_nullable
              as String,
      strengthChange: null == strengthChange
          ? _value.strengthChange
          : strengthChange // ignore: cast_nullable_to_non_nullable
              as int,
      stealthChange: null == stealthChange
          ? _value.stealthChange
          : stealthChange // ignore: cast_nullable_to_non_nullable
              as int,
      wisdomChange: null == wisdomChange
          ? _value.wisdomChange
          : wisdomChange // ignore: cast_nullable_to_non_nullable
              as int,
      fearChange: null == fearChange
          ? _value.fearChange
          : fearChange // ignore: cast_nullable_to_non_nullable
              as int,
      hoardChange: null == hoardChange
          ? _value.hoardChange
          : hoardChange // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ChoiceModelImplCopyWith<$Res>
    implements $ChoiceModelCopyWith<$Res> {
  factory _$$ChoiceModelImplCopyWith(
          _$ChoiceModelImpl value, $Res Function(_$ChoiceModelImpl) then) =
      __$$ChoiceModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String text,
      @JsonKey(readValue: _readStrength) int strengthChange,
      @JsonKey(readValue: _readStealth) int stealthChange,
      @JsonKey(readValue: _readWisdom) int wisdomChange,
      @JsonKey(readValue: _readFear) int fearChange,
      @JsonKey(readValue: _readHoard) int hoardChange});
}

/// @nodoc
class __$$ChoiceModelImplCopyWithImpl<$Res>
    extends _$ChoiceModelCopyWithImpl<$Res, _$ChoiceModelImpl>
    implements _$$ChoiceModelImplCopyWith<$Res> {
  __$$ChoiceModelImplCopyWithImpl(
      _$ChoiceModelImpl _value, $Res Function(_$ChoiceModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? text = null,
    Object? strengthChange = null,
    Object? stealthChange = null,
    Object? wisdomChange = null,
    Object? fearChange = null,
    Object? hoardChange = null,
  }) {
    return _then(_$ChoiceModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      text: null == text
          ? _value.text
          : text // ignore: cast_nullable_to_non_nullable
              as String,
      strengthChange: null == strengthChange
          ? _value.strengthChange
          : strengthChange // ignore: cast_nullable_to_non_nullable
              as int,
      stealthChange: null == stealthChange
          ? _value.stealthChange
          : stealthChange // ignore: cast_nullable_to_non_nullable
              as int,
      wisdomChange: null == wisdomChange
          ? _value.wisdomChange
          : wisdomChange // ignore: cast_nullable_to_non_nullable
              as int,
      fearChange: null == fearChange
          ? _value.fearChange
          : fearChange // ignore: cast_nullable_to_non_nullable
              as int,
      hoardChange: null == hoardChange
          ? _value.hoardChange
          : hoardChange // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ChoiceModelImpl implements _ChoiceModel {
  const _$ChoiceModelImpl(
      {required this.id,
      required this.text,
      @JsonKey(readValue: _readStrength) required this.strengthChange,
      @JsonKey(readValue: _readStealth) required this.stealthChange,
      @JsonKey(readValue: _readWisdom) required this.wisdomChange,
      @JsonKey(readValue: _readFear) required this.fearChange,
      @JsonKey(readValue: _readHoard) required this.hoardChange});

  factory _$ChoiceModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ChoiceModelImplFromJson(json);

  @override
  final String id;
  @override
  final String text;
  @override
  @JsonKey(readValue: _readStrength)
  final int strengthChange;
  @override
  @JsonKey(readValue: _readStealth)
  final int stealthChange;
  @override
  @JsonKey(readValue: _readWisdom)
  final int wisdomChange;
  @override
  @JsonKey(readValue: _readFear)
  final int fearChange;
  @override
  @JsonKey(readValue: _readHoard)
  final int hoardChange;

  @override
  String toString() {
    return 'ChoiceModel(id: $id, text: $text, strengthChange: $strengthChange, stealthChange: $stealthChange, wisdomChange: $wisdomChange, fearChange: $fearChange, hoardChange: $hoardChange)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ChoiceModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.text, text) || other.text == text) &&
            (identical(other.strengthChange, strengthChange) ||
                other.strengthChange == strengthChange) &&
            (identical(other.stealthChange, stealthChange) ||
                other.stealthChange == stealthChange) &&
            (identical(other.wisdomChange, wisdomChange) ||
                other.wisdomChange == wisdomChange) &&
            (identical(other.fearChange, fearChange) ||
                other.fearChange == fearChange) &&
            (identical(other.hoardChange, hoardChange) ||
                other.hoardChange == hoardChange));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, text, strengthChange,
      stealthChange, wisdomChange, fearChange, hoardChange);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ChoiceModelImplCopyWith<_$ChoiceModelImpl> get copyWith =>
      __$$ChoiceModelImplCopyWithImpl<_$ChoiceModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ChoiceModelImplToJson(
      this,
    );
  }
}

abstract class _ChoiceModel implements ChoiceModel {
  const factory _ChoiceModel(
          {required final String id,
          required final String text,
          @JsonKey(readValue: _readStrength) required final int strengthChange,
          @JsonKey(readValue: _readStealth) required final int stealthChange,
          @JsonKey(readValue: _readWisdom) required final int wisdomChange,
          @JsonKey(readValue: _readFear) required final int fearChange,
          @JsonKey(readValue: _readHoard) required final int hoardChange}) =
      _$ChoiceModelImpl;

  factory _ChoiceModel.fromJson(Map<String, dynamic> json) =
      _$ChoiceModelImpl.fromJson;

  @override
  String get id;
  @override
  String get text;
  @override
  @JsonKey(readValue: _readStrength)
  int get strengthChange;
  @override
  @JsonKey(readValue: _readStealth)
  int get stealthChange;
  @override
  @JsonKey(readValue: _readWisdom)
  int get wisdomChange;
  @override
  @JsonKey(readValue: _readFear)
  int get fearChange;
  @override
  @JsonKey(readValue: _readHoard)
  int get hoardChange;
  @override
  @JsonKey(ignore: true)
  _$$ChoiceModelImplCopyWith<_$ChoiceModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

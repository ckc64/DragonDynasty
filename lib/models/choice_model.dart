import 'package:freezed_annotation/freezed_annotation.dart';

part 'choice_model.freezed.dart';
part 'choice_model.g.dart';

Object? _readStrength(Map json, String key) =>
    (json['statChanges'] as Map?)?['strength'] ?? 0;
Object? _readStealth(Map json, String key) =>
    (json['statChanges'] as Map?)?['stealth'] ?? 0;
Object? _readWisdom(Map json, String key) =>
    (json['statChanges'] as Map?)?['wisdom'] ?? 0;
Object? _readFear(Map json, String key) =>
    (json['statChanges'] as Map?)?['fear'] ?? 0;
Object? _readHoard(Map json, String key) =>
    (json['statChanges'] as Map?)?['hoard'] ?? 0;

@freezed
class ChoiceModel with _$ChoiceModel {
  const factory ChoiceModel({
    required String id,
    required String text,
    @JsonKey(readValue: _readStrength) required int strengthChange,
    @JsonKey(readValue: _readStealth) required int stealthChange,
    @JsonKey(readValue: _readWisdom) required int wisdomChange,
    @JsonKey(readValue: _readFear) required int fearChange,
    @JsonKey(readValue: _readHoard) required int hoardChange,
  }) = _ChoiceModel;

  factory ChoiceModel.fromJson(Map<String, dynamic> json) =>
      _$ChoiceModelFromJson(json);
}

import 'package:freezed_annotation/freezed_annotation.dart';

import '../core/enums/scene_tile.dart';

part 'outcome_model.freezed.dart';
part 'outcome_model.g.dart';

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
class OutcomeModel with _$OutcomeModel {
  const factory OutcomeModel({
    required String narrativeText,
    required SceneTile scene,
    @JsonKey(readValue: _readStrength) required int strengthChange,
    @JsonKey(readValue: _readStealth) required int stealthChange,
    @JsonKey(readValue: _readWisdom) required int wisdomChange,
    @JsonKey(readValue: _readFear) required int fearChange,
    @JsonKey(readValue: _readHoard) required int hoardChange,
    String? causeOfDeath,
  }) = _OutcomeModel;

  factory OutcomeModel.fromJson(Map<String, dynamic> json) =>
      _$OutcomeModelFromJson(json);
}

import 'package:freezed_annotation/freezed_annotation.dart';

import '../core/enums/scene_tile.dart';
import 'choice_model.dart';

part 'event_model.freezed.dart';
part 'event_model.g.dart';

@freezed
class EventModel with _$EventModel {
  const factory EventModel({
    required String title,
    required String description,
    required SceneTile scene,
    required List<ChoiceModel> choices,
  }) = _EventModel;

  factory EventModel.fromJson(Map<String, dynamic> json) =>
      _$EventModelFromJson(json);
}

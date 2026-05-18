// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'choice_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ChoiceModelImpl _$$ChoiceModelImplFromJson(Map<String, dynamic> json) =>
    _$ChoiceModelImpl(
      id: json['id'] as String,
      text: json['text'] as String,
      strengthChange: (_readStrength(json, 'strengthChange') as num).toInt(),
      stealthChange: (_readStealth(json, 'stealthChange') as num).toInt(),
      wisdomChange: (_readWisdom(json, 'wisdomChange') as num).toInt(),
      fearChange: (_readFear(json, 'fearChange') as num).toInt(),
      hoardChange: (_readHoard(json, 'hoardChange') as num).toInt(),
    );

Map<String, dynamic> _$$ChoiceModelImplToJson(_$ChoiceModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'text': instance.text,
      'strengthChange': instance.strengthChange,
      'stealthChange': instance.stealthChange,
      'wisdomChange': instance.wisdomChange,
      'fearChange': instance.fearChange,
      'hoardChange': instance.hoardChange,
    };

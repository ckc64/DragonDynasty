// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'event_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$EventModelImpl _$$EventModelImplFromJson(Map<String, dynamic> json) =>
    _$EventModelImpl(
      title: json['title'] as String,
      description: json['description'] as String,
      scene: $enumDecode(_$SceneTileEnumMap, json['scene']),
      choices: (json['choices'] as List<dynamic>)
          .map((e) => ChoiceModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$EventModelImplToJson(_$EventModelImpl instance) =>
    <String, dynamic>{
      'title': instance.title,
      'description': instance.description,
      'scene': _$SceneTileEnumMap[instance.scene]!,
      'choices': instance.choices,
    };

const _$SceneTileEnumMap = {
  SceneTile.eggHatching: 'egg_hatching',
  SceneTile.firstFlame: 'first_flame',
  SceneTile.hatchlingHidden: 'hatchling_hidden',
  SceneTile.firstFlight: 'first_flight',
  SceneTile.knightsAtGate: 'knights_at_gate',
  SceneTile.siegeBattle: 'siege_battle',
  SceneTile.rivalDragon: 'rival_dragon',
  SceneTile.hunterAmbush: 'hunter_ambush',
  SceneTile.militaryStrike: 'military_strike',
  SceneTile.treasurePile: 'treasure_pile',
  SceneTile.emptyHoard: 'empty_hoard',
  SceneTile.magicalArtifact: 'magical_artifact',
  SceneTile.villageMeeting: 'village_meeting',
  SceneTile.royalEnvoy: 'royal_envoy',
  SceneTile.wizardVisitor: 'wizard_visitor',
  SceneTile.youngThief: 'young_thief',
  SceneTile.cultWorship: 'cult_worship',
  SceneTile.merchantCaravan: 'merchant_caravan',
  SceneTile.dragonRaid: 'dragon_raid',
  SceneTile.alliancePact: 'alliance_pact',
  SceneTile.ancientRuins: 'ancient_ruins',
  SceneTile.factorySmoke: 'factory_smoke',
  SceneTile.airshipInvasion: 'airship_invasion',
  SceneTile.neonCity: 'neon_city',
};

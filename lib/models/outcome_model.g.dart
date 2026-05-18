// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'outcome_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$OutcomeModelImpl _$$OutcomeModelImplFromJson(Map<String, dynamic> json) =>
    _$OutcomeModelImpl(
      narrativeText: json['narrativeText'] as String,
      scene: $enumDecode(_$SceneTileEnumMap, json['scene']),
      strengthChange: (_readStrength(json, 'strengthChange') as num).toInt(),
      stealthChange: (_readStealth(json, 'stealthChange') as num).toInt(),
      wisdomChange: (_readWisdom(json, 'wisdomChange') as num).toInt(),
      fearChange: (_readFear(json, 'fearChange') as num).toInt(),
      hoardChange: (_readHoard(json, 'hoardChange') as num).toInt(),
      causeOfDeath: json['causeOfDeath'] as String?,
    );

Map<String, dynamic> _$$OutcomeModelImplToJson(_$OutcomeModelImpl instance) =>
    <String, dynamic>{
      'narrativeText': instance.narrativeText,
      'scene': _$SceneTileEnumMap[instance.scene]!,
      'strengthChange': instance.strengthChange,
      'stealthChange': instance.stealthChange,
      'wisdomChange': instance.wisdomChange,
      'fearChange': instance.fearChange,
      'hoardChange': instance.hoardChange,
      'causeOfDeath': instance.causeOfDeath,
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

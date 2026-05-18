import 'package:json_annotation/json_annotation.dart';

enum SceneTile {
  // Hatchling stage (4)
  @JsonValue('egg_hatching')
  eggHatching,
  @JsonValue('first_flame')
  firstFlame,
  @JsonValue('hatchling_hidden')
  hatchlingHidden,
  @JsonValue('first_flight')
  firstFlight,

  // Adult — Threats (5)
  @JsonValue('knights_at_gate')
  knightsAtGate,
  @JsonValue('siege_battle')
  siegeBattle,
  @JsonValue('rival_dragon')
  rivalDragon,
  @JsonValue('hunter_ambush')
  hunterAmbush,
  @JsonValue('military_strike')
  militaryStrike,

  // Adult — Lair (3)
  @JsonValue('treasure_pile')
  treasurePile,
  @JsonValue('empty_hoard')
  emptyHoard,
  @JsonValue('magical_artifact')
  magicalArtifact,

  // Adult — Social (5)
  @JsonValue('village_meeting')
  villageMeeting,
  @JsonValue('royal_envoy')
  royalEnvoy,
  @JsonValue('wizard_visitor')
  wizardVisitor,
  @JsonValue('young_thief')
  youngThief,
  @JsonValue('cult_worship')
  cultWorship,

  // Adult — Actions (3)
  @JsonValue('merchant_caravan')
  merchantCaravan,
  @JsonValue('dragon_raid')
  dragonRaid,
  @JsonValue('alliance_pact')
  alliancePact,

  // Ancient (1)
  @JsonValue('ancient_ruins')
  ancientRuins,

  // Era flavor (3)
  @JsonValue('factory_smoke')
  factorySmoke,
  @JsonValue('airship_invasion')
  airshipInvasion,
  @JsonValue('neon_city')
  neonCity,
}

extension SceneTileExt on SceneTile {
  String get fileName {
    switch (this) {
      case SceneTile.eggHatching:
        return 'egg_hatching';
      case SceneTile.firstFlame:
        return 'first_flame';
      case SceneTile.hatchlingHidden:
        return 'hatchling_hidden';
      case SceneTile.firstFlight:
        return 'first_flight';
      case SceneTile.knightsAtGate:
        return 'knights_at_gate';
      case SceneTile.siegeBattle:
        return 'siege_battle';
      case SceneTile.rivalDragon:
        return 'rival_dragon';
      case SceneTile.hunterAmbush:
        return 'hunter_ambush';
      case SceneTile.militaryStrike:
        return 'military_strike';
      case SceneTile.treasurePile:
        return 'treasure_pile';
      case SceneTile.emptyHoard:
        return 'empty_hoard';
      case SceneTile.magicalArtifact:
        return 'magical_artifact';
      case SceneTile.villageMeeting:
        return 'village_meeting';
      case SceneTile.royalEnvoy:
        return 'royal_envoy';
      case SceneTile.wizardVisitor:
        return 'wizard_visitor';
      case SceneTile.youngThief:
        return 'young_thief';
      case SceneTile.cultWorship:
        return 'cult_worship';
      case SceneTile.merchantCaravan:
        return 'merchant_caravan';
      case SceneTile.dragonRaid:
        return 'dragon_raid';
      case SceneTile.alliancePact:
        return 'alliance_pact';
      case SceneTile.ancientRuins:
        return 'ancient_ruins';
      case SceneTile.factorySmoke:
        return 'factory_smoke';
      case SceneTile.airshipInvasion:
        return 'airship_invasion';
      case SceneTile.neonCity:
        return 'neon_city';
    }
  }

  static SceneTile get fallback => SceneTile.knightsAtGate;

  static SceneTile fromString(String key) {
    for (final tile in SceneTile.values) {
      if (tile.fileName == key) return tile;
    }
    return fallback;
  }
}

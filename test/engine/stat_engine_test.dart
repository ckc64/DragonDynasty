import 'package:dragon_dynasty/core/enums/dragon_type.dart';
import 'package:dragon_dynasty/core/enums/era.dart';
import 'package:dragon_dynasty/core/enums/life_stage.dart';
import 'package:dragon_dynasty/core/enums/scene_tile.dart';
import 'package:dragon_dynasty/engine/stat_engine.dart';
import 'package:dragon_dynasty/models/outcome_model.dart';
import 'package:dragon_dynasty/models/player_model.dart';
import 'package:flutter_test/flutter_test.dart';

PlayerModel _player({
  int strength = 50,
  int stealth = 50,
  int wisdom = 50,
  int fear = 50,
  int hoard = 50,
}) {
  return PlayerModel(
    name: 'Test',
    dragonType: DragonType.fire,
    era: Era.medieval,
    age: 30,
    lifeStage: LifeStage.adult,
    strength: strength,
    stealth: stealth,
    wisdom: wisdom,
    fear: fear,
    hoard: hoard,
    turnCount: 0,
    isAlive: true,
  );
}

OutcomeModel _outcome({
  int strength = 0,
  int stealth = 0,
  int wisdom = 0,
  int fear = 0,
  int hoard = 0,
  String? causeOfDeath,
}) {
  return OutcomeModel(
    narrativeText: 'You did a thing.',
    scene: SceneTile.knightsAtGate,
    strengthChange: strength,
    stealthChange: stealth,
    wisdomChange: wisdom,
    fearChange: fear,
    hoardChange: hoard,
    causeOfDeath: causeOfDeath,
  );
}

String? _deathAfter({
  int strength = 0,
  int stealth = 0,
  int wisdom = 0,
  int fear = 0,
  int hoard = 0,
}) {
  final outcome = _outcome(
    strength: strength,
    stealth: stealth,
    wisdom: wisdom,
    fear: fear,
    hoard: hoard,
  );
  return StatEngine.applyOutcome(
    _player(strength: 100, stealth: 100, wisdom: 100, fear: 100, hoard: 100),
    outcome,
  ).causeOfDeath;
}

void main() {
  group('StatEngine.clamp', () {
    test('keeps in-range values unchanged', () {
      expect(StatEngine.clamp(0), 0);
      expect(StatEngine.clamp(50), 50);
      expect(StatEngine.clamp(100), 100);
    });

    test('clamps negative to 0', () {
      expect(StatEngine.clamp(-1), 0);
      expect(StatEngine.clamp(-9999), 0);
    });

    test('clamps above 100 to 100', () {
      expect(StatEngine.clamp(101), 100);
      expect(StatEngine.clamp(9999), 100);
    });
  });

  group('StatEngine.applyOutcome', () {
    test('applies positive deltas with clamping at 100', () {
      final result = StatEngine.applyOutcome(
        _player(strength: 95),
        _outcome(strength: 20),
      );
      expect(result.strength, 100);
      expect(result.isAlive, isTrue);
      expect(result.causeOfDeath, isNull);
    });

    test('applies negative deltas without death when stat stays positive', () {
      final result = StatEngine.applyOutcome(
        _player(strength: 50),
        _outcome(strength: -20),
      );
      expect(result.strength, 30);
      expect(result.isAlive, isTrue);
      expect(result.causeOfDeath, isNull);
    });

    test('kills the dragon when a stat is driven to 0', () {
      final result = StatEngine.applyOutcome(
        _player(strength: 10),
        _outcome(strength: -50),
      );
      expect(result.strength, 0);
      expect(result.isAlive, isFalse);
      expect(result.causeOfDeath, contains('Withered'));
    });

    test('kills the dragon when outcome carries causeOfDeath', () {
      final result = StatEngine.applyOutcome(
        _player(),
        _outcome(causeOfDeath: "Slain by a king's blessed lance."),
      );
      expect(result.isAlive, isFalse);
      expect(result.causeOfDeath, "Slain by a king's blessed lance.");
    });

    test('outcome causeOfDeath wins over stat-zero death', () {
      final result = StatEngine.applyOutcome(
        _player(strength: 5),
        _outcome(strength: -100, causeOfDeath: 'A specific ending.'),
      );
      expect(result.isAlive, isFalse);
      expect(result.causeOfDeath, 'A specific ending.');
    });

    test('each stat at zero produces a distinct cause of death', () {
      expect(_deathAfter(strength: -100), contains('Withered'));
      expect(_deathAfter(stealth: -100), contains('Hunted'));
      expect(_deathAfter(wisdom: -100), contains('Outsmarted'));
      expect(_deathAfter(fear: -100), contains('Mocked'));
      expect(_deathAfter(hoard: -100), contains('empty hoard'));
    });

    test('zero-delta outcome leaves player unchanged but alive', () {
      final before = _player();
      final after = StatEngine.applyOutcome(before, _outcome());
      expect(after.strength, before.strength);
      expect(after.stealth, before.stealth);
      expect(after.wisdom, before.wisdom);
      expect(after.fear, before.fear);
      expect(after.hoard, before.hoard);
      expect(after.isAlive, isTrue);
    });
  });
}

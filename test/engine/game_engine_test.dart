import 'package:dragon_dynasty/core/constants/app_constants.dart';
import 'package:dragon_dynasty/core/enums/dragon_type.dart';
import 'package:dragon_dynasty/core/enums/era.dart';
import 'package:dragon_dynasty/core/enums/life_stage.dart';
import 'package:dragon_dynasty/core/enums/scene_tile.dart';
import 'package:dragon_dynasty/engine/game_engine.dart';
import 'package:dragon_dynasty/models/outcome_model.dart';
import 'package:dragon_dynasty/models/player_model.dart';
import 'package:flutter_test/flutter_test.dart';

PlayerModel _player({
  int age = 30,
  LifeStage lifeStage = LifeStage.adult,
  int strength = 50,
  int stealth = 50,
  int wisdom = 50,
  int fear = 50,
  int hoard = 50,
  int turnCount = 0,
}) {
  return PlayerModel(
    name: 'Test',
    dragonType: DragonType.fire,
    era: Era.medieval,
    age: age,
    lifeStage: lifeStage,
    strength: strength,
    stealth: stealth,
    wisdom: wisdom,
    fear: fear,
    hoard: hoard,
    turnCount: turnCount,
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
    narrativeText: 'A thing happened.',
    scene: SceneTile.knightsAtGate,
    strengthChange: strength,
    stealthChange: stealth,
    wisdomChange: wisdom,
    fearChange: fear,
    hoardChange: hoard,
    causeOfDeath: causeOfDeath,
  );
}

void main() {
  group('GameEngine.advanceTime', () {
    test('adds the explicit yearsAdded delta', () {
      final result = GameEngine.advanceTime(_player(age: 30), yearsAdded: 10);
      expect(result.age, 40);
      expect(result.turnCount, 1);
      expect(result.isAlive, isTrue);
    });

    test(
      'rolls a random year delta within [minYearsPerTurn, maxYearsPerTurn]',
      () {
        for (var i = 0; i < 50; i++) {
          final result = GameEngine.advanceTime(_player(age: 30));
          final delta = result.age - 30;
          expect(delta, greaterThanOrEqualTo(AppConstants.minYearsPerTurn));
          expect(delta, lessThanOrEqualTo(AppConstants.maxYearsPerTurn));
        }
      },
    );

    test('transitions lifeStage from hatchling to adult at the boundary', () {
      final result = GameEngine.advanceTime(
        _player(age: 24, lifeStage: LifeStage.hatchling),
        yearsAdded: 5,
      );
      expect(result.age, 29);
      expect(result.lifeStage, LifeStage.adult);
    });

    test('transitions lifeStage from adult to ancient at the boundary', () {
      // ancientMinAge = 100. Start adult at age 98, advance 5 → age 103
      // (still well under deathAge=120, so should be alive + ancient).
      final result = GameEngine.advanceTime(
        _player(age: 98, lifeStage: LifeStage.adult),
        yearsAdded: 5,
      );
      expect(result.age, 103);
      expect(result.lifeStage, LifeStage.ancient);
      expect(result.isAlive, isTrue);
    });

    test('kills with natural-end cause when age crosses deathAge', () {
      // deathAge = 120. Start at age 115 (ancient), advance 10 → would be
      // 125, gets clamped to 120 and player dies of natural causes.
      final result = GameEngine.advanceTime(
        _player(age: 115, lifeStage: LifeStage.ancient),
        yearsAdded: 10,
      );
      expect(result.age, AppConstants.deathAge);
      expect(result.isAlive, isFalse);
      expect(result.causeOfDeath, contains('legendary natural end'));
    });

    test('always increments turnCount', () {
      final result = GameEngine.advanceTime(
        _player(turnCount: 7),
        yearsAdded: 10,
      );
      expect(result.turnCount, 8);
    });
  });

  group('GameEngine.applyOutcomeAndAdvance', () {
    test(
      'applies stat deltas AND advances time when the dragon survives',
      () {
        final result = GameEngine.applyOutcomeAndAdvance(
          _player(age: 30, strength: 50),
          _outcome(strength: 10),
          yearsAdded: 10,
        );
        expect(result.strength, 60);
        expect(result.age, 40);
        expect(result.isAlive, isTrue);
        expect(result.turnCount, 1);
      },
    );

    test('does NOT advance time when the outcome kills the dragon', () {
      final result = GameEngine.applyOutcomeAndAdvance(
        _player(age: 30, strength: 5),
        _outcome(strength: -50),
        yearsAdded: 10,
      );
      expect(result.age, 30);
      expect(result.isAlive, isFalse);
      expect(result.turnCount, 1);
    });

    test('preserves explicit cause-of-death from outcome', () {
      final result = GameEngine.applyOutcomeAndAdvance(
        _player(age: 30),
        _outcome(causeOfDeath: 'Betrayed by your most trusted thrall.'),
        yearsAdded: 10,
      );
      expect(result.isAlive, isFalse);
      expect(result.causeOfDeath, 'Betrayed by your most trusted thrall.');
      expect(result.age, 30);
    });
  });

  group('GameEngine.currentEra', () {
    test('returns medieval before industrial threshold', () {
      expect(GameEngine.currentEra(_player(age: 100)), Era.medieval);
      expect(GameEngine.currentEra(_player(age: 300)), Era.medieval);
    });

    test('returns industrial in the industrial age range', () {
      expect(GameEngine.currentEra(_player(age: 301)), Era.industrial);
      expect(GameEngine.currentEra(_player(age: 600)), Era.industrial);
    });

    test('returns modern past the modern threshold', () {
      expect(GameEngine.currentEra(_player(age: 601)), Era.modern);
      expect(GameEngine.currentEra(_player(age: 998)), Era.modern);
    });
  });
}

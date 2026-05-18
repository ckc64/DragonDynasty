import 'dart:math';

import '../core/constants/app_constants.dart';
import '../core/enums/era.dart';
import '../core/enums/life_stage.dart';
import '../core/utils/asset_utils.dart';
import '../models/outcome_model.dart';
import '../models/player_model.dart';
import 'stat_engine.dart';

class GameEngine {
  GameEngine._();

  static final Random _random = Random();

  /// Adds a random year delta to [player] (within
  /// `[minYearsPerTurn, maxYearsPerTurn]`), recomputes `lifeStage` and
  /// increments `turnCount`. If new age crosses `deathAge` the player is
  /// returned clamped at `deathAge` with `isAlive: false` and the
  /// "legendary natural end" cause.
  static PlayerModel advanceTime(PlayerModel player, {int? yearsAdded}) {
    final years = yearsAdded ?? rollYearsAdvance();
    final newAge = player.age + years;
    final newLifeStage = AssetUtils.getLifeStageFromAge(newAge);
    final newTurnCount = player.turnCount + 1;

    if (newAge >= AppConstants.deathAge) {
      return player.copyWith(
        age: AppConstants.deathAge,
        lifeStage: newLifeStage,
        turnCount: newTurnCount,
        isAlive: false,
        causeOfDeath:
            'A legendary natural end at age ${AppConstants.deathAge}.',
      );
    }

    return player.copyWith(
      age: newAge,
      lifeStage: newLifeStage,
      turnCount: newTurnCount,
    );
  }

  /// Composes [StatEngine.applyOutcome] with [advanceTime]. If the
  /// outcome killed the dragon, time does NOT advance — the death event
  /// ends the turn, but `turnCount` still increments.
  static PlayerModel applyOutcomeAndAdvance(
    PlayerModel player,
    OutcomeModel outcome, {
    int? yearsAdded,
  }) {
    final afterOutcome = StatEngine.applyOutcome(player, outcome);

    if (!afterOutcome.isAlive) {
      return afterOutcome.copyWith(turnCount: player.turnCount + 1);
    }

    return advanceTime(afterOutcome, yearsAdded: yearsAdded);
  }

  /// Era derived from current age via [AssetUtils.getEraFromAge].
  static Era currentEra(PlayerModel player) =>
      AssetUtils.getEraFromAge(player.age);

  /// Returns a random year delta within
  /// `[minYearsPerTurn, maxYearsPerTurn]` inclusive.
  static int rollYearsAdvance() {
    final span =
        AppConstants.maxYearsPerTurn - AppConstants.minYearsPerTurn + 1;
    return AppConstants.minYearsPerTurn + _random.nextInt(span);
  }

  /// Advances age by [years] and recomputes `lifeStage` and `era` only —
  /// does NOT increment `turnCount` or check death. Pair with
  /// [incrementTurn] and the StatEngine death checks as needed.
  static PlayerModel advanceAge({
    required PlayerModel player,
    required int years,
  }) {
    final newAge = player.age + years;
    final newStage = AssetUtils.getLifeStageFromAge(newAge);
    final newEra = AssetUtils.getEraFromAge(newAge);

    return player.copyWith(
      age: newAge,
      lifeStage: newStage,
      era: newEra,
    );
  }

  /// Bumps `turnCount` by 1.
  static PlayerModel incrementTurn(PlayerModel player) =>
      player.copyWith(turnCount: player.turnCount + 1);

  /// True when the player crossed a life-stage boundary in the last turn.
  static bool didAdvanceLifeStage({
    required LifeStage previous,
    required LifeStage current,
  }) =>
      previous != current;

  /// True when the player crossed an era boundary in the last turn.
  static bool didAdvanceEra({
    required Era previous,
    required Era current,
  }) =>
      previous != current;

  /// Gate for whether the next turn can run — false when the dragon is
  /// dead or has reached the natural-end age cap.
  static bool canContinue({required PlayerModel player}) {
    if (!player.isAlive) return false;
    if (player.age >= AppConstants.deathAge) return false;
    return true;
  }

  /// Honorific title for the legend screen, scaled to lifespan.
  static String legendTitle({
    required int age,
    required int turnCount,
  }) {
    if (age >= 800) return 'The Eternal';
    if (age >= 500) return 'The Ancient';
    if (age >= 300) return 'The Elder';
    if (age >= 150) return 'The Mighty';
    if (age >= 50) return 'The Known';
    return 'The Forgotten';
  }

  /// Final score on the legend screen — rewards longevity, turn count,
  /// and surviving stat totals.
  static int calculateScore({required PlayerModel player}) {
    final statSum = player.strength +
        player.stealth +
        player.wisdom +
        player.fear +
        player.hoard;
    return (player.age * 10) + (player.turnCount * 50) + statSum;
  }

  /// Single source of truth for the player-context map that every Gemini
  /// prompt should include — keeps `dragonName` / `dragonType` / `era` /
  /// `age` / `lifeStage` and all five stats consistently shaped.
  static Map<String, dynamic> buildGeminiContext(PlayerModel player) => {
        'dragonName': player.name,
        'dragonType': player.dragonType.name,
        'era': player.era.name,
        'age': player.age,
        'lifeStage': player.lifeStage.name,
        'strength': player.strength,
        'stealth': player.stealth,
        'wisdom': player.wisdom,
        'fear': player.fear,
        'hoard': player.hoard,
      };
}

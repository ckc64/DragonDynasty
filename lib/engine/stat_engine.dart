import '../core/constants/app_constants.dart';
import '../models/outcome_model.dart';
import '../models/player_model.dart';

class StatEngine {
  StatEngine._();

  /// Clamps a single stat value to `[minStat, maxStat]` (0..100).
  static int clamp(int value) =>
      value.clamp(AppConstants.minStat, AppConstants.maxStat);

  /// Applies stat deltas to [player] with clamping. Pure — no death
  /// detection here; pair with [isDead] / [causeOfDeath] if needed.
  static PlayerModel applyDeltas({
    required PlayerModel player,
    required int strengthDelta,
    required int stealthDelta,
    required int wisdomDelta,
    required int fearDelta,
    required int hoardDelta,
  }) {
    return player.copyWith(
      strength: clamp(player.strength + strengthDelta),
      stealth: clamp(player.stealth + stealthDelta),
      wisdom: clamp(player.wisdom + wisdomDelta),
      fear: clamp(player.fear + fearDelta),
      hoard: clamp(player.hoard + hoardDelta),
    );
  }

  /// Applies an [OutcomeModel] to [player]: clamps all deltas, then detects
  /// death from explicit `causeOfDeath` on the outcome or from any stat
  /// reaching zero. Returns the updated player with `isAlive` /
  /// `causeOfDeath` set accordingly.
  static PlayerModel applyOutcome(PlayerModel player, OutcomeModel outcome) {
    final newStrength = clamp(player.strength + outcome.strengthChange);
    final newStealth = clamp(player.stealth + outcome.stealthChange);
    final newWisdom = clamp(player.wisdom + outcome.wisdomChange);
    final newFear = clamp(player.fear + outcome.fearChange);
    final newHoard = clamp(player.hoard + outcome.hoardChange);

    final outcomeCause = outcome.causeOfDeath;
    if (outcomeCause != null) {
      return player.copyWith(
        strength: newStrength,
        stealth: newStealth,
        wisdom: newWisdom,
        fear: newFear,
        hoard: newHoard,
        isAlive: false,
        causeOfDeath: outcomeCause,
      );
    }

    final statDeath = _deathFromZeroStat(
      strength: newStrength,
      stealth: newStealth,
      wisdom: newWisdom,
      fear: newFear,
      hoard: newHoard,
    );

    return player.copyWith(
      strength: newStrength,
      stealth: newStealth,
      wisdom: newWisdom,
      fear: newFear,
      hoard: newHoard,
      isAlive: statDeath == null,
      causeOfDeath: statDeath,
    );
  }

  /// Returns `true` when [player] should be considered dead — exhausted of
  /// life by any of the six conditions (existing `!isAlive`, age past
  /// `deathAge`, or any stat at zero).
  static bool isDead({
    required PlayerModel player,
    required int ageAfterAdvance,
  }) {
    if (!player.isAlive) return true;
    if (ageAfterAdvance >= AppConstants.deathAge) return true;
    if (player.strength <= 0) return true;
    if (player.stealth <= 0) return true;
    if (player.wisdom <= 0) return true;
    if (player.fear <= 0) return true;
    if (player.hoard <= 0) return true;
    return false;
  }

  /// Returns a dramatic cause-of-death string. AI-provided cause wins;
  /// then age-of-the-world death; then per-stat-zero messages in a fixed
  /// priority order. Falls through to a neutral closing line.
  static String causeOfDeath({
    required PlayerModel player,
    required int ageAfterAdvance,
    String? aiProvidedCause,
  }) {
    if (aiProvidedCause != null && aiProvidedCause.isNotEmpty) {
      return aiProvidedCause;
    }
    if (ageAfterAdvance >= AppConstants.deathAge) {
      return 'After $ageAfterAdvance years, your ancient form '
          'finally surrendered to eternity.';
    }
    if (player.strength <= 0) {
      return 'Your strength was shattered — you fell in glorious battle.';
    }
    if (player.stealth <= 0) {
      return 'Your stealth failed — hunters tracked you to your lair.';
    }
    if (player.wisdom <= 0) {
      return 'Madness consumed your ancient mind — you faded into chaos.';
    }
    if (player.fear <= 0) {
      return 'The world no longer feared you — they came for you at last.';
    }
    if (player.hoard <= 0) {
      return 'Your hoard was stripped bare — without treasure, your will '
          'to live died.';
    }
    return 'The world reclaimed what was always borrowed.';
  }

  /// Returns the highest stat name and value as a `MapEntry`.
  static MapEntry<String, int> highestStat(PlayerModel player) {
    final stats = _statMap(player);
    return stats.entries.reduce((a, b) => a.value >= b.value ? a : b);
  }

  /// Returns the lowest stat name and value as a `MapEntry`.
  static MapEntry<String, int> lowestStat(PlayerModel player) {
    final stats = _statMap(player);
    return stats.entries.reduce((a, b) => a.value <= b.value ? a : b);
  }

  /// Returns `value / maxStat` clamped to `[0.0, 1.0]` for bar widgets.
  static double statPercent(int value) =>
      clamp(value).toDouble() / AppConstants.maxStat;

  /// True when any stat is at or below 20 (critical band).
  static bool hasCriticalStat(PlayerModel player) {
    return player.strength <= 20 ||
        player.stealth <= 20 ||
        player.wisdom <= 20 ||
        player.fear <= 20 ||
        player.hoard <= 20;
  }

  /// Names of stats currently at or below 20.
  static List<String> criticalStats(PlayerModel player) {
    final result = <String>[];
    if (player.strength <= 20) result.add('Strength');
    if (player.stealth <= 20) result.add('Stealth');
    if (player.wisdom <= 20) result.add('Wisdom');
    if (player.fear <= 20) result.add('Fear');
    if (player.hoard <= 20) result.add('Hoard');
    return result;
  }

  /// Returns only non-zero deltas keyed by short stat code for outcome
  /// badge rendering.
  static Map<String, int> nonZeroChanges({
    required int strengthDelta,
    required int stealthDelta,
    required int wisdomDelta,
    required int fearDelta,
    required int hoardDelta,
  }) {
    final all = {
      'STR': strengthDelta,
      'STL': stealthDelta,
      'WIS': wisdomDelta,
      'FEA': fearDelta,
      'HRD': hoardDelta,
    };
    return Map.fromEntries(all.entries.where((e) => e.value != 0));
  }

  static Map<String, int> _statMap(PlayerModel player) => {
        'Strength': player.strength,
        'Stealth': player.stealth,
        'Wisdom': player.wisdom,
        'Fear': player.fear,
        'Hoard': player.hoard,
      };

  static String? _deathFromZeroStat({
    required int strength,
    required int stealth,
    required int wisdom,
    required int fear,
    required int hoard,
  }) {
    if (strength <= AppConstants.minStat) {
      return 'Withered and starved into oblivion.';
    }
    if (stealth <= AppConstants.minStat) {
      return 'Hunted down without a shadow to hide in.';
    }
    if (wisdom <= AppConstants.minStat) {
      return 'Outsmarted by a world that finally understood you.';
    }
    if (fear <= AppConstants.minStat) {
      return 'Mocked into legend, then into nothing.';
    }
    if (hoard <= AppConstants.minStat) {
      return 'Broken by an empty hoard and a colder heart.';
    }
    return null;
  }
}

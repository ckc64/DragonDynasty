import 'dart:convert';
import 'dart:developer';

import 'package:google_generative_ai/google_generative_ai.dart';

import '../core/constants/api_keys.dart';
import '../core/enums/scene_tile.dart';
import '../models/event_model.dart';
import '../models/outcome_model.dart';
import '../models/turn_record.dart';

class GeminiService {
  GeminiService._();
  static final GeminiService instance = GeminiService._();

  late final GenerativeModel _model = GenerativeModel(
    model: 'gemini-3.1-flash-lite',
    apiKey: ApiKeys.gemini,
    generationConfig: GenerationConfig(
      temperature: 0.9,
      topP: 0.95,
      maxOutputTokens: 1024,
      responseMimeType: 'application/json',
    ),
    systemInstruction: Content.system(
      'You are the narrator of a dragon life simulator game. '
      'You MUST ALWAYS respond with valid JSON only. '
      'Never include markdown, backticks, code blocks, or any text outside the JSON. '
      'The player IS the dragon. Write all events and outcomes in second person (you/your). '
      'Keep the tone dark, dramatic, and epic — like a fantasy RPG.',
    ),
  );

  static const String _sceneKeyList =
      'egg_hatching, first_flame, hatchling_hidden, first_flight, '
      'knights_at_gate, siege_battle, rival_dragon, hunter_ambush, '
      'military_strike, treasure_pile, empty_hoard, magical_artifact, '
      'village_meeting, royal_envoy, wizard_visitor, young_thief, '
      'cult_worship, merchant_caravan, dragon_raid, alliance_pact, '
      'ancient_ruins, factory_smoke, airship_invasion, neon_city';

  Future<EventModel> generateEvent({
    required String dragonName,
    required String dragonType,
    required String era,
    required int age,
    required String lifeStage,
    required int strength,
    required int stealth,
    required int wisdom,
    required int fear,
    required int hoard,
    List<TurnRecord> recentHistory = const [],
  }) async {
    final historyBlock = recentHistory.isEmpty
        ? ''
        : '''

Recent life history (most recent last — build on this so the story feels continuous):
${recentHistory.map((r) => r.toPromptLine()).join('\n')}

Weave the next event into this ongoing story. Reference earlier choices and their consequences when narratively appropriate. Do NOT repeat past events verbatim.
''';

    final prompt = '''
Generate a dramatic life event for this dragon:

Dragon Name: $dragonName
Dragon Type: $dragonType dragon
Current Era: $era
Age: $age years old
Life Stage: $lifeStage

Current Stats:
- Strength: $strength/100
- Stealth: $stealth/100
- Wisdom: $wisdom/100
- Fear (caused in others): $fear/100
- Hoard (treasure wealth): $hoard/100
$historyBlock
Event rules:
- Make it dramatic and era-appropriate for the $era era
- Tailor the tone to a $dragonType dragon personality
- Scale danger/complexity to the $lifeStage life stage
- Each choice must affect 2-3 stats meaningfully
- Keep all stat changes between -20 and +20
- One choice should be aggressive/direct, one cunning/indirect
- The scene field picks the best matching visual from the list below

Scene field MUST be exactly one of:
$_sceneKeyList

Respond with ONLY this JSON structure:
{
  "title": "dramatic title max 8 words",
  "description": "2-3 sentences describing the event in second person",
  "scene": "one_key_from_the_list_above",
  "choices": [
    {
      "id": "A",
      "text": "action label max 6 words",
      "statChanges": {
        "strength": 0,
        "stealth": 0,
        "wisdom": 0,
        "fear": 0,
        "hoard": 0
      }
    },
    {
      "id": "B",
      "text": "action label max 6 words",
      "statChanges": {
        "strength": 0,
        "stealth": 0,
        "wisdom": 0,
        "fear": 0,
        "hoard": 0
      }
    }
  ]
}''';

    try {
      final response = await _withRetry(
        () => _model.generateContent([Content.text(prompt)]),
      );
      final raw = response.text ?? '';
      final cleaned = _cleanJson(raw);
      final decoded = jsonDecode(cleaned) as Map<String, dynamic>;

      final sceneRaw = decoded['scene'] as String? ?? '';
      final scene = SceneTileExt.fromString(sceneRaw);
      if (scene == SceneTileExt.fallback && sceneRaw != scene.fileName) {
        log(
          'Unknown scene key from Gemini: "$sceneRaw" — using fallback',
          name: 'dragon.gemini',
        );
      }
      decoded['scene'] = scene.fileName;

      return EventModel.fromJson(decoded);
    } catch (e, st) {
      log('generateEvent failed: $e', name: 'dragon.gemini', stackTrace: st);
      throw GeminiException(_friendlyMessage(e));
    }
  }

  Future<OutcomeModel> resolveChoice({
    required String dragonName,
    required String dragonType,
    required String era,
    required int age,
    required String lifeStage,
    required int strength,
    required int stealth,
    required int wisdom,
    required int fear,
    required int hoard,
    required String eventTitle,
    required String eventDescription,
    required String choiceText,
    required int strengthChange,
    required int stealthChange,
    required int wisdomChange,
    required int fearChange,
    required int hoardChange,
  }) async {
    final statSummary = _formatStatChanges({
      'Strength': strengthChange,
      'Stealth': stealthChange,
      'Wisdom': wisdomChange,
      'Fear': fearChange,
      'Hoard': hoardChange,
    });

    final newStrength = strength + strengthChange;
    final newStealth = stealth + stealthChange;
    final newWisdom = wisdom + wisdomChange;
    final newFear = fear + fearChange;
    final newHoard = hoard + hoardChange;
    final isDying = [
          newStrength,
          newStealth,
          newWisdom,
          newFear,
          newHoard,
        ].any((s) => s <= 0) ||
        age >= 999;

    final prompt = '''
A dragon made a choice. Write the dramatic outcome.

Dragon Name: $dragonName
Dragon Type: $dragonType dragon
Current Era: $era
Age: $age years old
Life Stage: $lifeStage

Stats before this choice:
- Strength: $strength/100
- Stealth: $stealth/100
- Wisdom: $wisdom/100
- Fear: $fear/100
- Hoard: $hoard/100

The Event: $eventTitle
Description: $eventDescription
Choice Made: $choiceText
Stat Changes: $statSummary

${isDying ? 'IMPORTANT: This choice causes the dragon to die. Set causeOfDeath to a short dramatic death description (max 12 words). The narrativeText should describe the death dramatically.' : 'The dragon survives. Set causeOfDeath to null.'}

Scene field must best match the OUTCOME visually.
Examples: death → ancient_ruins, treasure gained → treasure_pile,
          battle won → siege_battle, hidden well → hatchling_hidden

Scene field MUST be exactly one of:
$_sceneKeyList

Respond with ONLY this JSON structure:
{
  "narrativeText": "3-4 dramatic sentences in second person describing what happened",
  "scene": "one_key_from_the_list_above",
  "statChanges": {
    "strength": $strengthChange,
    "stealth": $stealthChange,
    "wisdom": $wisdomChange,
    "fear": $fearChange,
    "hoard": $hoardChange
  },
  "causeOfDeath": ${isDying ? '"short death description"' : 'null'}
}''';

    try {
      final response = await _withRetry(
        () => _model.generateContent([Content.text(prompt)]),
      );
      final raw = response.text ?? '';
      final cleaned = _cleanJson(raw);
      final decoded = jsonDecode(cleaned) as Map<String, dynamic>;

      final sceneRaw = decoded['scene'] as String? ?? '';
      final scene = SceneTileExt.fromString(sceneRaw);
      if (scene == SceneTileExt.fallback && sceneRaw != scene.fileName) {
        log(
          'Unknown scene key from Gemini: "$sceneRaw" — using fallback',
          name: 'dragon.gemini',
        );
      }
      decoded['scene'] = scene.fileName;

      return OutcomeModel.fromJson(decoded);
    } catch (e, st) {
      log('resolveChoice failed: $e', name: 'dragon.gemini', stackTrace: st);
      throw GeminiException(_friendlyMessage(e));
    }
  }

  Future<String> generateSummary({
    required String dragonName,
    required String dragonType,
    required String era,
    required int age,
    required String lifeStage,
    required int strength,
    required int stealth,
    required int wisdom,
    required int fear,
    required int hoard,
    required int turnCount,
    required String causeOfDeath,
  }) async {
    final prompt = '''
Write a legendary epitaph for a dragon that has died.

Dragon Name: $dragonName
Dragon Type: $dragonType dragon
Era: $era
Age at Death: $age years
Life Stage Reached: $lifeStage
Total Turns Survived: $turnCount
Cause of Death: $causeOfDeath

Final Stats:
- Strength: $strength/100
- Stealth: $stealth/100
- Wisdom: $wisdom/100
- Fear: $fear/100
- Hoard: $hoard/100

Epitaph rules:
- Write exactly 4-6 lines of poetic text
- Reflect the dragon type personality ($dragonType)
- Reference the highest 2 stats as legendary strengths
- Reference the cause of death meaningfully
- Sound like ancient text carved into stone
- Third person, past tense
- Separate lines with \\n

Respond with ONLY this JSON:
{
  "epitaphText": "line one\\nline two\\nline three\\nline four"
}''';

    try {
      final response = await _withRetry(
        () => _model.generateContent([Content.text(prompt)]),
      );
      final raw = response.text ?? '';
      final cleaned = _cleanJson(raw);
      final decoded = jsonDecode(cleaned) as Map<String, dynamic>;
      return decoded['epitaphText'] as String? ??
          '$dragonName lived and died as a $dragonType dragon.';
    } catch (e, st) {
      log('generateSummary failed: $e', name: 'dragon.gemini', stackTrace: st);
      throw GeminiException(_friendlyMessage(e));
    }
  }

  String _cleanJson(String raw) {
    var cleaned = raw.trim();

    // Strip UTF-8 BOM if present.
    if (cleaned.startsWith('﻿')) {
      cleaned = cleaned.substring(1);
    }

    // Strip markdown code fences (```json ... ``` or ``` ... ```).
    if (cleaned.startsWith('```')) {
      cleaned = cleaned
          .replaceFirst(RegExp(r'^```(?:json)?\s*'), '')
          .replaceFirst(RegExp(r'```\s*$'), '')
          .trim();
    }

    // Extract from the first `{` to the last `}` so any stray prose
    // Gemini sometimes prepends/appends ("Here is the JSON:", trailing
    // notes, signature lines) gets discarded.
    final firstBrace = cleaned.indexOf('{');
    final lastBrace = cleaned.lastIndexOf('}');
    if (firstBrace != -1 && lastBrace > firstBrace) {
      cleaned = cleaned.substring(firstBrace, lastBrace + 1);
    }

    // Remove trailing commas before `}` or `]` — invalid in strict JSON
    // but Gemini occasionally emits them.
    cleaned = cleaned.replaceAll(RegExp(r',(\s*[}\]])'), r'$1');

    return cleaned;
  }

  String _formatStatChanges(Map<String, int> changes) {
    final parts = changes.entries
        .where((e) => e.value != 0)
        .map((e) => '${e.key}: ${e.value > 0 ? '+' : ''}${e.value}')
        .toList();
    return parts.isEmpty ? 'No stat changes' : parts.join(', ');
  }

  /// Runs [op] with exponential backoff on transient Gemini errors
  /// (503 overloaded, "high demand", timeouts, "service unavailable").
  /// Permanent errors (auth, 404 model not found, JSON parse, 429 quota
  /// with `limit: 0`) are rethrown immediately so we don't burn time.
  Future<T> _withRetry<T>(
    Future<T> Function() op, {
    int maxAttempts = 3,
  }) async {
    var attempt = 1;
    while (true) {
      try {
        return await op();
      } catch (e) {
        final msg = e.toString().toLowerCase();
        final isTransient = msg.contains('overload') ||
            msg.contains('high demand') ||
            msg.contains('503') ||
            msg.contains('unavailable') ||
            msg.contains('temporarily') ||
            msg.contains('try again') ||
            msg.contains('timeout');
        if (!isTransient || attempt >= maxAttempts) rethrow;
        final waitMs = 800 * (1 << (attempt - 1)); // 800, 1600, 3200ms
        log(
          'Gemini transient error attempt $attempt/$maxAttempts: $e — '
          'retrying in ${waitMs}ms',
          name: 'dragon.gemini',
        );
        await Future<void>.delayed(Duration(milliseconds: waitMs));
        attempt++;
      }
    }
  }

  /// Translates raw Gemini / SDK errors into user-facing prose for the
  /// FATES SILENT error card. Keep these dramatic and in-universe.
  String _friendlyMessage(Object e) {
    final msg = e.toString().toLowerCase();
    if (msg.contains('overload') ||
        msg.contains('high demand') ||
        msg.contains('503') ||
        msg.contains('unavailable')) {
      return 'The cosmos is overwhelmed by petitioners — try again in a moment.';
    }
    if (msg.contains('quota') ||
        msg.contains('429') ||
        msg.contains('rate')) {
      return 'The fates have spoken too much today. Try again later.';
    }
    if (msg.contains('timeout')) {
      return 'The fates took too long to answer — try again.';
    }
    if (msg.contains('api key') || msg.contains('unauthorized')) {
      return 'No authority to consult the fates. Check your API key.';
    }
    if (msg.contains('not found')) {
      return 'The chosen oracle no longer answers. Try a different model.';
    }
    return 'The fates fell silent: $e';
  }
}

class GeminiException implements Exception {
  const GeminiException(this.message);

  final String message;

  @override
  String toString() => 'GeminiException: $message';
}

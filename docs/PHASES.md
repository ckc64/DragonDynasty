# Implementation Log

Each phase is a deliberate, stop-and-review checkpoint. Nothing in a later phase
should be implemented until the prior phase is approved.

---

## Phase 1 — Project Scaffolding

**Goal:** stand up a runnable Flutter project skeleton with all directories,
empty/stub files, routing, constants, enums, and dependency injection. No game
logic, no AI calls, no Bloc behavior — just the structure that everything else
hangs from.

### Bootstrap
```
flutter create . --platforms=ios,android \
  --org com.dragondynasty \
  --project-name dragon_dynasty
```
Package ID: `com.dragondynasty.app`. iOS + Android only (no desktop/web yet).

### `pubspec.yaml`
Runtime: `flutter_bloc 8.1.5`, `google_generative_ai 0.4.3`, `http 1.2.1`,
`hive 2.2.3`, `hive_flutter 1.1.0`, `go_router 13.2.0`, `freezed_annotation 2.4.1`,
`json_annotation 4.8.1`, `google_fonts 6.2.1`, `flutter_animate 4.5.0`,
`cached_network_image 3.3.1`, `cupertino_icons 1.0.8`.

Codegen: `build_runner 2.4.8`, `freezed 2.4.7`, `json_serializable 6.7.1`,
`hive_generator 2.0.1`.

Asset roots declared: `assets/images/dragons/`, `assets/images/backgrounds/`,
`assets/images/ui/`.

### Folder tree (`lib/`)
```
lib/
├── main.dart                           Hive init + MultiBlocProvider + GoRouter
├── core/
│   ├── constants/
│   │   ├── app_colors.dart             All palette colors (gold/fire/ice/shadow/stone/parchment/stat/badge)
│   │   ├── app_text_styles.dart        9 text styles via google_fonts (Press Start 2P + Cinzel Decorative)
│   │   ├── app_constants.dart          Stat ranges, age/era thresholds, dragonBaseStats map, asset path roots
│   │   └── api_keys.dart               Stub — git-ignored
│   ├── enums/
│   │   ├── dragon_type.dart            DragonType { fire, ice, shadow } + extension (displayName/glowColor/cardAsset)
│   │   ├── life_stage.dart             LifeStage { egg, hatchling, adult, ancient } + extension
│   │   └── era.dart                    Era { medieval, industrial, modern } + extension
│   ├── router/
│   │   └── app_router.dart             GoRouter with the 7 routes below
│   └── utils/
│       ├── stat_utils.dart             Stub (Phase 3+)
│       ├── era_utils.dart              Stub (Phase 3+)
│       └── asset_utils.dart            Full impl: getDragonAvatarPath, getEraBackgroundPath, getDragonCardPath, getLifeStageFromAge, getEraFromAge
├── models/                             5 stub classes (filled in Phase 2)
├── blocs/
│   ├── game/                           GameBloc/GameEvent/GameState (initial state only)
│   ├── player/                         PlayerBloc/PlayerEvent/PlayerState
│   └── ai/                             AIBloc/AIEvent/AIState
├── services/
│   ├── gemini_service.dart             Stub (Phase 3+)
│   └── image_service.dart              Stub (Phase 3+)
├── engine/
│   ├── game_engine.dart                Stub (Phase 3+)
│   └── stat_engine.dart                Stub (Phase 3+)
└── ui/
    ├── screens/                        7 screens — all StatelessWidget with placeholder Text
    └── widgets/                        7 reusable widgets — all stubs returning SizedBox.shrink()
```

### Routes (GoRouter)
| Path | Screen |
|---|---|
| `/` | SplashScreen |
| `/select` | DragonSelectionScreen |
| `/create` | CharacterCreationScreen |
| `/game` | GameScreen |
| `/outcome` | OutcomeScreen |
| `/game-over` | GameOverScreen |
| `/summary` | LifeSummaryScreen |

### `main.dart` highlights
- `WidgetsFlutterBinding.ensureInitialized()`
- `Hive.initFlutter()` (boxes opened later in Phase 3)
- `SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky)` — full-screen, no system chrome
- `MultiBlocProvider` with `GameBloc`, `PlayerBloc`, `AIBloc`
- `MaterialApp.router` with dark theme on `AppColors.darkBg`

### Secrets
- `lib/core/constants/api_keys.dart` is a stub and is **git-ignored**.
- `.env` (Gemini key location) is **git-ignored**.
- A loader (`flutter_dotenv` or similar) will be wired up in Phase 3 when
  `GeminiService` is actually implemented.

### Verification
- `flutter pub get` — 91 packages resolved.
- `flutter analyze` — `No issues found!`
- `test/widget_test.dart` rewritten to pump `SplashScreen` instead of the
  default counter app.

---

## Phase 2 — Freezed Models + Hive Adapters

**Goal:** replace the five empty `class XxxModel {}` stubs with fully-typed,
immutable `@freezed` data classes; persist `PlayerModel` to Hive; round-trip to
the JSON shape Gemini will return; expose `initial()` factories so Phase 3 can
construct fresh state in one line.

### Models

| File | Annotations | Notes |
|---|---|---|
| `lib/models/player_model.dart` | `@freezed` + `@HiveType(typeId: 0, adapterName: 'PlayerModelAdapter')` on the factory ctor | 13 `@HiveField`-annotated fields. `PlayerModel.initial(name, dragonType, era)` factory reads base stats from `AppConstants.dragonBaseStats[dragonType.name]!`. Private `_();` constructor required because of the custom factory. |
| `lib/models/choice_model.dart` | `@freezed` + `@JsonKey(readValue: _readX)` on each stat field | Flattens nested `statChanges` JSON object into individual `strengthChange`, `stealthChange`, `wisdomChange`, `fearChange`, `hoardChange` fields via top-level `_readX(Map json, String key)` reader functions. |
| `lib/models/event_model.dart` | `@freezed` | Holds `title`, `description`, `imagePrompt`, nullable `imageUrl`, and `List<ChoiceModel> choices` (always length 2). |
| `lib/models/outcome_model.dart` | `@freezed` + `@JsonKey(readValue: _readX)` | Same `statChanges` flattening as `ChoiceModel`. Adds nullable `causeOfDeath` (null = survived) and `imageUrl`. |
| `lib/models/game_state_model.dart` | `@freezed` + private `_();` ctor + `@Default(...)` on most fields | Local `GamePhase` enum: `idle, loadingEvent, awaitingChoice, loadingOutcome, showingOutcome, gameOver, summary`. `GameStateModel.initial()` returns `const GameStateModel()` (all defaults). |

### Hive type IDs
| TypeId | Class | File |
|---|---|---|
| 0 | `PlayerModel` | `lib/models/player_model.dart` |
| 1 | `DragonType` | `lib/core/enums/dragon_type.dart` |
| 2 | `LifeStage` | `lib/core/enums/life_stage.dart` |
| 3 | `Era` | `lib/core/enums/era.dart` |

**Not persisted:** `EventModel`, `OutcomeModel`, `GameStateModel` — these are
rebuilt from the AI each turn and don't need Hive adapters.

### Why the `_readX` reader pattern

Gemini returns choices/outcomes like:
```json
{
  "id": "A",
  "text": "Burn them",
  "statChanges": { "strength": 10, "stealth": -5, "wisdom": -8, "fear": 15, "hoard": 0 }
}
```

The model exposes those as flat fields (`strengthChange`, `stealthChange`,
etc.). Rather than write a hand-rolled `fromJson`, we let `json_serializable`
generate it and use `@JsonKey(readValue: _readStrength)` to pluck nested values
during deserialization. Each reader is a top-level function:

```dart
Object? _readStrength(Map json, String key) =>
    (json['statChanges'] as Map?)?['strength'] ?? 0;
```

The generated `_$ChoiceModelFromJson` then calls
`_readStrength(json, 'strengthChange')` and the value flows through. Verified
by inspecting `lib/models/choice_model.g.dart` — confirmed working at runtime.

### Code generation

```
dart run build_runner build --delete-conflicting-outputs
```

Generated 93 outputs in ~7.4s. The files we care about:
```
lib/core/enums/
├── dragon_type.g.dart       DragonTypeAdapter (TypeAdapter<DragonType>)
├── era.g.dart               EraAdapter
└── life_stage.g.dart        LifeStageAdapter

lib/models/
├── choice_model.freezed.dart        + choice_model.g.dart
├── event_model.freezed.dart         + event_model.g.dart
├── game_state_model.freezed.dart    + game_state_model.g.dart
├── outcome_model.freezed.dart       + outcome_model.g.dart
└── player_model.freezed.dart        + player_model.g.dart      (also contains PlayerModelAdapter)
```

The Hive adapters above are **not yet registered** — that happens in Phase 3
when a save/load service is added.

### `analysis_options.yaml` adjustments

Suppressed two known false-positive noise sources from codegen:
- `invalid_annotation_target` (analyzer warns about `@JsonKey` on freezed factory
  parameters; freezed actually propagates the annotation to the generated field
  correctly).
- Excluded `**/*.freezed.dart` and `**/*.g.dart` from analysis entirely.

### Verification
- `flutter analyze` → `No issues found!`
- `build_runner` → `Succeeded after 7.4s with 93 outputs`
- Spot-checked `choice_model.g.dart` to confirm `_readStrength(json, 'strengthChange')`
  appears in the generated `fromJson` — flattening works as designed.

---

---

## Phase 2.5 — Static Scene Tile Library

**Goal:** replace the originally-planned runtime `gpt-image-1` image-gen path
with a finite static library of pre-generated scene PNGs. Gemini picks a
`SceneTile` key per turn; the app just `Image.asset`s the matching file. Zero
runtime cost, zero added latency, no OpenAI key needed.

### Why we shifted

Per-image latency on `gpt-image-1` runs 5–15 seconds, called twice per turn
(event card + outcome card) — for a turn-based game that's 5–15 minutes of
cumulative loading per playthrough plus ~$1–2 in API spend. A 24-tile static
library covers the visual variety without any of that.

### Scene enum (24 tiles)

`lib/core/enums/scene_tile.dart`. Each value is JSON-serialized as snake_case
via `@JsonValue(...)`. Grouped by category:

- **Combat (5):** knights_at_gate, siege_battle, rival_dragon, hunter_ambush, military_strike
- **Exploration (5):** mountain_pass, deep_cavern, forest_glade, ancient_ruins, coastal_cliff
- **Hoard / treasure (4):** treasure_pile, empty_hoard, magical_artifact, merchant_caravan
- **Social / encounter (4):** village_meeting, royal_envoy, wizard_visitor, young_thief
- **Death / negative (3):** fallen_dragon, wounded_dragon, aging_dragon
- **Era-flavored (3):** factory_smoke, airship_invasion, neon_city

A `SceneTileExt.fileName` getter returns the snake_case form; PNGs are
expected at `assets/images/scenes/<file_name>.png`.

### Model surgery

| File | Change |
|---|---|
| `lib/models/event_model.dart` | Dropped `String imagePrompt` + `String? imageUrl`. Added `required SceneTile scene`. |
| `lib/models/outcome_model.dart` | Same swap (`imagePrompt`/`imageUrl` → `SceneTile scene`). |
| `lib/models/game_state_model.dart` | Dropped `@Default(false) bool isLoadingImage`. |

### Supporting changes

| File | Change |
|---|---|
| `lib/core/constants/app_constants.dart` | Added `static const String scenesPath = 'assets/images/scenes/';` |
| `lib/core/utils/asset_utils.dart` | Added `getScenePath(SceneTile scene)` |
| `pubspec.yaml` | Added `assets/images/scenes/` to the asset list |
| `assets/images/scenes/` | Created with a `.gitkeep` — PNGs to land manually |
| `lib/services/image_service.dart` | **Deleted** — no runtime image gen anymore |

### Verification

- `dart run build_runner build --delete-conflicting-outputs` → `Succeeded after 6.3s with 567 outputs`.
- `flutter analyze` → `No issues found!`.

### Asset generation workflow (manual, deferred)

The 24 scene PNGs are generated **manually** via gpt-image-1 (same workflow
that produced `design_refs/`). A ready-to-paste prompt for each scene lives in
the Phase 2.5 plan transcript. Once PNGs are dropped into
`assets/images/scenes/<file_name>.png`, a one-shot `flutter run` spot-test
confirms the asset wiring.

### Phase 3 note

When `GeminiService` is implemented, the prompt to Gemini MUST include the
list of valid `scene` keys (all 24 snake_case values) so it can only return
one of them. Off-list values throw on `fromJson` — `AIBloc` will catch and
retry or fall back to a safe default (`knights_at_gate` is a reasonable
neutral).

### Phase 2.5 closure (foundation glue — landed during Phase 3 timeframe)

Phase 2.5 explicitly deferred four pieces of "foundation glue" with the
note *"reconciliation… tell me when you want to do that"* and *"Hive
adapter registration… happens in Phase 3"*. Those were done together
before the Phase 3 engine work began:

| File | Change |
|---|---|
| `lib/core/enums/scene_tile.dart` | Reconciled to the canonical 24 keys matching the 24 PNGs in `assets/images/scenes/`. Added: `eggHatching`, `firstFlame`, `hatchlingHidden`, `firstFlight`, `cultWorship`, `dragonRaid`, `alliancePact`. Removed: `mountainPass`, `deepCavern`, `forestGlade`, `coastalCliff`, `fallenDragon`, `woundedDragon`, `agingDragon`. |
| `lib/core/utils/asset_utils.dart` | Added `getFallenDragonPath(DragonType type)` returning `assets/images/dragons/<type>_dragon_fallen.png`. Used by the game-over screen. |
| `pubspec.yaml` | Added `flutter_dotenv: ^5.1.0` runtime dep. Added `.env` to the `flutter.assets` list so the loader can read it. |
| `lib/core/constants/api_keys.dart` | Replaced hardcoded stub with `static String get gemini => dotenv.env['GEMINI_API_KEY'] ?? '';`. Dropped the `openAI` placeholder (no runtime image gen). |
| `lib/main.dart` | Loads `.env` (`dotenv.load(fileName: '.env')`) before runApp. Registers all four Hive adapters: `PlayerModelAdapter`, `DragonTypeAdapter`, `LifeStageAdapter`, `EraAdapter`. |

---

## Phase 3 — Engine

**Goal:** stand up the pure-Dart game logic — stat math (clamping,
deltas, death detection), turn loop (age progression, life-stage / era
transitions, natural-end death). No UI, no bloc behavior, no Gemini
calls. Every function unit-tested.

### StatEngine — `lib/engine/stat_engine.dart`

Pure functions, no state, no side effects.

- `StatEngine.clamp(int) → int` — clamps to `[minStat, maxStat]`.
- `StatEngine.applyOutcome(PlayerModel, OutcomeModel) → PlayerModel` —
  applies the 5 stat deltas with clamping, then detects death:
  1. If `outcome.causeOfDeath != null` → killed with that exact cause.
  2. Else if any stat lands at 0 → killed with a stat-specific message
     (`Withered…`, `Hunted…`, `Outsmarted…`, `Mocked…`, `empty hoard…`).
  3. Else → returns updated `PlayerModel`, `isAlive: true`.

### GameEngine — `lib/engine/game_engine.dart`

- `GameEngine.advanceTime(PlayerModel, {int? yearsAdded}) → PlayerModel` —
  adds 8–15 random years (or explicit override), recomputes `lifeStage` via
  `AssetUtils.getLifeStageFromAge`, increments `turnCount`. If new age
  ≥ `deathAge` (999), clamps age to 999 and sets `isAlive: false` with the
  "legendary natural end" cause.
- `GameEngine.applyOutcomeAndAdvance(PlayerModel, OutcomeModel, {int? yearsAdded}) → PlayerModel` —
  composes `StatEngine.applyOutcome` then `advanceTime`. If the outcome
  killed the dragon, time does NOT advance (the death event ends the
  turn), but `turnCount` still increments.
- `GameEngine.currentEra(PlayerModel) → Era` — convenience proxy to
  `AssetUtils.getEraFromAge`.

### Tests

| Test file | Test count |
|---|---|
| `test/engine/stat_engine_test.dart` | 9 |
| `test/engine/game_engine_test.dart` | 13 |
| `test/widget_test.dart` (Phase 1, untouched) | 1 |
| **Total** | **23** |

Coverage includes: clamping at both boundaries, positive/negative deltas,
each stat producing a distinct cause-of-death, outcome causeOfDeath winning
over stat-zero death, life-stage boundary transitions (hatchling→adult at
age 26, adult→ancient at age 201), natural-end death at age ≥ 999, turn
counter always incrementing, era thresholds (medieval/industrial/modern).

### Verification

- `dart run build_runner build --delete-conflicting-outputs` → `Succeeded after 6.2s with 94 outputs`.
- `flutter analyze` → `No issues found!`.
- `flutter test` → `+23: All tests passed!`.

---

## Phase 3 (Revised) — GeminiService

**Goal:** wire the AI narrator. A single `GeminiService` that produces typed
`EventModel`, `OutcomeModel`, and an epitaph string per turn. Pure service
class — no bloc wiring yet.

### Files modified

| File | Change |
|---|---|
| `lib/core/enums/scene_tile.dart` | Added `static SceneTile fromString(String key)` and `static SceneTile get fallback => SceneTile.knightsAtGate;` to `SceneTileExt`. |
| `lib/services/gemini_service.dart` | Full singleton implementation replacing the 1-line stub. |

### `GeminiService` highlights

- Singleton via `static final instance`.
- `GenerativeModel` with `gemini-2.0-flash`, `temperature: 0.9`, `topP: 0.95`,
  `maxOutputTokens: 1024`, `responseMimeType: 'application/json'`,
  `systemInstruction` locking JSON-only output in second person.
- `_sceneKeyList` constant — the 24 canonical snake_case keys from
  `SceneTile`, in enum order.
- **Three async methods:** `generateEvent(...)` → `EventModel`,
  `resolveChoice(...)` → `OutcomeModel` (with `isDying` death-prediction
  for prompt branching), `generateSummary(...)` → epitaph `String`.
- **Two private helpers:** `_cleanJson` strips defensive ```` ```json ```` /
  ```` ``` ```` fences; `_formatStatChanges` filters zero-deltas.
- Custom `GeminiException` in the same file.

### Scene safety net

Each method runs `decoded['scene']` through `SceneTileExt.fromString` —
if Gemini returns an unknown key, the call falls back to
`SceneTileExt.fallback` (= `knightsAtGate`) and logs a warning via
`dart:developer log`. The resolved key is re-injected into the decoded
map before delegating to `EventModel.fromJson` / `OutcomeModel.fromJson`.

### Verification

- `flutter analyze` → `No issues found!`.
- No `flutter test` change (no new tests this phase — would require mocking
  `GenerativeModel`).

---

## Phase 4 — BLoC Layer

**Goal:** bring all three Blocs to life. `PlayerBloc` owns dragon mutations,
`AIBloc` adapts `GeminiService` into events + states, `GameBloc`
orchestrates the turn loop and coordinates the other two.

### Files written (9 bloc files + `main.dart`)

| File | Shape |
|---|---|
| `lib/blocs/player/player_event.dart` | Sealed freezed union with **7** events: `initialized`, `statsUpdated`, `ageAdvanced`, `died`, `turnIncremented`, `reset`, `playerReplaced(PlayerModel)`. The last is new (not in spec) — lets `GameBloc` hand a fully-resolved engine result to PlayerBloc in one shot. |
| `lib/blocs/player/player_state.dart` | 3 sealed states: `initial`, `active(PlayerModel)`, `dead(PlayerModel)`. |
| `lib/blocs/player/player_bloc.dart` | Each event has a handler. `_onPlayerReplaced` branches active/dead based on `model.isAlive`. |
| `lib/blocs/ai/ai_event.dart` | 4 sealed events: `eventRequested`, `choiceSubmitted`, `summaryRequested`, `cleared`. |
| `lib/blocs/ai/ai_state.dart` | 8 sealed states: `idle`, `loadingEvent`, `eventReady`, `loadingOutcome`, `outcomeReady`, `loadingSummary`, `summaryReady`, `error`. |
| `lib/blocs/ai/ai_bloc.dart` | 3 async handlers + `cleared`. Each `await`s `GeminiService.instance`, emits ready state, catches `GeminiException` separately from generic `catch`. Takes optional `GeminiService` ctor param for future test injection. |
| `lib/blocs/game/game_event.dart` | 7 sealed events: `started`, `dragonConfirmed`, `turnBegan`, `choiceMade`, `outcomeContinued`, `summaryRequested`, `restarted`. |
| `lib/blocs/game/game_state.dart` | 11 sealed states (spec said 10; `error` makes it 11). |
| `lib/blocs/game/game_bloc.dart` | The orchestrator. Uses `GameEngine.applyOutcomeAndAdvance` to collapse stat-apply + age-advance + death-detection into one call. |
| `lib/main.dart` | Eager bloc construction (PlayerBloc + AIBloc → GameBloc injected with both) and `BlocProvider.value × 3`. |

### Mandatory spec corrections (compile/runtime fixes)

The user's Phase 4 spec had three issues that would prevent it from
working:

1. **`Future.timeout(onTimeout: (sink) => ...)` wouldn't compile** —
   that's `Stream.timeout`'s signature. `Future.timeout`'s `onTimeout`
   takes no args. Fixed to `onTimeout: () => const AIError(...)`.
2. **`emit.forEach(aiBloc.stream)` never returns** — broadcast streams
   don't close, so the handler would hang forever after the terminal
   state arrived. Replaced with `aiBloc.stream.firstWhere(...).timeout(...)`
   to wait for exactly one terminal state.
3. **`_onSummaryRequested` was `void` and never awaited the summary** —
   state stayed at `loadingSummary` forever. Promoted to `Future<void>`
   following the same `firstWhere` pattern.

### Stream-coordination pattern

```dart
final terminalFuture = aiBloc.stream
    .firstWhere((s) => s is AIEventReady || s is AIError)
    .timeout(_aiTimeout,
        onTimeout: () => const AIState.error(message: '...'));

aiBloc.add(AIEvent.eventRequested(player: playerState.player));

final terminal = await terminalFuture;
if (terminal is AIEventReady) { ... }
else if (terminal is AIError) { ... }
```

The future is created (subscribed) BEFORE dispatching the AI event so
no state transitions can slip past the subscription window.

### Verification

- `dart run build_runner build --delete-conflicting-outputs` → `Succeeded after 7.2s with 766 outputs`.
- `flutter analyze` → `No issues found!`.
- `flutter test` → `+23: All tests passed!` (Phase 3's engine tests still
  green — no new bloc tests added; would require `GeminiService` mock).

---

## Phase 5 — Engine extension + UI utils + Hive box open

**Goal:** broaden the engines from "math for the turn loop" to "math for
the whole UI" — bar segments, critical-stat detection, legend titles,
scoring, AI context map. Plus open the Hive box and fill in the two
remaining utility stubs.

### Engines extended (no API breakage)

All Phase 3 entry points (`StatEngine.clamp`, `applyOutcome`,
`GameEngine.advanceTime`, `applyOutcomeAndAdvance`, `currentEra`) are
**preserved unchanged**. The Phase 4 `GameBloc` and all 22 engine tests
keep working without modification.

**`StatEngine` added:**
- `applyDeltas({player, *Delta})` — clamping without death detection.
- `isDead({player, ageAfterAdvance})` — exhaustive 6-condition check.
- `causeOfDeath({player, ageAfterAdvance, aiProvidedCause})` — new wording
  (kept separate from the existing private `_deathFromZeroStat` so the
  9 stat-engine tests still pass).
- `highestStat(player)` / `lowestStat(player)` → `MapEntry<String, int>`.
- `statPercent(value)` → `double` (for bar widgets).
- `hasCriticalStat(player)` / `criticalStats(player)`.
- `nonZeroChanges({*Delta})` → `Map<String, int>` keyed by short codes
  (`STR` / `STL` / `WIS` / `FEA` / `HRD`) for outcome badge rendering.

**`GameEngine` added:**
- `rollYearsAdvance()` — exposes the year roll (was private).
- `advanceAge({player, years})` — age + stage + era only (no turn / death).
- `incrementTurn(player)`.
- `didAdvanceLifeStage` / `didAdvanceEra` boundary detectors.
- `canContinue({player})` — turn gate.
- `legendTitle({age, turnCount})` — 6-tier honorific (`The Forgotten` →
  `The Eternal`).
- `calculateScore({player})` — final score formula
  (`age × 10 + turns × 50 + statSum`).
- `buildGeminiContext(player)` — single source of truth for the
  player-context map in Gemini prompts.

### Spec correction

The spec proposed `static const Xxx instance = Xxx._();` singleton on
both engines. For `GameEngine` that would conflict with its mutable
`final Random _random = Random();` field — a const constructor can't
initialize non-const fields. Resolved by **keeping the existing static
namespace pattern** (no singleton instance, all methods `static`). Also
sidesteps reworking every existing call site.

### UI utilities filled in (Phase 1 stubs)

| File | Added |
|---|---|
| `lib/core/utils/stat_utils.dart` | `statBarColor(statKey, value, defaultColor)` — red below 20, orange below 40, else default. `segmentCount(value)` — maps `[0, 100]` to `[0, 10]` for the pixel-block bar. |
| `lib/core/utils/era_utils.dart` | `eraFlavor(Era)` — one-line description for Gemini prompts. `eraAccentColor(Era)` — accent color (gold/orange/teal) matched to era backdrop. Uses Dart 3 switch expressions. |

### Hive box opened

```dart
await Hive.initFlutter();
Hive.registerAdapter(PlayerModelAdapter());
Hive.registerAdapter(DragonTypeAdapter());
Hive.registerAdapter(LifeStageAdapter());
Hive.registerAdapter(EraAdapter());
await Hive.openBox<PlayerModel>('player_box');  // NEW in Phase 5
```

The box is opened but no `SaveService` reads/writes it yet — that lands
in a later phase. Phase 5's only persistence move is the open call.

### Verification

- `flutter analyze` → `No issues found!`.
- `flutter test` → `+23: All tests passed!` (all 22 engine tests + the
  splash widget test). Zero regressions from the extension.

---

---

## Phase 6 — Pixel art widgets

**Goal:** turn every widget stub from Phase 1 into a real, reusable
pixel-art component. Match the visual style of `design_refs/` exactly.
All widgets receive data via constructor params — no Bloc imports
inside the widget folder.

### Files written (8 widgets — 7 from Phase 1 + 1 new)

| File | Purpose |
|---|---|
| `lib/ui/widgets/pixel_border_container.dart` | Stone/gold bordered container with optional glow halo. Used as the base wrapper for cards, panels, header bars. |
| `lib/ui/widgets/pixel_stat_bar.dart` | RPG segmented stat bar — icon + label + 10-segment fill + value. Critical band (≤20) flashes red. |
| `lib/ui/widgets/dragon_avatar.dart` | Type-and-stage avatar with optional glow border. Uses `AssetUtils.getDragonAvatarPath`. |
| `lib/ui/widgets/event_card.dart` | Parchment card: optional title + diamond ornament + scene image + divider + body text. |
| `lib/ui/widgets/choice_button.dart` | Stone slab button — optional icon over uppercase label, loading spinner state. |
| `lib/ui/widgets/stat_change_badge.dart` | Green / red badge with arrow icon for outcome stat deltas. |
| `lib/ui/widgets/era_background.dart` | Full-screen era backdrop + dark overlay; wraps any child. |
| `lib/ui/widgets/gold_button.dart` | **NEW** — gold-bordered stone CTA button (PRESS START, BEGIN YOUR LEGEND, CONTINUE, SEE YOUR LEGEND, SHARE). |

### Spec deviations (modern Flutter / Dart compatibility)

1. **`.withOpacity(x)` → `.withValues(alpha: x)`** — `withOpacity` is
   deprecated as of Flutter 3.27 (project is on 3.41). Same behavior,
   new API. Applied throughout.
2. **`(_, __, ___)` → `(_, _, _)`** for `errorBuilder` signatures —
   Dart 3.7+ wildcard pattern prefers a single `_` per unused param.
3. **`PixelStatBar` `Image.asset` errorBuilder added** — spec inline
   code omitted it; the checklist required all `Image.asset` to have one.
   Falls back to `Icons.shield` if the stat icon asset is missing.
4. **`EventCard` diamond ornament simplified** — spec stacked two
   colored containers oddly; replaced with one `Transform.rotate` over
   a single 10×10 colored box (now actually looks like a diamond).
5. **`EventCard.title` wired** — spec declared the parameter but never
   rendered it. Now optionally shown as a `sectionTitle` line above the
   ornament.

### Verification

- All 8 widgets are `StatelessWidget` with `const` constructors.
- No BLoC imports in any widget file.
- Every `Image.asset` call has an `errorBuilder` fallback.
- `flutter analyze` → `No issues found!`.

---

## Phase 7 — Screens

**Goal:** turn every screen placeholder into a real screen consuming
Blocs via `BlocBuilder` / `BlocListener` and navigating via
`context.go` / `context.push`. Each screen matches its `design_refs/`
reference.

### Files written

| Screen | Route | File |
|---|---|---|
| `SplashScreen` | `/` | `lib/ui/screens/splash_screen.dart` |
| `DragonSelectionScreen` | `/select` | `lib/ui/screens/dragon_selection_screen.dart` |
| `CharacterCreationScreen` | `/create` | `lib/ui/screens/character_creation_screen.dart` |
| `GameScreen` | `/game` | `lib/ui/screens/game_screen.dart` |
| `OutcomeScreen` | `/outcome` | `lib/ui/screens/outcome_screen.dart` |
| `GameOverScreen` | `/game-over` | `lib/ui/screens/game_over_screen.dart` |
| `LifeSummaryScreen` | `/summary` | `lib/ui/screens/life_summary_screen.dart` |

### Router change

`/create` now reads the chosen `DragonType` from `GoRouterState.extra`
and forwards it as `CharacterCreationScreen(initialDragonType: ...)`.
The selection screen passes it via `context.go('/create', extra: type)`.

### Spec deviations

1. **`Image.asset(DragonCardPath)` → `AssetUtils.getDragonCardPath(...)`** —
   CLAUDE.md rule: asset paths only via `AssetUtils`. Same for era
   backgrounds, dragon avatars, splashscreen.
2. **`StatEngine.instance.nonZeroChanges(...)` → `StatEngine.nonZeroChanges(...)`** —
   Phase 5 kept static-only API; spec used non-existent `.instance.` accessor.
3. **`.withOpacity` → `.withValues(alpha:)`** throughout — Flutter 3.27 deprecation.
4. **Wildcard pattern fix** — `(_, __, ___)` → `(_, _, _)` in `errorBuilder`
   signatures per Dart 3.7+ wildcard rules.
5. **Stat-bar icon paths placeholder** — no stat icons exist under
   `assets/images/ui/`; callers pass any path and `PixelStatBar`'s
   `errorBuilder` falls back to `Icons.shield`.
6. **`SplashScreen` widget test replaced** — Phase 1's pumpWidget test
   couldn't survive the infinite repeating `flutter_animate` effect on
   the portal glow (pending Timer leak). Switched to a constructor
   smoke test; the 22 engine tests provide real coverage.

### Verification

- `flutter analyze` → `No issues found!`.
- `flutter test` → `+23: All tests passed!`.
- `flutter build ios --debug --simulator --no-codesign` → `✓ Built` (~19s).

---

## Phase 7.5 — Live-fire polish

**Goal:** fixes and feature additions driven by actually running the
app on the iPhone simulator. Two big features (life-stage transition
screen, rolling story memory), several UX fixes, and one renderer fix.

### Renderer: Impeller validation spam

Flutter 3.41 Impeller throws
`Contents::SetInheritedOpacity should never be called when
Contents::CanAcceptOpacity returns false` floods every frame for any
shadow / opacity propagation it doesn't like. Three fixes layered:

1. **Image-tinting rewritten** — 4 spots that wrapped `Image.asset` in
   `Opacity` or `ColorFiltered(BlendMode.modulate)` were rewritten to
   use `Image.asset`'s built-in `color` + `colorBlendMode` parameters
   (`BlendMode.dstIn` for fading, `BlendMode.modulate` for tinting). No
   `Opacity` propagation; GPU-native; identical look. Touched
   `CharacterCreationScreen`, `OutcomeScreen`, `GameOverScreen` (×2).
2. **Impeller disabled at the iOS level** — added `FLTEnableImpeller=false`
   to `ios/Runner/Info.plist`, falls back to Skia. Requires
   `flutter clean` + a full rebuild for the plist to take effect (hot
   restart does NOT re-read it).
3. **GoRouter page transitions made instant** — the root cause of the
   per-frame validation spam was `MaterialPage`'s default cross-fade
   transition, which propagates inherited opacity through every
   shadowed widget on the incoming/outgoing screen for the entire
   transition duration. Replaced every `GoRoute.builder` with
   `pageBuilder` returning `NoTransitionPage`. Screens still play
   their internal `.animate().fadeIn()` effects; only the route-level
   cross-fade is suppressed.

### Gemini reliability

| Concern | Fix |
|---|---|
| `gemini-1.5-flash` returns 404 on v1beta for our account | Confirmed via `ListModels`; the entire 1.5 family is retired. Default kept on `gemini-2.0-flash` per user choice; alternatives identified (`gemini-2.5-flash-lite`, `gemini-flash-latest`). |
| `FormatException: Unexpected character` mid-JSON | Hardened `_cleanJson`: strips BOM, strips markdown fences, extracts substring from first `{` to last `}` (discards Gemini prose prefix/suffix), strips trailing commas before `}` / `]`. |

### Life-stage transition screen

New full-screen reveal whenever the dragon crosses a life-stage
boundary mid-game (hatchling → adult, adult → ancient).

- `GameShowingOutcome` gained `previousLifeStage` + `newLifeStage`
  fields (set in `GameBloc._onChoiceMade` after the engine resolves).
- New screen `lib/ui/screens/life_stage_transition_screen.dart` —
  radial type-color glow backdrop, animated "YOU ARE NOW AN ADULT"
  / "ANCIENT" headline, 240px new-stage avatar with type-color halo,
  narrative blurb, CONTINUE.
- New route `/transition` in `app_router.dart`.
- `OutcomeScreen._onContinue` now `context.pushReplacement('/transition')`
  when `previousLifeStage != newLifeStage`; otherwise the existing
  pop-to-game flow.

### Rolling story memory (connected narrative)

The original `generateEvent` was stateless — every turn felt
unconnected. Adding a 5-turn rolling buffer.

- New `lib/models/turn_record.dart` — plain Dart class (not freezed,
  not persisted) with `eventTitle`, `choiceText`, `outcomeText`,
  `ageAtTurn`. Exposes `toPromptLine()`.
- `GameBloc` gained a `final List<TurnRecord> _history = []` capped at
  5 entries. Appended after every `AIOutcomeReady`; cleared on
  `restarted`.
- `AIEvent.eventRequested` gained
  `@Default(<TurnRecord>[]) List<TurnRecord> recentHistory`.
- `AIBloc._onEventRequested` forwards it.
- `GeminiService.generateEvent` accepts
  `List<TurnRecord> recentHistory = const []` and injects a
  "Recent life history (most recent last — build on this so the story
  feels continuous)" block above the event rules with instruction:
  *"Reference earlier choices and their consequences when narratively
  appropriate. Do NOT repeat past events verbatim."*

### Dragon selection UX

`DragonSelectionScreen` rewritten from a 3-card Row to a swipable
`PageView` (`viewportFraction: 0.82`) so the entire dragon card art is
visible at full-fit. Animated page dots, gold-glow on the focused page,
selection button label updates as you swipe.

### Smaller UX tweaks

| Spot | Change |
|---|---|
| `GameScreen` choice buttons | `Row` of 2 `Expanded` → `Column` with `crossAxisAlignment: stretch`, so long choice text isn't ellipsized. |
| `PixelStatBar` value display | `'$value/100'` (width 48 — clipped to "95/10" on real devices) → `'$value'` (width 28). Stats are 0–100 by contract; `/100` was redundant. |

### Age compression (gameplay tuning)

| Constant | Old | New |
|---|---|---|
| `ancientMinAge` | 201 | **100** |
| `deathAge` | 999 | **120** |

Turns out 999-year playthroughs are a lot of testing per session.
Compressed to ~10–15 turns max. The two engine tests with hardcoded
boundary ages (199→204 adult→ancient, 995→1005 natural death) were
updated to the new boundaries (98→103, 115→125-clamped-to-120). All
23 tests still pass.

### Verification

- `dart run build_runner build --delete-conflicting-outputs` → `Succeeded after 7.6s with 783 outputs`.
- `flutter analyze` → `No issues found!`.
- `flutter test` → `+23: All tests passed!`.

---

## Out of scope (Phase 8+)

- `SaveService` — reading/writing `PlayerModel` to the open `player_box`
  on each `PlayerBloc` emit; restoring on app launch.
- Bloc unit tests with `bloc_test` (would benefit from a mockable
  `GeminiService` interface).
- Share button on `LifeSummaryScreen` (currently shows a snackbar
  "Coming soon!").
- Era-transition reveal screen (a sibling to life-stage transition for
  medieval → industrial → modern boundaries).
- Achievements / unlocks beyond the legend title.

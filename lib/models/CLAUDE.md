# `lib/models/` — codegen rules

All five Dragon Dynasty data classes live here. They are **pure data** —
no logic, no method implementations beyond what `@freezed` generates and
the named factory constructors documented below.

> See [../../docs/PHASES.md](../../docs/PHASES.md) (Phase 2) for the full
> implementation story.

---

## Core rules

1. **Every model is `@freezed`.** No POJOs, no manual `copyWith`, no manual
   equality.
2. **`fromJson` / `toJson` come from `json_serializable`.** Don't write them
   by hand unless the JSON shape requires flattening (see below).
3. **A private `const XxxModel._();` constructor is required** whenever the
   class defines a named factory (other than `.fromJson`) — e.g.
   `PlayerModel.initial`, `GameStateModel.initial`. Without it, freezed
   refuses to extend the class.
4. **Never hand-edit** `*.freezed.dart` or `*.g.dart`. Re-run
   `dart run build_runner build --delete-conflicting-outputs`.
5. **Models are stateless.** Stat clamping (0–100), age-up logic, death
   conditions all live in `lib/engine/`, not here.

---

## File-by-file invariants

### `player_model.dart`
- `@HiveType(typeId: 0, adapterName: 'PlayerModelAdapter')` on the factory
  constructor (not the class).
- 13 fields, each annotated with `@HiveField(N)` (0–12). **Field order and
  `@HiveField` index are part of the on-disk format — do not renumber or
  reorder.** If you add a new field, give it the next unused index
  (currently 13).
- `PlayerModel.initial(name, dragonType, era)` factory reads base stats
  from `AppConstants.dragonBaseStats[dragonType.name]!`. If you add a new
  `DragonType`, you must also extend that map — the `!` will crash otherwise.

### `choice_model.dart` and `outcome_model.dart`
Both deserialise from a JSON shape where stat deltas are nested under
`"statChanges": {...}` but expose them as flat `*Change` fields:

```dart
@JsonKey(readValue: _readStrength) required int strengthChange,
@JsonKey(readValue: _readStealth)  required int stealthChange,
@JsonKey(readValue: _readWisdom)   required int wisdomChange,
@JsonKey(readValue: _readFear)     required int fearChange,
@JsonKey(readValue: _readHoard)    required int hoardChange,
```

Each `_readX` is a **top-level** function (cannot be static) and follows
exactly this shape:

```dart
Object? _readStrength(Map json, String key) =>
    (json['statChanges'] as Map?)?['strength'] ?? 0;
```

The analyzer will warn "annotation 'JsonKey.new' can only be used on fields or
getters" — that's a known false positive on freezed factory parameters and is
already suppressed in [../../analysis_options.yaml](../../analysis_options.yaml).
Don't try to "fix" it by moving annotations elsewhere.

### `event_model.dart`
- `List<ChoiceModel> choices` is always exactly length 2 by contract with
  the Gemini prompt. We don't enforce it in the model — the engine asserts on
  arrival.
- `scene` is a `SceneTile` enum value (snake_case JSON). Maps to a static PNG
  in `assets/images/scenes/` via `AssetUtils.getScenePath(scene)`. **No
  runtime image generation.**

### `outcome_model.dart` (extra)
- `scene` works exactly like on `EventModel`.
- `causeOfDeath` is nullable: null = the dragon survived this outcome,
  non-null = death narrative shown on the game-over screen.

### `game_state_model.dart`
- Declares the local `GamePhase` enum (`idle`, `loadingEvent`, `awaitingChoice`,
  `loadingOutcome`, `showingOutcome`, `gameOver`, `summary`). **No Hive on
  this enum** — `GameStateModel` is not persisted.
- `GameStateModel.initial()` returns `const GameStateModel()`; all defaults
  via `@Default(...)` annotations handle the rest.

---

## Hive type IDs (do not reuse)

| TypeId | Class | File |
|---|---|---|
| 0 | `PlayerModel` | [player_model.dart](player_model.dart) |
| 1 | `DragonType` | [../core/enums/dragon_type.dart](../core/enums/dragon_type.dart) |
| 2 | `LifeStage` | [../core/enums/life_stage.dart](../core/enums/life_stage.dart) |
| 3 | `Era` | [../core/enums/era.dart](../core/enums/era.dart) |

`SceneTile` ([../core/enums/scene_tile.dart](../core/enums/scene_tile.dart)) is
**not** Hive-annotated — it only flows through transient `EventModel` and
`OutcomeModel`, which are themselves not persisted.

When the project ever adds a new persisted class, **the next typeId is 4** —
not a reused slot. Stale data in an existing Hive box must remain readable.

---

## Adding a new model

1. Create `<name>_model.dart` with:
   ```dart
   import 'package:freezed_annotation/freezed_annotation.dart';

   part '<name>_model.freezed.dart';
   part '<name>_model.g.dart';

   @freezed
   class XxxModel with _$XxxModel {
     const factory XxxModel({ /* fields */ }) = _XxxModel;

     factory XxxModel.fromJson(Map<String, dynamic> json) =>
         _$XxxModelFromJson(json);
   }
   ```
2. If the model needs Hive persistence: add `@HiveType(typeId: <next>, adapterName: '<Name>Adapter')`
   on the factory constructor and `@HiveField(N)` on every field. Register
   the adapter in the save service (Phase 3+).
3. If a JSON field needs flattening from a nested object: add a top-level
   `_readX(Map, String)` function and `@JsonKey(readValue: _readX)` on the
   field. Do not write a manual `fromJson`.
4. Run `dart run build_runner build --delete-conflicting-outputs`.
5. Run `flutter analyze` — must stay at 0 issues.

---

## What NOT to do

- Don't add `toString`, `==`, `hashCode`, or `copyWith` by hand — freezed
  generates them.
- Don't store derived values (`lifeStage` computed from `age`, `era` computed
  from `age`, etc.) on the model. Compute via `AssetUtils.getLifeStageFromAge`
  / `getEraFromAge` at the use site.
- Don't import anything from `lib/ui/` or `lib/blocs/` here — models flow
  outward, not inward.
- Don't add a `Hive`-persisted field to `EventModel`, `OutcomeModel`, or
  `GameStateModel`. They are rebuilt from the AI every turn by design.
- Don't expose `_XxxModel` (the private concrete class) from any API —
  callers always see `XxxModel`.

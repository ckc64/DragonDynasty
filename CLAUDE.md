# Dragon Dynasty — AI rules for Flutter (BLoC + Hive + Gemini)

You are an expert Flutter/Dart engineer working on **Dragon Dynasty**, a
pixel-art **dragon life simulator** targeting **iOS and Android only**, built
with **flutter_bloc** for state management, **Hive** for local persistence,
and **Google Gemini** for procedural events. Per-event scene art is served
from a finite **static `SceneTile` library** under `assets/images/scenes/` —
no runtime image generation.

> **Visual design refs** live in [design_refs/](design_refs/) — splash,
> dragon selection, character creation, in-game, outcome, game-over, life
> summary. **Read the relevant PNG before touching any screen.** **Phase-by-
> phase implementation log** is in [docs/PHASES.md](docs/PHASES.md). CLAUDE.md
> governs *how* code is structured (folders, BLoC, codegen, theming); the
> design refs govern *what* every screen looks like.

---

## Phase workflow (load-bearing — do not break)

Dragon Dynasty is built in numbered, gated phases. Each phase has a written
spec from the user. Within a phase:

1. Implement exactly what the spec asks — no extra scope.
2. Show output (file tree, build_runner log, `flutter analyze` result).
3. **Stop.** Wait for explicit approval before the next phase.

When you start work, run [docs/PHASES.md](docs/PHASES.md) to find the current
phase boundary. Never carry partial Phase N+1 work into Phase N.

---

## Interaction Guidelines

- **User:** familiar with programming concepts; may be new to Dart/Flutter
  idioms. When generating code, surface Dart-specific things (null safety,
  futures, streams, sealed unions, pattern matching) where they apply.
- **Clarification:** if a phase spec is ambiguous (which screen, which model
  field, JSON key casing), ask before coding. Don't guess silently.
- **Dependencies:** before adding a new `pub.dev` package, confirm it is
  actively maintained and compatible with the installed Flutter SDK. Pin via
  `flutter pub add <pkg>`.
- **Formatting / lints:** `dart format .` for layout; `dart fix` for
  analyzer-driven cleanups; `flutter analyze` must stay at 0 issues.
- **Don't hand-edit** `*.freezed.dart`, `*.g.dart`, or other generated files.
  Re-run codegen.

---

## Project Structure

```
lib/
├── main.dart                              Hive init + MultiBlocProvider + GoRouter; dark theme on AppColors.darkBg
├── core/
│   ├── constants/{app_colors, app_text_styles, app_constants, api_keys}.dart
│   ├── enums/{dragon_type, life_stage, era, scene_tile}.dart   # first 3 @HiveType-annotated; scene_tile is JSON-only
│   ├── router/app_router.dart                          # GoRouter; 7 named routes
│   └── utils/{stat_utils, era_utils, asset_utils}.dart
├── models/                                # @freezed data classes; scoped CLAUDE.md inside
├── blocs/
│   ├── game/{game_bloc, game_event, game_state}.dart
│   ├── player/{player_bloc, player_event, player_state}.dart
│   └── ai/{ai_bloc, ai_event, ai_state}.dart
├── services/                              # GeminiService (only — no image service)
├── engine/                                # GameEngine (turn loop), StatEngine (clamping, deltas)
└── ui/
    ├── screens/                           # one StatelessWidget per route
    └── widgets/                           # reusable pixel widgets: PixelStatBar, EventCard, …

assets/images/
├── dragons/        # 10 PNGs — egg + 3 types × 3 life stages
├── backgrounds/    # splashscreen, dragon_selection_screen, 3 era backgrounds
├── ui/             # 3 dragon card PNGs
└── scenes/         # 24 scene tile PNGs — see lib/core/enums/scene_tile.dart

design_refs/        # NOT bundled in app — design-time reference only
test/               # widget + bloc tests
```

### Structural rules

- **Flat by type, not feature.** All models live in `lib/models/`, all blocs
  under `lib/blocs/<bloc>/`, etc. Do **not** introduce per-feature folders
  (`features/dragon_selection/`) — the game is small enough that flat is
  clearer.
- **`core/` has no Flutter widget code.** Constants, enums, utils, router. UI
  goes in `ui/`.
- **`engine/` is pure Dart.** No Flutter imports. Turn logic, stat clamping,
  death conditions live here so they're testable without a widget tree.
- **`services/` wraps external I/O.** Gemini, image gen, Hive. Blocs call
  services; widgets never call services directly.
- **Asset paths only via `AssetUtils`** ([lib/core/utils/asset_utils.dart](lib/core/utils/asset_utils.dart)).
  Don't hard-code `'assets/images/...'` in widgets — `AssetUtils.getDragonAvatarPath(type, stage)`,
  `AssetUtils.getScenePath(scene)`, and friends already encode the naming scheme.
- **Per-event scene art is static.** Gemini returns a `SceneTile` enum value
  (snake_case JSON key); the app `Image.asset`s the matching PNG. Never call
  an external image generation API at runtime.

---

## Tech Stack

| Concern | Package | Version |
|---|---|---|
| State management | `flutter_bloc` | 8.1.5 |
| Persistence | `hive` + `hive_flutter` | 2.2.3 / 1.1.0 |
| Routing | `go_router` | 13.2.0 |
| Immutability + sealed unions | `freezed` + `freezed_annotation` | 2.4.7 / 2.4.1 |
| JSON | `json_serializable` + `json_annotation` | 6.7.1 / 4.8.1 |
| Hive codegen | `hive_generator` | 2.0.1 |
| Codegen runner | `build_runner` | 2.4.8 |
| AI text | `google_generative_ai` | 0.4.3 |
| HTTP (for image gen) | `http` | 1.2.1 |
| Fonts | `google_fonts` | 6.2.1 |
| Animation | `flutter_animate` | 4.5.0 |
| Image caching | `cached_network_image` | 3.3.1 |

Pinned in [pubspec.yaml](pubspec.yaml). Do not bump without checking
compatibility.

---

## Dart Style

- **Effective Dart** (https://dart.dev/effective-dart) is the baseline.
- **Naming:** `PascalCase` classes, `camelCase` members/variables/enums,
  `snake_case` filenames. No abbreviations.
- **Line length:** 80 chars.
- **Functions:** short, single-purpose. Strive for < 20 lines.
- **`const` everywhere possible** — especially in widget constructors.
- **Null safety:** sound. Avoid `!` unless the value is structurally
  guaranteed non-null (e.g. immediately after a successful `is` check).
- **Pattern matching:** use `switch` expressions on sealed bloc state unions;
  exhaustiveness is enforced by the analyzer.
- **Async:** every `await` at an I/O boundary needs error handling. Use
  `Stream` for sequences (e.g. typing animations), `Future` for single
  completions (Gemini calls, image fetches).
- **Arrow syntax** for one-liners.
- **Records:** acceptable for small ad-hoc returns inside a single file. Cross-
  boundary shapes become named models.
- **No `print`** — use `dart:developer`'s `log`:
  ```dart
  import 'dart:developer' as developer;
  developer.log('Generated event', name: 'dragon.game');
  ```

---

## Flutter Style

- **Composition > inheritance.** Many small widgets, not deeply nested ones.
- **Widgets are immutable.** Prefer `StatelessWidget`; use `StatefulWidget`
  only when the state is truly UI-local (input focus, animation controllers).
  All app/feature state goes through BLoC.
- **No business logic in widgets.** Push to bloc or engine.
- **No I/O in `build()`.** Push to the bloc; consume via `BlocBuilder`.
- **Long lists:** `ListView.builder` / `GridView.builder` — never the
  non-builder variants.
- **Expensive compute:** `compute()` (isolate). E.g. parsing a multi-KB Gemini
  response can stay on the main isolate; large image decode does not.
- **Private widgets:** prefer small private `class _SubWidget extends StatelessWidget`
  over `Widget _build…()` helper methods inside a build method.

---

## State Management (BLoC)

- **One bloc per concern.** Currently: `GameBloc` (turn loop / phase), `PlayerBloc`
  (dragon stats / save state), `AIBloc` (Gemini + image generation lifecycle).
  Don't shard further without a clear reason.
- **Events are past tense** — `Started`, `ChoiceSelected`, `EventGenerated`,
  `OutcomeApplied`, `DragonDied`.
- **States are freezed sealed unions** where it makes the UI exhaustive.
  Default trio: `Initial` / `Loaded(data)` / `Error(message)`. Extend per bloc
  as needed (`Loading`, `Submitting`, etc.).
- **UI consumes via `BlocBuilder`** with `switch` pattern matching on the
  sealed union.
- **No `provider`, no `ChangeNotifier`, no `ValueNotifier` for app state.** BLoC
  is the only sanctioned pattern in this codebase.

---

## Models & Code Generation

See [lib/models/CLAUDE.md](lib/models/CLAUDE.md) for the full rules. Headlines:

- All models are `@freezed`. They are pure data, no logic.
- `ChoiceModel` and `OutcomeModel` deserialise Gemini's nested
  `"statChanges": {...}` into flat `*Change` fields via `@JsonKey(readValue: _readX)`
  top-level reader functions.
- `EventModel` and `OutcomeModel` carry a `SceneTile scene` field that maps
  to a static PNG in `assets/images/scenes/` via `AssetUtils.getScenePath`.
- Hive type IDs **0–3 are reserved**:
  | TypeId | Class |
  |---|---|
  | 0 | `PlayerModel` |
  | 1 | `DragonType` |
  | 2 | `LifeStage` |
  | 3 | `Era` |
  `SceneTile` is NOT Hive-annotated (events/outcomes aren't persisted).
- After ANY model annotation change, run:
  ```
  dart run build_runner build --delete-conflicting-outputs
  ```
- `*.freezed.dart` and `*.g.dart` are excluded from `flutter analyze` (see
  [analysis_options.yaml](analysis_options.yaml)). Never hand-edit them.

---

## Routing (go_router)

Single `GoRouter` defined in [lib/core/router/app_router.dart](lib/core/router/app_router.dart),
attached via `MaterialApp.router`. Seven named routes:

| Path | Screen |
|---|---|
| `/` | SplashScreen |
| `/select` | DragonSelectionScreen |
| `/create` | CharacterCreationScreen |
| `/game` | GameScreen |
| `/outcome` | OutcomeScreen |
| `/game-over` | GameOverScreen |
| `/summary` | LifeSummaryScreen |

- Use `context.go('/path')` for forward navigation, `context.pop()` for back.
- Reserve the built-in `Navigator` for transient overlays (dialogs, sheets)
  that don't deep-link.

---

## Theming & Visual Design

Dragon Dynasty is **NOT a stock Material 3 app.** It is a pixel-art RPG. Treat
Material defaults as a fallback and override aggressively.

### Tokens

- **Colours:** [lib/core/constants/app_colors.dart](lib/core/constants/app_colors.dart)
  — all hex values live here. Don't write `Color(0xFFFFD700)` in a widget;
  use `AppColors.goldPrimary`.
- **Text styles:** [lib/core/constants/app_text_styles.dart](lib/core/constants/app_text_styles.dart)
  — 9 named styles. `pressStart2p` for UI chrome (titles, buttons, stat
  labels); `cinzelDecorative` for narrative body text.
- **Game constants:** [lib/core/constants/app_constants.dart](lib/core/constants/app_constants.dart)
  — stat ranges, age/era thresholds, dragon base stats, asset path roots.

### Visual rules from the design refs

- Stone-bordered slab buttons; gold pixel typography for titles; parchment
  cards for events and outcomes; era-specific backdrops behind the game
  screen.
- Stat bars are **segmented pixel blocks**, not smooth fills — render as a
  row of discrete cells.
- Glow/portal effects use the dragon-type accent (`fireOrange`, `iceTeal`,
  `shadowPurple`).
- Title chrome ("DRAGON DYNASTY", "YOUR DRAGON HAS FALLEN") drips/scales —
  use `flutter_animate` for the breathing/dripping treatment.

### Accessibility

- Maintain contrast: gold-on-stone passes; gold-on-parchment needs a darker
  weight. Confirm with WCAG 2.1 AA (≥ 4.5:1 normal text, ≥ 3:1 large).
- UI must remain usable at maximum system font scale — wrap long text with
  `FittedBox` or scaling clamps in pixel-typography zones.
- Wrap non-textual interactive elements (icon-only buttons) in `Semantics`
  with clear labels.

---

## Persistence (Hive)

- Only `PlayerModel` survives a session — events/outcomes are regenerated
  every turn.
- Hive adapters (`PlayerModelAdapter`, `DragonTypeAdapter`, `LifeStageAdapter`,
  `EraAdapter`) are generated by `hive_generator`. Register them in
  `main()` **after** `Hive.initFlutter()` and **before** opening any box.
- Phase 3 will introduce a `SaveService` that owns box lifecycle. Until then,
  no box should be opened.

---

## Assets

- All bundled game assets live under [assets/](assets/). Sprites, backgrounds,
  cards, and dragon-selection art are already in place.
- The 24 **scene tile PNGs** under `assets/images/scenes/` are generated
  manually (gpt-image-1, same workflow as `design_refs/`) and dropped in. If
  the file for a `SceneTile` value is missing, that scene will fail to render.
- Declared in [pubspec.yaml](pubspec.yaml) at four roots:
  `assets/images/dragons/`, `assets/images/backgrounds/`, `assets/images/ui/`,
  `assets/images/scenes/`.
- `Image.asset` for everything — no `cached_network_image` is needed (no
  network art anymore).
- **Asset paths via `AssetUtils`** — don't hard-code strings.

---

## Secrets

- [lib/core/constants/api_keys.dart](lib/core/constants/api_keys.dart) is a
  **git-ignored** stub.
- The Gemini key lives in **`.env`** at the repo root — also **git-ignored**.
- A loader (`flutter_dotenv` or equivalent) will be added in Phase 3 when
  `GeminiService` is implemented. Until then, do not commit any key.
- If you ever see a real key in a file that is tracked, **stop and flag it**
  before doing anything else.

---

## Skills

Curated Flutter/Dart skills live in [.claude/skills/](.claude/skills/) (tracked
in git). **Prefer a skill over reinventing a routine task** — they encode the
project-aware recipe for the operation.

### Testing
- [flutter-add-widget-test](.claude/skills/flutter-add-widget-test/SKILL.md)
- [flutter-add-integration-test](.claude/skills/flutter-add-integration-test/SKILL.md)
- [dart-add-unit-test](.claude/skills/dart-add-unit-test/SKILL.md)
- [dart-generate-test-mocks](.claude/skills/dart-generate-test-mocks/SKILL.md)
- [dart-collect-coverage](.claude/skills/dart-collect-coverage/SKILL.md)
- [dart-migrate-to-checks-package](.claude/skills/dart-migrate-to-checks-package/SKILL.md)

### Architecture & code-gen
- [flutter-apply-architecture-best-practices](.claude/skills/flutter-apply-architecture-best-practices/SKILL.md) — sanity-check folder layering after non-trivial refactors
- [flutter-implement-json-serialization](.claude/skills/flutter-implement-json-serialization/SKILL.md) — use when adding a model in [lib/models/](lib/models/); follow alongside [lib/models/CLAUDE.md](lib/models/CLAUDE.md)
- [flutter-setup-declarative-routing](.claude/skills/flutter-setup-declarative-routing/SKILL.md) — already applied in [lib/core/router/app_router.dart](lib/core/router/app_router.dart); rerun if route shape changes
- [dart-use-pattern-matching](.claude/skills/dart-use-pattern-matching/SKILL.md) — for switch-on-sealed-state inside `BlocBuilder`

### Networking & assets
- [flutter-use-http-package](.claude/skills/flutter-use-http-package/SKILL.md) — used by `GeminiService` if a custom HTTP wrapper is needed beyond the `google_generative_ai` SDK
- [flutter-setup-localization](.claude/skills/flutter-setup-localization/SKILL.md) — out of scope for now (English-only); reserved for later

### Layout & UI
- [flutter-build-responsive-layout](.claude/skills/flutter-build-responsive-layout/SKILL.md)
- [flutter-fix-layout-issues](.claude/skills/flutter-fix-layout-issues/SKILL.md)
- [flutter-add-widget-preview](.claude/skills/flutter-add-widget-preview/SKILL.md) — fast iteration on a single pixel widget without a full app build

### Diagnostics
- [dart-run-static-analysis](.claude/skills/dart-run-static-analysis/SKILL.md)
- [dart-fix-runtime-errors](.claude/skills/dart-fix-runtime-errors/SKILL.md)
- [dart-resolve-package-conflicts](.claude/skills/dart-resolve-package-conflicts/SKILL.md)

### Out of scope here
- [dart-build-cli-app](.claude/skills/dart-build-cli-app/SKILL.md) — Dragon
  Dynasty is a Flutter app; no CLI target.

Edit any skill directly in `.claude/skills/<name>/SKILL.md` if its recipe
diverges from Dragon Dynasty's conventions.

---

## Common Commands

| What | Command |
|---|---|
| List devices | `flutter devices` |
| Run on device | `flutter run -d <device-id>` |
| Static analysis | `flutter analyze` |
| Format | `dart format .` |
| Codegen (once) | `dart run build_runner build --delete-conflicting-outputs` |
| Codegen (watch) | `dart run build_runner watch --delete-conflicting-outputs` |
| Tests | `flutter test` |
| Tests + coverage | `flutter test --coverage` |
| Android APK | `flutter build apk --release` |
| Android bundle | `flutter build appbundle --release` |
| iOS IPA | `flutter build ipa --release` |

---

## What NOT to do

- Don't carry Phase N+1 work into Phase N. **Stop and wait** when the spec
  says to stop.
- Don't put business logic in widgets — push to bloc or `engine/`.
- Don't introduce `provider`, `ChangeNotifier`, or `ValueNotifier` for
  app/feature state. BLoC only.
- Don't bypass `AssetUtils` / `AppColors` / `AppTextStyles` / `AppConstants`
  — every magic value belongs in `core/constants/`.
- Don't hand-edit `*.freezed.dart`, `*.g.dart`. Re-run codegen.
- Don't add web, macOS, Linux, or Windows platform folders. iOS + Android
  only.
- Don't commit any real API key. `.env` and `api_keys.dart` are both git-
  ignored — verify before staging.
- Don't ignore the design refs. **Open the relevant PNG in `design_refs/`
  before touching any screen or widget.**
- **Don't call an image generation API at runtime.** Scene art is a finite
  static library; Gemini picks from the `SceneTile` enum.
- Don't pin a new dependency without confirming it's actively maintained and
  SDK-compatible.
- Don't generate mocks — author them with `mocktail` by hand if needed.
- Don't perform I/O or heavy work in `build()`.
- Don't combine `Flexible` and `Expanded` siblings inside a `Row`/`Column`.
- Don't use `print` — `dart:developer`'s `log` only.

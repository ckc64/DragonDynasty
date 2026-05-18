# System Diagrams

Mermaid diagrams describing how Dragon Dynasty is wired. All blocks
below render natively on GitHub. For local preview install the
"Markdown Preview Mermaid Support" VSCode extension.

Companion docs: [WIREFRAMES.md](WIREFRAMES.md) for per-screen layouts,
[PHASES.md](PHASES.md) for implementation history,
[STORY_BASED.md](STORY_BASED.md) for the narrative + asset catalog.

---

## 1. Navigation flow

How the 8 routes connect. Solid arrows are explicit user-driven
navigation (`context.go` / `context.push`); dashed arrows are
state-triggered (`BlocListener` → `context.go`).

```mermaid
flowchart TD
    splash["/<br/>SplashScreen"]
    select["/select<br/>DragonSelectionScreen"]
    create["/create<br/>CharacterCreationScreen"]
    game["/game<br/>GameScreen"]
    outcome["/outcome<br/>OutcomeScreen"]
    transition["/transition<br/>LifeStageTransitionScreen"]
    gameOver["/game-over<br/>GameOverScreen"]
    summary["/summary<br/>LifeSummaryScreen"]

    splash -- "PRESS START" --> select
    select -- "CHOOSE [type]" --> create
    create -- "BEGIN YOUR LEGEND" --> game
    game -- "tap choice" --> outcome
    outcome -- "CONTINUE (stage unchanged)" --> game
    outcome -- "CONTINUE (stage advanced)" --> transition
    transition -- "CONTINUE" --> game
    game -.-> gameOver
    outcome -.-> gameOver
    gameOver -- "SEE YOUR LEGEND" --> summary
    summary -- "PLAY AGAIN" --> splash

    classDef dashed fill:#fde,stroke:#b00,stroke-dasharray:4 4
    class gameOver dashed
```

---

## 2. Bloc relationships

The three Blocs and who consumes whom. `GameBloc` is the orchestrator
— the only Bloc that holds references to the other two.

```mermaid
flowchart LR
    UI[Screens / Widgets]
    GB[GameBloc<br/>turn loop + nav state]
    PB[PlayerBloc<br/>dragon stats]
    AB[AIBloc<br/>Gemini adapter]
    GS[GeminiService<br/>singleton]
    GE[GameEngine + StatEngine<br/>pure Dart logic]

    UI -- "events" --> GB
    UI -- "BlocBuilder/Listener" --> GB
    UI -- "BlocBuilder" --> PB
    UI -- "BlocBuilder" --> AB

    GB -- "add(events)" --> PB
    GB -- "add(events)" --> AB
    GB -- "playerBloc.state" --> PB
    GB -- "aiBloc.stream.firstWhere" --> AB
    GB -- "applyOutcomeAndAdvance" --> GE

    AB -- "instance.generateEvent / resolveChoice / generateSummary" --> GS

    PB -- "state changes" --> UI
    AB -- "state changes" --> UI
    GB -- "state changes" --> UI
```

Key invariants:
- Screens **never** call `GeminiService` or the engines directly.
- `PlayerBloc` and `AIBloc` are **independent** — they don't know about
  each other. `GameBloc` mediates.
- `GameBloc` reads `PlayerBloc.state` synchronously but never reads
  the AI state synchronously — it waits via `aiBloc.stream.firstWhere`.

---

## 3. Turn loop sequence

What happens between the moment a user taps a choice button and the
moment the next event is ready.

```mermaid
sequenceDiagram
    autonumber
    participant User
    participant GameScreen
    participant GameBloc
    participant PlayerBloc
    participant AIBloc
    participant GeminiService
    participant Engine as StatEngine /<br/>GameEngine

    User->>GameScreen: tap ChoiceButton
    GameScreen->>GameBloc: add(GameEvent.choiceMade)
    GameScreen->>GameScreen: context.push('/outcome')

    Note over GameBloc: _onChoiceMade
    GameBloc->>GameBloc: emit(resolvingChoice)
    GameBloc->>AIBloc: subscribe to stream.firstWhere
    GameBloc->>AIBloc: add(AIEvent.choiceSubmitted)
    AIBloc->>AIBloc: emit(loadingOutcome)
    AIBloc->>GeminiService: instance.resolveChoice(...)
    GeminiService->>GeminiService: _withRetry (max 3, 800/1.6/3.2s)
    GeminiService-->>AIBloc: OutcomeModel
    AIBloc->>AIBloc: emit(outcomeReady(outcome))

    Note over GameBloc: firstWhere completes
    GameBloc->>Engine: applyOutcomeAndAdvance(p, outcome)
    Engine-->>GameBloc: newPlayer (stats clamped, age advanced)
    GameBloc->>PlayerBloc: add(PlayerEvent.playerReplaced)
    GameBloc->>GameBloc: append TurnRecord to _history (cap 5)
    GameBloc->>GameBloc: emit(showingOutcome with prev/new stage)

    User->>GameScreen: (on /outcome) tap CONTINUE
    GameScreen->>GameBloc: add(GameEvent.outcomeContinued)
    GameScreen->>GameScreen: pushReplacement('/transition') OR pop()

    Note over GameBloc: _onOutcomeContinued
    alt player dead
        GameBloc->>GameBloc: emit(gameOver(player))
    else still alive
        GameBloc->>AIBloc: add(AIEvent.cleared)
        GameBloc->>GameBloc: add(GameEvent.turnBegan)
        Note over GameBloc: _onTurnBegan starts the loop again<br/>passing _history to AIBloc
    end
```

---

## 4. GameState machine

```mermaid
stateDiagram-v2
    [*] --> initial
    initial --> selectingDragon: started
    selectingDragon --> creatingCharacter: dragonConfirmed.preview
    creatingCharacter --> loadingTurn: dragonConfirmed.confirm
    loadingTurn --> awaitingChoice: AIEventReady
    loadingTurn --> error: AIError / timeout
    awaitingChoice --> resolvingChoice: choiceMade
    resolvingChoice --> showingOutcome: AIOutcomeReady
    resolvingChoice --> error: AIError / timeout
    showingOutcome --> loadingTurn: outcomeContinued (alive)
    showingOutcome --> gameOver: outcomeContinued (dead)
    gameOver --> loadingSummary: summaryRequested
    loadingSummary --> showingSummary: AISummaryReady
    loadingSummary --> error: AIError / timeout
    showingSummary --> initial: restarted
    error --> initial: restarted

    note right of resolvingChoice
        GameBloc subscribes to
        AIBloc.stream.firstWhere
        before dispatching the AI event,
        with a 30s Future.timeout fallback.
    end note
```

---

## 5. Layer architecture

Top-down dependency diagram. **Lower layers never import upward.**

```mermaid
flowchart TB
    subgraph UI["ui/  — screens + widgets"]
        Screens
        Widgets
    end

    subgraph Bloc["blocs/  — flutter_bloc"]
        GameBloc
        PlayerBloc
        AIBloc
    end

    subgraph Service["services/  — external I/O"]
        GeminiService
    end

    subgraph Engine["engine/  — pure Dart"]
        StatEngine
        GameEngine
    end

    subgraph Models["models/  — @freezed data"]
        PlayerModel
        EventModel
        ChoiceModel
        OutcomeModel
        GameStateModel
        TurnRecord
    end

    subgraph Core["core/  — enums + constants + utils"]
        Enums[DragonType, LifeStage, Era, SceneTile, GamePhase]
        Constants[AppColors, AppConstants, AppTextStyles, ApiKeys]
        Utils[AssetUtils, StatUtils, EraUtils]
        Router[GoRouter]
    end

    UI --> Bloc
    UI --> Widgets
    UI --> Core
    UI --> Models
    Bloc --> Service
    Bloc --> Engine
    Bloc --> Models
    Service --> Models
    Service --> Core
    Engine --> Models
    Engine --> Core
    Models --> Core
```

Rule of thumb:
- **`engine/` has zero Flutter imports.** Pure Dart. Easy to unit-test.
- **`services/` is the only layer that does external I/O** (Gemini,
  Hive, dotenv). Blocs call services; widgets never do.
- **`models/` are leaf nodes** — they import enums + freezed/json
  annotations, nothing else.

---

## 6. Story-memory data flow

How a turn's outcome becomes context for the next turn's event.

```mermaid
flowchart LR
    O[OutcomeModel<br/>from Gemini] --> GB[GameBloc._onChoiceMade]
    GB -- "append" --> H[(GameBloc._history<br/>List&lt;TurnRecord&gt;<br/>cap: 5)]
    H -- "next turn" --> AE[AIEvent.eventRequested<br/>recentHistory: ...]
    AE --> AB[AIBloc._onEventRequested]
    AB --> GS[GeminiService.generateEvent<br/>recentHistory: ...]
    GS --> P[prompt with<br/>'Recent life history<br/>most recent last...']
    P --> Gemini((Gemini 2.0 Flash))
    Gemini --> EM[next EventModel<br/>thematically connected]
```

Each `TurnRecord` holds `eventTitle`, `choiceText`, `outcomeText`,
`ageAtTurn` — formatted into a single prompt line by
`TurnRecord.toPromptLine()`.

---

## 7. Asset resolution pipeline

How the player's choices map to which PNG ends up on screen.

```mermaid
flowchart LR
    DT[DragonType<br/>fire/ice/shadow]
    LS[LifeStage<br/>egg/hatch/adult/ancient]
    Era[Era<br/>medieval/industrial/modern]
    ST[SceneTile<br/>24 keys]

    DT & LS --> AU1[AssetUtils.getDragonAvatarPath]
    AU1 --> AvPNG[(*_dragon_*.png<br/>10 files)]

    DT --> AU2[AssetUtils.getDragonCardPath]
    AU2 --> CardPNG[(*_dragon_card.png<br/>3 files)]

    DT --> AU3[AssetUtils.getFallenDragonPath]
    AU3 --> FallenPNG[(*_dragon_fallen.png<br/>3 files)]

    Era --> AU4[AssetUtils.getEraBackgroundPath]
    AU4 --> EraPNG[(*_era_bg.png<br/>3 files)]

    ST --> AU5[AssetUtils.getScenePath]
    AU5 --> ScenePNG[(scenes/*.png<br/>24 files)]
```

All filename construction is centralized in `AssetUtils` — see
[../lib/core/utils/asset_utils.dart](../lib/core/utils/asset_utils.dart).
Hard-coded `'assets/...'` paths are forbidden by
[../CLAUDE.md](../CLAUDE.md).

---

## 8. Gemini retry & error pipeline

What happens when Gemini returns an error or is overloaded.

```mermaid
flowchart TD
    Call["GeminiService method<br/>generateEvent / resolveChoice / generateSummary"]
    Call --> Try[try block]
    Try --> Retry[_withRetry op, maxAttempts: 3]

    Retry --> RawOp[_model.generateContent]
    RawOp -->|success| Parse[_cleanJson → jsonDecode]
    Parse --> Model[return typed Model]

    RawOp -->|exception| Classify{message contains<br/>overload / 503 /<br/>unavailable / timeout?}
    Classify -->|yes & attempts &lt; 3| Wait[await Duration<br/>800 → 1600 → 3200 ms]
    Wait --> RawOp
    Classify -->|no OR attempts exhausted| Rethrow[rethrow]

    Rethrow --> Catch[outer catch]
    Catch --> Friendly[_friendlyMessage<br/>maps to in-universe prose]
    Friendly --> Throw[throw GeminiException]
    Throw --> AB[AIBloc catches GeminiException<br/>emits AIState.error]
    AB --> UI[GameScreen FATES SILENT panel]
```

`_friendlyMessage` rules:
- **503 / overload / high demand** → "The cosmos is overwhelmed by petitioners…"
- **429 / quota** → "The fates have spoken too much today…"
- **timeout** → "The fates took too long to answer…"
- **401 / unauthorized** → "No authority to consult the fates…"
- **404 / not found** → "The chosen oracle no longer answers…"
- *anything else* → "The fates fell silent: <raw>" (fallback keeps debug info)

# Wireframes

ASCII layouts for every screen — the spine of what each route renders.
Each diagram shows a 9:16 portrait iPhone proportion. Refer to the
matching PNG in [../design_refs/](../design_refs/) for visual / color
direction; this file documents *structure*.

Widget primitives in `[brackets]` are reusable widgets from
[../lib/ui/widgets/](../lib/ui/widgets/). Anything in `<angle brackets>`
is bloc state or runtime data.

---

## `/` — SplashScreen

```
+──────────────────────────────────────────+
│                                          │
│         (assets/.../splashscreen.png)    │ ← Image.asset bg, BoxFit.cover
│         + black overlay 0.25α            │
│                                          │
│                                          │
│         ┌─────────────────────┐          │
│         │                     │          │
│         │   pulsing teal      │          │ ← Container w/ BoxShadow
│         │   portal glow       │          │   animate.fadeIn + scaleXY
│         │   (repeating)       │          │   onPlay: repeat(reverse: true)
│         │                     │          │
│         └─────────────────────┘          │
│                                          │
│                                          │
│        ┏━━━━━━━━━━━━━━━━━━━━━━━━┓        │
│        ┃   • PRESS START •      ┃        │ ← [GoldButton]
│        ┗━━━━━━━━━━━━━━━━━━━━━━━━┛        │   onTap: context.go('/select')
│                                          │
+──────────────────────────────────────────+
```

---

## `/select` — DragonSelectionScreen (swipable PageView)

```
+──────────────────────────────────────────+
│  ← safe area top                         │
│        CHOOSE YOUR DRAGON                │ ← AppTextStyles.screenTitle
│        — SWIPE TO BROWSE —               │ ← hint, goldBorder
│                                          │
│   ┌─────┐  ┌─────────────┐  ┌─────┐     │
│   │     │  │             │  │     │     │
│   │     │  │  CARD ART   │  │     │     │ ← PageView, viewportFraction 0.82
│   │ ◀   │  │  fire/ice/  │  │  ▶  │     │   AnimatedPadding gives focused
│   │     │  │  shadow.png │  │     │     │   page extra vertical room
│   │     │  │             │  │     │     │
│   └─────┘  │ ★ glow ring │  └─────┘     │ ← selected card: type.glowColor
│            └─────────────┘                │   BoxShadow halo
│                                          │
│             ● ─── ○ ── ○                 │ ← _PageDots, current is gold pill
│                                          │
│  ┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓  │
│  ┃     CHOOSE FIRE                   ┃  │ ← [GoldButton]
│  ┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛  │   label tracks current page
│                                          │   onTap: context.go('/create', extra: type)
+──────────────────────────────────────────+
```

State: `_currentPage: int` (StatefulWidget owns the PageController).

---

## `/create` — CharacterCreationScreen

```
+──────────────────────────────────────────+
│                                          │
│        🔥  NAME YOUR DRAGON  🔥          │ ← FittedBox(scaleDown) wrap, 2 fire icons
│                                          │
│        ┌──────────────────────┐          │
│        │     ENTER NAME...    │          │ ← TextField, stone-bordered
│        └──────────────────────┘          │   AppColors.goldBorder, 2px
│                                          │
│           CHOOSE YOUR ERA                │ ← AppTextStyles.sectionTitle
│           — SWIPE TO BROWSE —            │
│                                          │
│   ┌────┐  ┌─────────────┐  ┌────┐       │
│   │    │  │  ERA BG     │  │    │       │ ← PageView, viewportFraction 0.78
│   │    │  │  IMAGE      │  │    │       │   height: 280
│   │    │  │             │  │    │       │
│   │    │  │  INDUSTRIAL │  │    │       │ ← era name strip at bottom
│   └────┘  └─────────────┘  └────┘       │
│                                          │
│             ● ─── ○ ── ○                 │ ← _EraDots
│                                          │
│  ┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓  │
│  ┃    BEGIN YOUR LEGEND               ┃  │ ← [GoldButton]
│  ┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛  │   disabled if name empty (Opacity 0.4)
│                                          │   IgnorePointer when disabled
+──────────────────────────────────────────+
```

On tap BEGIN → dispatch `GameEvent.dragonConfirmed` → `context.go('/game')`.

State: `TextEditingController`, `PageController`, `_eraIndex: int`.

---

## `/game` — GameScreen (the main loop)

```
+──────────────────────────────────────────+
│ [EraBackground] ◀ era bg PNG + black α   │
│ ┌────────────────────────────────────┐   │
│ │ [PixelBorderContainer dark]        │   │
│ │ ┌────┐ <name>             ADULT ▓ │   │ ← _Header
│ │ │drag│ AGE: <age>                │   │   [DragonAvatar] + name + age
│ │ │avr │                            │   │   life stage badge + type chip
│ │ └────┘                            │   │
│ └────────────────────────────────────┘   │
│                                          │
│ ┌────────────────────────────────────┐   │
│ │ STR ▓▓▓▓▓▓▓▓░░  95               │   │ ← 5x [PixelStatBar]
│ │ STL ▓▓▓░░░░░░░  30               │   │   (icon, label, 10-segment bar, value)
│ │ WIS ▓▓▓▓▓░░░░░  50               │   │   critical (≤20) flashes red
│ │ FEA ▓▓▓▓▓▓▓▓▓░  90               │   │
│ │ HRD ▓▓▓▓▓▓░░░░  60               │   │
│ └────────────────────────────────────┘   │
│                                          │
│ ┌────────────────────────────────────┐   │ ← [EventCard]
│ │      Smog-Choked Foundry Ambush    │   │   BlocBuilder<AIBloc> states:
│ │              ◆                     │   │     AILoadingEvent → spinner
│ │   ┌──────────────────────────┐    │   │     AIEventReady   → card here
│ │   │   SCENE IMAGE PNG        │    │   │     AIError        → _ErrorPanel
│ │   │   from event.scene       │    │   │
│ │   └──────────────────────────┘    │   │
│ │   Black smoke billows from the     │   │
│ │   iron vents as factory workers... │   │
│ └────────────────────────────────────┘   │
│                                          │
│ ┌────────────────────────────────────┐   │
│ │  ◆  MAKE YOUR CHOICE  ◆            │   │ ← gold-bordered label
│ └────────────────────────────────────┘   │
│                                          │
│ ┌────────────────────────────────────┐   │ ← [ChoiceButton] Column
│ │       INCINERATE THE WORKERS       │   │   (was Row, now stacked
│ └────────────────────────────────────┘   │   so long labels don't ellipsize)
│ ┌────────────────────────────────────┐   │
│ │     SHATTER THE PIPES TO ESCAPE    │   │
│ └────────────────────────────────────┘   │
+──────────────────────────────────────────+
```

`BlocListener<GameBloc>` on `GameGameOver` → `context.go('/game-over')`.

Choice tap → dispatch `GameEvent.choiceMade` → `context.push('/outcome')`.

---

## `/outcome` — OutcomeScreen

```
+──────────────────────────────────────────+
│                                          │
│              THE OUTCOME                 │ ← AppTextStyles.screenTitle
│              ────────────                │   gold drop-shadow glow
│                                          │
│   ┌────────────────────────────────┐    │
│   │ [EventCard]                    │    │ ← reuses widget from /game
│   │   ┌─────────────────────────┐ │    │   sceneTile = outcome.scene
│   │   │   scene image           │ │    │   description = outcome.narrativeText
│   │   └─────────────────────────┘ │    │
│   │   You unleashed a torrent of   │    │
│   │   flame, but the captain... │    │
│   └────────────────────────────────┘    │
│                                          │
│   ┌─────────┐ ┌─────────┐ ┌─────────┐   │
│   │ ↑ +10   │ │ ↓ -8    │ │ ↑ +15   │   │ ← Wrap of [StatChangeBadge]
│   │   STR   │ │   WIS   │ │   FEA   │   │   only non-zero deltas
│   └─────────┘ └─────────┘ └─────────┘   │   green / red badges
│                                          │
│      🐉  AGE: 47 → 58                    │ ← _AgeCounter (small avatar + delta)
│                                          │
│  ┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓  │
│  ┃          CONTINUE                  ┃  │ ← [GoldButton]
│  ┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛  │   onTap: see flow below
│                                          │
+──────────────────────────────────────────+
```

CONTINUE logic in `_onContinue`:
```
if (previousLifeStage != newLifeStage) {
  context.pushReplacement('/transition');   // life stage just changed
} else if (canPop) {
  context.pop();                            // back to /game (next turn)
} else {
  context.go('/game');
}
```

`BlocListener<GameBloc>` on `GameGameOver` → `context.go('/game-over')`.

---

## `/transition` — LifeStageTransitionScreen

```
+──────────────────────────────────────────+
│                                          │
│         (radial type-color glow)         │ ← DecoratedBox + RadialGradient
│                                          │   color: dragonType.glowColor
│                                          │
│           YOU HAVE EVOLVED               │ ← small section title
│                                          │
│             YOU ARE NOW                  │ ← stat-label, gold border
│                                          │
│              AN ADULT                    │ ← AppTextStyles.displayTitle
│              ───────                     │   color: dragonType.glowColor
│              (huge glow)                 │   shadows + scaleXY bounce
│                                          │
│         ┌──────────────────┐             │
│         │                  │             │
│         │  240×240 NEW     │             │ ← [DragonAvatar at new stage]
│         │  STAGE AVATAR    │             │   border + colored BoxShadow halo
│         │                  │             │
│         └──────────────────┘             │
│                                          │
│       "You are powerful now.             │ ← _blurbFor(stage)
│        The world will notice."           │   narrativeBody, italic
│                                          │
│  ┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓  │
│  ┃           CONTINUE                 ┃  │ ← [GoldButton]
│  ┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛  │   context.pop() → /game
│                                          │
+──────────────────────────────────────────+
```

Stage-specific blurbs:
- **Egg**: "Your story is only beginning."
- **Hatchling**: "The world is enormous, and you are small — but learning fast."
- **Adult**: "You are powerful now. The world will notice."
- **Ancient**: "You have outlived generations. You are a living myth."

---

## `/game-over` — GameOverScreen

```
+──────────────────────────────────────────+
│                                          │ ← bg: dragon avatar @0.2α dstIn
│                                          │   + black overlay 0.55
│                                          │
│            YOUR DRAGON                   │ ← displayTitle, dragonRed
│            HAS FALLEN                    │   red glow + scaleXY 1.2→1.0
│                                          │
│                                          │
│         ┌────────────────┐               │
│         │                │               │
│         │  220×220       │               │ ← Container w/ dragonRed
│         │  FALLEN DRAGON │               │   border + halo BoxShadow
│         │  (per-type)    │               │   image rendered untinted
│         │                │               │   (early tint crushed visibility)
│         └────────────────┘               │
│                                          │
│ ┌────────────────────────────────────┐   │
│ │ "A legendary natural end at age    │   │ ← [PixelBorderContainer]
│ │  120."                             │   │   borderColor: dragonRed
│ │                                    │   │
│ │   LIVED:  120  YEARS               │   │ ← Row, age in gold screenTitle
│ └────────────────────────────────────┘   │
│                                          │
│  ┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓  │
│  ┃        SEE YOUR LEGEND             ┃  │ ← [GoldButton]
│  ┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛  │   dispatch summaryRequested
│                                          │   → context.go('/summary')
+──────────────────────────────────────────+
```

---

## `/summary` — LifeSummaryScreen

```
+──────────────────────────────────────────+
│  ┌────────────────────────────────────┐  │ ← [PixelBorderContainer]
│  │     parchmentLight bg              │  │   borderColor: parchmentDark
│  │                                    │  │   borderWidth: 4
│  │         THE LEGEND OF              │  │   wraps a SingleChildScrollView
│  │           IGNAROK                  │  │ ← bloodRed, screenTitle
│  │                                    │  │
│  │    ────────  ◆  ────────           │  │ ← _Divider (gold line + diamond)
│  │                                    │  │
│  │   🐉 DRAGON TYPE     Shadow        │  │ ← 4x _InfoRow (icon + label + value)
│  │   🏰 ERA             Medieval      │  │
│  │   ⏱  YEARS LIVED     312 Years     │  │
│  │   ☠  CAUSE OF DEATH  Government    │  │
│  │                      airstrike     │  │
│  │                                    │  │
│  │    ────────  ◆  ────────           │  │
│  │                                    │  │
│  │           FINAL STATS              │  │ ← bloodRed sectionTitle
│  │                                    │  │
│  │  ┌──┐  ┌──┐  ┌──┐  ┌──┐  ┌──┐    │  │ ← 5x _StatBox
│  │  │94│  │92│  │88│  │95│  │92│    │  │   color-coded top border
│  │  │ST│  │ST│  │WI│  │FE│  │HR│    │  │   per stat
│  │  │R │  │L │  │S │  │A │  │D │    │  │
│  │  └──┘  └──┘  └──┘  └──┘  └──┘    │  │
│  │                                    │  │
│  │    ────────  ◆  ────────           │  │
│  │                                    │  │
│  │  "Born of shadow, he walked        │  │ ← _Epitaph (AI-generated)
│  │   among kings unseen…"             │  │   italic, eventBody style
│  │                                    │  │   AISummaryReady listens here
│  └────────────────────────────────────┘  │
│                                          │
│  ┌──────────────┐  ┌──────────────────┐ │ ← Row of 2 fixed buttons
│  │ PLAY AGAIN   │  │     SHARE        │ │   left: dragonRed border
│  └──────────────┘  └──────────────────┘ │   right: [GoldButton] (snackbar TODO)
+──────────────────────────────────────────+
```

PLAY AGAIN → `GameEvent.restarted` → `context.go('/')`.

---

## Notes

- All screens are wrapped in `Scaffold` with `backgroundColor: AppColors.darkBg`.
- Every `Image.asset` has an `errorBuilder` fallback (Material icon).
- Every screen consumes Blocs via `BlocBuilder` / `BlocListener` — no
  direct field access. Live data lives in the Bloc, not the widget tree.
- Route transitions are `NoTransitionPage` (instant) — see
  [PHASES.md](PHASES.md) Phase 7.5 note for the Impeller-validation
  reason.

# Dragon Dynasty — Story & Image Prompts

This doc is the canonical reference for both the game's narrative spine and
every image asset built around it. The image-prompt catalog (further down)
is grounded in the story summary that opens this file — every scene tile
maps to a beat that actually happens in a dragon's life as described here.

---

## 🐉 Dragon Dynasty — Story Summary

### The Premise

You are not the hero. You are not the knight. You are the dragon. Born into
a world that fears you, you must survive, grow, and carve your legend
across centuries — through kingdoms, industrial revolutions, and modern
civilization.

### The Beginning

Your story starts as a single egg in a dark cave. Someone names you.
Someone chooses your bloodline — Fire, Ice, or Shadow — and the era you
hatch into. From that moment, the world is yours to dominate or destroy.

### The Life

**🥚 Egg → Hatchling (Age 0–15)**
The world is enormous and you are small. Early events teach you your
nature. A Fire hatchling burns things by accident. An Ice hatchling freezes
a river. A Shadow hatchling learns to hide. Every choice starts shaping who
you become.

**🐉 Adult (Age 16–99)**
You are powerful now. The world notices you. Knights come. Villages flee.
Kings send armies. Merchants try to bargain. You raid hoards, defend
territory, form unlikely alliances or wage devastating wars. Your stats
define your reputation — feared tyrant, wise ancient, shadow lord, or
forgotten recluse.

**🐲 Ancient (Age 100–999)**
You have outlived generations of humans. Empires rose and fell under your
shadow. The world has changed around you — from medieval castles to
factory smokestacks to glass skyscrapers. You are a living myth. But even
legends die.

### The Eras

| Era | World Around You |
|---|---|
| Medieval | Knights, kings, crusades, sorcerers |
| Industrial | Dragon hunters, factories, railways, science |
| Modern | Governments, media, military, viral fame |

Each era changes the tone of every event. In medieval times a king demands
tribute. In modern times a government wants to capture you for research.

### The Stats Tell Your Story

| Stat | What It Reflects |
|---|---|
| STR | How physically powerful you are |
| STL | How hidden and mysterious you remain |
| WIS | How ancient and knowing you become |
| FEA | How terrified the world is of you |
| HRD | How much wealth you have accumulated |

A dragon with high Fear and Strength becomes a terror. A dragon with high
Wisdom and Stealth becomes a myth. A dragon with high Hoard becomes a
target. Every choice pushes your stats in a direction — and every stat
tells a different story.

### The Death

No dragon lives forever. You fall when:

- A stat hits zero — starved, forgotten, outsmarted, or broken
- A story event kills you — hunted, betrayed, or sacrificed
- Age reaches 999 — a legendary natural end

### The Legend

When you die, the scroll unrolls. *The Legend of [Your Name]* is written.
How long did you live? What era did you survive? How did you die? What
were your final stats? Gemini writes your eulogy — and no two dragons ever
lived the same life.

### Example Life

> Ignarok the Shadow Dragon was born in the Medieval era. He spent his
> hatchling years hiding in mountain caves, watching kingdoms rise. As an
> adult he terrorized three kingdoms and accumulated the largest hoard in
> the land. He survived into the Industrial era where dragon hunters
> nearly ended him. Wounded and ancient, he retreated into the shadows of
> a modern city — living beneath a skyscraper for 40 years unseen. At age
> 312 a government airstrike finally found him. He died with 94 Strength
> and 92 Hoard. The world both mourned and celebrated.

That is Dragon Dynasty. Every playthrough is a completely different
dragon life. 🐉

---

# Image Prompts

Single source of truth for every PNG the game needs. Each entry lists the
**exact filename** the PNG must be saved as, plus the prompt to paste into
gpt-image-1 (or the same image-generation tool used for the existing
`design_refs/` and dragon assets).

Every scene catalog entry below maps to a specific beat in the story
summary above.

---

## Style anchor — prepend to EVERY new prompt

> High-resolution pixel art illustration with painterly shading and glow
> effects, in the exact style of the existing Dragon Dynasty dragon and era
> assets — chunky visible pixels but with gradient lighting and dense detail
> (think modern indie pixel art, NOT retro 8/16-bit). Dark base backgrounds
> with strong directional accent light. Saturated glow on key elements
> (fire = orange/gold lava cracks, ice = teal/white crystal sparkles,
> shadow = violet smoke). **Portrait 3:4 aspect ratio**, 1024×1344 source
> resolution. No text, no UI, no logos, no borders. Vignetted edges so the
> image sits cleanly inside a parchment card. The scene depicts a moment IN
> A DRAGON'S LIFE — the dragon is in the frame, just out of frame (its
> silhouette, claw, eye, smoke, wing shadow), or this is unmistakably the
> dragon's lair / approach to its lair. Never a generic fantasy or era
> scene without dragon presence or context.

---

## Already in the repo — do NOT regenerate

These 17 PNGs are already in place and stylistically locked. Match their
look exactly when generating new images.

### `assets/images/dragons/` (10)
| File | What it is |
|---|---|
| `dragon_egg.png` | Glowing fire-cracked egg on a stone pedestal (shared across all 3 types) |
| `fire_dragon_hatchling.png` | Cute baby red/orange dragon, fire breath, lava cave |
| `fire_dragon_adult.png` | Imposing red dragon, fire breath, volcanic mountain |
| `fire_dragon_ancient.png` | Throne-like symmetric ancient red dragon, ring of fire, beard |
| `ice_dragon_hatchling.png` | Cute baby pale-blue dragon, frost breath, icy crystal cave |
| `ice_dragon_adult.png` | Majestic pale-blue dragon, frost breath, starlit snowy peaks |
| `ice_dragon_ancient.png` | Throne-like symmetric ancient ice dragon, blizzard halo, frost beard |
| `shadow_dragon_hatchling.png` | Cute baby black/purple dragon, glowing violet eyes, brick cellar |
| `shadow_dragon_adult.png` | Sinister black/violet dragon, purple smoke aura, dark cliff |
| `shadow_dragon_ancient.png` | Throne-like symmetric ancient shadow dragon, violet lightning aura |

### `assets/images/backgrounds/` (5)
| File | What it is |
|---|---|
| `splashscreen.png` | Title screen — red dragon on castle, orange/purple sky, teal portal arch, "Press Start" stone slab |
| `dragon_selection_screen.png` | Dark stone hall with three glowing pedestals (red/teal/purple) and dragon statues |
| `medieval_era_bg.png` | Castle on hill, sunset, village below |
| `industrial_era_bg.png` | Smokestacks, gas-lit cobbled street, train, red sky |
| `modern_era_bg.png` | Neon megacity at night, full moon, helicopters |

### `assets/images/ui/` (3)
| File | What it is |
|---|---|
| `fire_dragon_card.png` | Selection card — fire dragon art + "FIRE DRAGON / Strength & Fear" label |
| `ice_dragon_card.png` | Selection card — ice dragon art + "ICE DRAGON / Wisdom & Stealth" label |
| `shadow_dragon_card.png` | Selection card — shadow dragon art + "SHADOW DRAGON / Stealth & Hoard" label |

> ⚠️ The shadow card's "Stealth & Hoard" label currently disagrees with
> `AppConstants.dragonBaseStats` (Shadow's `hoard` is 45, the lowest stat
> for that type). Either re-tune the base stats so Shadow really is a
> hoarder (recommended — the story's Ignarok example dies "with 94 Strength
> and 92 Hoard") or re-generate this card with a different subtitle. See
> the analysis note in chat.

---

## To generate — Scene tiles (24)

Save into **`assets/images/scenes/`** with the exact filename listed. Used
by `EventModel.scene` and `OutcomeModel.scene` to render the parchment-card
artwork. Filenames match the `SceneTile` enum keys (snake_case).

> The current `SceneTile` enum in
> [../lib/core/enums/scene_tile.dart](../lib/core/enums/scene_tile.dart)
> needs to be reconciled with this list — 7 keys to add, 7 to remove. See
> the "Reconciliation" section at the bottom.

### Hatchling stage (4) — ages 0–15

#### `egg_hatching.png`
A speckled dragon egg sits on a bed of dried moss and bones inside a dark
cave. A jagged crack splits the shell; a single tiny glowing eye peers
through. Distant torchlight near the cave mouth. The moment of birth.

#### `first_flame.png`
A tiny startled hatchling dragon, small enough to fit in a basket, has just
accidentally unleashed its breath — a soft glowing burst of ambiguous
element — onto a stack of dried leaves and an overturned wooden bowl. Wide
eyes, body recoiled in surprise. Scorched/iced/darkened ground.

#### `hatchling_hidden.png`
A tiny dragon curled tightly into a narrow rock crevice high in a cave
wall. Below, two human adventurers pass with torches, faces lit by flame,
scanning for treasure. The hatchling's single visible eye gleams.
Heart-stopping stillness.

#### `first_flight.png`
A small dragon stands at the edge of a high cave ledge at pre-dawn, wings
half-unfurled, looking down at a vast misty mountain valley below. Mist
drifts up from the chasm. First terrified, exhilarated leap.

### Adult — Threats (5) — ages 16–99

#### `knights_at_gate.png`
A column of medieval knights with torches and steel approaches a torch-lit
cave mouth at dusk. Banners catch the wind. Distant castle silhouette.

#### `siege_battle.png`
A horde of medieval soldiers with siege engines storms up a mountain path
toward a glowing cave mouth at night. Massive claw marks gouge the stone
around the entrance. Fires, ladders, screams. The dragon's lair is the
target.

#### `rival_dragon.png`
Two silhouetted dragons clash mid-air over a jagged mountain peak under a
storm-lit sky. Lightning flashes. Wings spread wide. Talons locked.

#### `hunter_ambush.png`
Three cloaked figures emerge from forest shadow with crossbows and chains,
eyes glowing in torchlight. Hidden traps and tripwires glint among the
leaves.

#### `military_strike.png`
A formation of stealth jets banks above a neon-lit modern city skyline at
night. Anti-aircraft fire and dragon-fire streak between them. Smoke
trails.

### Adult — Lair (3)

#### `treasure_pile.png`
A vast mound of gold coins, jeweled crowns, ancient weapons, and silk
inside a dim cavern. A single shaft of light illuminates a ruby goblet at
the peak. Glimpses of dragon scale visible in the surrounding shadows.

#### `empty_hoard.png`
A ransacked treasure chamber. Scattered coins, overturned chests, a single
torn banner, scorch marks on the wall. Dust motes in slanting light.
Devastation.

#### `magical_artifact.png`
A glowing crystal staff floats above a stone pedestal inside a dragon's
lair, casting blue-white light. Arcane runes orbit slowly. Cold breath
visible in the air.

### Adult — Social / Encounters (5)

#### `village_meeting.png`
A torch-lit village square at night. Peasants kneel before a wooden altar
piled with grain, gold, and a single live sheep — offerings for the
dragon. A priest reads from a scroll. Fearful faces.

#### `royal_envoy.png`
A single finely-dressed royal herald in gold-trimmed robes approaches the
entrance of a vast cave on a windswept mountain, holding a sealed scroll
with trembling hands. His horse refuses to come closer. Dawn light.

#### `wizard_visitor.png`
An old wizard in deep blue robes leans on a glowing staff inside a dim
cave entrance. A raven perches on his shoulder. His eyes gleam knowingly.

#### `young_thief.png`
A small hooded child crouches behind a treasure chest inside a dragon's
hoard, clutching a single stolen gold coin, eyes wide with terror. Long
shadows from a flickering torch.

#### `cult_worship.png`
A circle of robed cultists in red hoods chant around an altar of bone and
gold inside a vast cavern. They face deeper into the dark, toward a single
massive dragon eye glowing in the shadows. Candle wax pools on the floor.

### Adult — Actions (3)

#### `merchant_caravan.png`
Aerial view from a dragon's height — a small horse-drawn caravan creeps
along a winding mountain road far below at dusk. Lanterns swing. A
wing-shaped shadow falls across the road ahead.

#### `dragon_raid.png`
A dragon's silhouette swoops down over a stone treasury vault, breath
streaming from its maw (ambiguous element). Royal guards scatter and flee.
Coins and gems explode into the air around the vault doors.

#### `alliance_pact.png`
A great dragon's clawed forearm rests on a stone altar across from a
kneeling armored king in golden robes inside a torch-lit cave. A scroll
lies between them. Solemn, ceremonial, dangerous.

### Ancient (1) — ages 100–999

#### `ancient_ruins.png`
Crumbling temple ruins overgrown with vines, half-buried in jungle.
Sunlight spears through broken columns. A massive coiled dragon tail
extends from beneath the rubble, scales catching the light. The dragon
has slept here for centuries.

### Era flavor (3) — world changing around the dragon

#### `factory_smoke.png`
A thick column of black factory smoke rises from a 19th-century town in
the valley, drifting up toward a craggy mountain lair high above. Train
tracks snake closer than they did a year ago. Encroaching civilization.

#### `airship_invasion.png`
A fleet of brass and wood steampunk airships drifts toward a mountain
lair at dusk, harpoons and netting at the ready. Searchlights sweep the
cliff face. A single dragon's eye glints in the cave shadow.

#### `neon_city.png`
A dragon silhouette perches atop a rain-slicked skyscraper at night,
surveying a neon-drenched megacity below. Holographic billboards reflect
off its scales. Police drones approach from the distance.

---

## To generate — Game over fallen dragons (3)

Save into **`assets/images/dragons/`** (next to the existing avatar PNGs).
Used as the centerpiece of `GameOverScreen` when the player's dragon dies.
Each is type-specific to match the player's chosen bloodline.

#### `fire_dragon_fallen.png`
A massive red-scaled dragon lies still on cracked, lava-streaked earth at
dusk. One blackened wing draped over its body. Eyes closed. Embers drift
upward. Broken weapons litter the ground. Distant volcano glow on the
horizon. Death of a fire dragon.

#### `ice_dragon_fallen.png`
A massive pale-blue dragon lies still on a frozen lake under a starry sky.
Cracks in the ice radiate outward from its body. One wing is splintered.
Eyes closed. Snow drifts gently across its scales. The frost crown is
shattered. Death of an ice dragon.

#### `shadow_dragon_fallen.png`
A massive black-violet dragon lies still in a torch-lit cathedral at
night. Purple smoke rises faintly from its closed nostrils, fading. One
claw outstretched. Shattered stained glass on the floor. The violet glow
in its eyes is gone. Death of a shadow dragon.

---

## Generation workflow

For each PNG above:

1. **Open your image generator** (the same one used for `design_refs/`).
2. **Paste the style anchor** at the top.
3. **Paste the prompt body** for the specific image.
4. **Generate** (usually 5–15 seconds).
5. **Save** as the exact filename listed, into the exact folder listed.
6. Verify the aspect ratio is **portrait 3:4** before saving.

Estimated time: ~25–30 minutes for all 27 PNGs (24 scenes + 3 fallen).

---

## Reconciliation with the SceneTile enum

The current `SceneTile` enum at
[../lib/core/enums/scene_tile.dart](../lib/core/enums/scene_tile.dart) has
24 values from an earlier draft. It needs the following changes to match
the catalog above:

### Add (7)
`eggHatching`, `firstFlame`, `hatchlingHidden`, `firstFlight`,
`cultWorship`, `dragonRaid`, `alliancePact`

### Remove (7)
`mountainPass`, `deepCavern`, `forestGlade`, `coastalCliff`,
`fallenDragon`, `woundedDragon`, `agingDragon`

> Note on `fallenDragon`: removed from the SceneTile enum because
> game-over uses **per-type assets** in `assets/images/dragons/`
> (`fire_dragon_fallen.png` etc.), not a single shared scene tile.

After reconciling the enum, re-run `dart run build_runner build
--delete-conflicting-outputs` and `flutter analyze`. Tell me when you want
to do that — I'll handle the code surgery; this doc is the source list it
must match.

---

## Summary

| Category | Count | Folder |
|---|---|---|
| Existing dragon avatars | 10 | `assets/images/dragons/` |
| Existing backgrounds | 5 | `assets/images/backgrounds/` |
| Existing UI cards | 3 | `assets/images/ui/` |
| **New scene tiles** | **24** | `assets/images/scenes/` |
| **New fallen dragons** | **3** | `assets/images/dragons/` |
| **Total new to generate** | **27** | — |

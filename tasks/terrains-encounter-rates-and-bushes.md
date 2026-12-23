---
name: "Terrains: encounter rates and bushes"
description: "The next two parts of terrains-do-what-rm2k-does: a terrain's encounter rate multiplies the steps to a battle, and its bush depth draws the lower part of a character half-transparent"
type: feature
game: vampires-dawn
status: testing
status-changed: 2026-11-01T20:08:30-03:00
created: 2026-11-01T18:15:15-03:00
assignee: taro
author: taro
agents: [Aguará, Carpintero]
links:
  found: [a-bush-on-a-map-with-more-than-four-character-palettes, an-event-in-a-bush-is-drawn-whole]
  part-of: [terrains-do-what-rm2k-does]
---

The two parts left in [`terrains-do-what-rm2k-does`](terrains-do-what-rm2k-does.md)
—"What is left"— that need no vehicles nor 2003 sounds. That task stays
in `testing` with its first part, the damage; this one takes the next
two. taro, on 2026-11-01, in their words, translated, asked to launch
every pending one that could run in parallel:

> Go ahead! All the ones that can run in parallel without leading to
> conflicts that are too complicated to resolve.

**Done**:

* **Encounter rate**: a terrain's rate multiplies the steps to a battle
  as RM2k does it (easyrpg's `Game_Player` encounter steps), on every
  game; Vampires Dawn's sea, at rate 0, never has a battle; the model in
  `rm2k-snes/battle/src/encounters.rs` and the ROM agree, and ABL's
  `tests/tooling/test_encounters.py` says so.
* **Bush depth**: the lower part of a character on a bush terrain is
  drawn half-transparent, as RM2k does; Book of Three's "Water in
  Tylwyth" and Vampires Dawn's forests; captures looked at.

Each part its own commit, red before.

## Log

### 2026-11-01, Aguará: encounter rate: what was done

By Aguará, on 2026-11-01, on branches `aguara-terrain-rates` of
the-advocate and the ports.

* **The model**, `rm2k-snes/battle/src/encounters.rs`: the rows'
  thresholds are the accumulated rate, `row * steps` —`rate_thresholds`,
  words—, and a terrain's rate is a factor in 1/256, `rate * 256 / 100`
  truncated —`factor`—; the chance is `base * factor`, shifted by the
  row's `pmod`, over 256 —`chance`—. With 100 it is the old shift, bit for
  bit. `RATE` is gone; `STEPS_MAX`, 364, is the most steps a word holds
  —the nine games go up to 100—, and past it the converter stops and
  `ChangeEncounterSteps` does not compile.
* **The ROM**, `encounter_step` in `runtime/encounters.s`: the terrain of
  the cell the step goes onto —`hero_terrain`, the damage's—, its rate
  added to `ENC_ACC`, a word that saturates, and one 16x16 multiplication
  by shift and add per step. `terrain_encounter_rate` and
  `terrain_encounter_factor` go next to `terrain_damage`, from the
  mapdata stage. `OP_ENCOUNTER_STEPS` carries words now; the events
  compiler takes `base` and `rate_thresholds` from the battle crate
  instead of its own copy.
* **What the nine games' sea at 0 means**: Vampires Dawn's terrain 10 is
  not passable below, so the hero only walks it where an upper tile lets
  it —1100-odd cells of map 1, like the row of five at (104..108, 6)—.
  **Map 1 is not in the cartridge** —`excluded` in its `advocate.toml`,
  "a stream of map_cells is 147232 bytes"—, so the case is map 396,
  *Strand4 (1)*, whose (18..22, 16) are sea with a passable upper tile.
* **Tests**: ABL's `tests/rpgmaker/test_encounter_rates.py`, the ROM against
  `events.Encounters` step by step on map 5's forest (250) —map 5 has no
  encounters, so it writes them—; the ports'
  `tests/test_vampires_dawn_encounter_rates.py`, five steps of sea at the
  surest chance and none comes up, then grass and one does; ABL's
  `tooling/test_encounters.py` drops "every terrain is worth 100" and checks
  the integer model against the float formula. Red with main's tools:
  `test_encounter_steps` (the thresholds' layout), the rates test (by a
  missing symbol, `ENC_ACC`) and Vampires Dawn's (an encounter on the first
  step of sea). Commits: the-advocate `5034cbdf`, ports `ae86583`, book
  `dc343c0`.

### 2026-11-01, Aguará: bush depth: what was done

By Aguará, on 2026-11-01. easyrpg's `Sprite_Character::Draw`: `bush_split =
4 - depth`, `GetHeight() / bush_split` rows from the feet —10 of 32 at
depth 1, 16 at 2, all at 3— at `(opacity + 1) / 2`, from
`Game_Character::GetBushDepth`, the terrain of the cell the character is
on (which changes as its step begins), 0 while jumping or for one on
another layer than the hero's.

**What the console can do, measured**: its only half opacity is the color
math, and for objects it blends **every** object in sprite palettes 4 to 7.
So the hero's last tile rows go again as 8x8 objects in front of it, over
the same tiles —no VRAM—, in a palette of 4 to 7 that gets a copy of the
hero's in each vblank, and `pic_blend` turns the math on for them when no
picture does. Cost: 4 objects at depth 1, 8 at depth 2, none at 3 (the
whole hero in the copy); one palette; a 32-byte CGRAM DMA per vblank; the
terrain of the hero's cell once per frame; bank 0 from 89 to 86 bytes free
in `test-change-system`, the tightest (three `jsl`s, and `pic_blend`'s off
branch moved out). Depth 1 is 8 rows, not 10: whole tile rows.

**Where the faithful version breaks**: blending only the feet needs either
the characters in palettes 0 to 3 —so the bush refuses on any map whose
characters take more— or a color window plus an HDMA channel per line,
and while a message is up the map's six HDMA channels are taken. Measured
over the built cartridges: The Book of Three's 57 and 84 and Vampires
Dawn's 351 and 435 get it; Tylwyth Teg (56, eight palettes), Vampires
Dawn's 201, 236, 240 (seven) and ABL's 5 (seven) do not. Vampires Dawn's
forests are on its world map, which the cartridge does not carry. Drafts:
[`a-bush-on-a-map-with-more-than-four-character-palettes`](a-bush-on-a-map-with-more-than-four-character-palettes.md)
and [`an-event-in-a-bush-is-drawn-whole`](an-event-in-a-bush-is-drawn-whole.md)
—only the hero does it—; Known issues in the three ports' pages.

Also: every screen opening over the map turns the color math off
(`pano_mode3`): with a bush, or a translucent picture, it stayed on into
the shop, whose arrows are in palette 4.

**Tests**: the ports' `tests/test_book_of_three_bush.py` (map 84, depth 2,
eight objects) and `tests/test_vampires_dawn_bush.py` (map 435, depth 1,
four), with their goldens, red with main's tools; ABL's
`tests/rpgmaker/test_bush.py`, that map 5's forest leaves the feet whole.
Captures, looked at: `/shared/captures/2026-11-01-terrain-bushes/`.
Commits: the-advocate `e1627246`, ports `21b3108` and the goldens
`e0659e1`, book `45895d8`.

#### When merging, and what was run

the-advocate's `aguara-terrain-rates` (`5034cbdf`, `e1627246`, `01e47d1b`)
changes the runtime and four Rust projects —`battle`, `bytecode`,
`events`, `mapdata`—: `just install cartridge battle events mapdata
convert` (`cartridge` and `convert` compile the bytecode's declaration and
those libraries; `screens` and `rm2k-snes-audio` compile them too, but
nothing they write changes). The ports' and the book's branches have
`main` merged.

**Verified** on 2026-11-01 with the branch's tools —those five installed
locally, the runtime the branch's—, on the merged branches: ABL's whole
suite, 1596 passed and 2 skipped (a first round was red on
`test_jumps_between_banks`, `bush_blend` writing registers absolute: fixed
in `01e47d1b`); the ports' `just boot`, 117 passed; the-advocate's `just
test` and `just crate-test` of `battle`, `events`, `mapdata`; `just space`
of ABL's cartridges, bank 0 at 86 bytes in `test-change-system`, the
tightest. **Not covered by any test**: a bush under a tint or a flash
(the copy is taken from `pal_buf` then), depth 3, which no terrain of the
nine games has, a screen opened while in a bush (`pano_mode3` turning the
color math off), and the saturation of `ENC_ACC`.

### 2026-11-22, Carpintero: what to look at

The golden of `tests/test_vampires_dawn_bush.py`, which today's main
still matches (run: 1 passed), and Aguará's before and after of the same
frame (`/shared/captures/2026-11-01-terrain-bushes/`), enlarged 5x.

![Vampires Dawn, map 435 (Level): the hero at the top left, in the poisoned water at (1, 3)](images/terrains-encounter-rates-and-bushes/vd-435-poison-water.png)

![The hero's feet, enlarged: whole without the bush (left), the last 8 rows half-transparent over the water now (right)](images/terrains-encounter-rates-and-bushes/vd-435-feet-whole-and-blended.png)

**What to look at, the bush**: a character on a bush terrain has its
lower rows half-transparent, mixed with the ground: in Vampires Dawn the
poisoned water ("Giftwasser", depth 1, the last 8 rows), in The Book of
Three the "Water in Tylwyth" of the Flooded Cell (map 84, depth 2, the
lower half). Only the hero does it, and not on maps whose characters
take more than four palettes —Tylwyth Teg (56), Vampires Dawn's 201, 236
and 240—, where the feet stay whole: the Known issue.

**Where**: Vampires Dawn's map 435 is deep in a dungeon; the capture
comes from a jump to (2, 3) and one step left. The Flooded Cell in The
Book of Three is the easier one to reach.

**The encounter rate** has no capture: it is how often battles come.
To try it, walk Vampires Dawn's sea where an upper tile lets the hero
step on it —map 396, Strand4 (1), cells (18..22, 16)—: no battle comes
there, however long you walk; on grass they come as before.

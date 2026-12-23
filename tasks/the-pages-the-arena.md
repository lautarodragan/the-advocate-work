---
name: "The pages: the arena's weapon SP, backdrops and an inn"
description: "ABL's battle-113, battle-113-in-7 and inn-after-battle become the arena's: a weapon with sp_cost and the enemy's SP turn by turn, the 'place' battle backdrop and its fallback, and an inn on a map with an event drawn into the background"
type: test
game: test-game
status: done
status-changed: 2026-12-07T02:28:54-03:00
created: 2026-11-30T14:54:14-03:00
assignee: taro
agents: [chaja]
author: hornero
links:
  part-of: [abl-s-release-test-pages-leave]
---

The A cases of [`abl-s-release-test-pages-leave`](abl-s-release-test-pages-leave.md) that need the arena: `battle-113` (`test_ag7_and_the_plant.py`'s battle and `test_battle_scene_drawing.py`), `battle-113-in-7` and `inn-after-battle` (`test_grid_top.py`). The table there says what each page does.

## Log

### 2026-11-30, Chajá: the plan

Started from the-advocate `299cce8a` and the ports `c6031495`, on
`chaja-pages` in both. Read against the test game:

* **A weapon's `sp_cost` per attack is already there**: the Armorer's
  `test_battle_weapon_past_255.py` charges the Steel Gauntlet's 3 SP on
  every attack, moved from A Blurred Line this morning. What is missing of
  `battle-113` is an enemy whose SP runs out —its skill paid turn by turn,
  and not chosen once it cannot pay— and a skill on all the enemies cast
  with an SP weapon in hand, which charges the skill's SP and not the
  weapon's. A new fighter at the arena's column 39, the Conjurer: Kael
  gets the Gauntlet and Firestorm, and the Coven, troop 23, is an Imp
  (enemy 17) whose Hex (skill 68) costs 8 of its 24 SP, and a Wasp. No
  new item, so the camp's junk dealer and the Ladle do not move.
* **The "place" backdrop on a map that names one**: the Sentry already
  fights so in the arena (`battle-sentry` looks at its screen); nothing
  reads `SCN_BACKDROP`. A test of `test_battle_scene.py` does.
* **The fallback, and the inn**: one new map, 52, the Inn, for both. It
  needs a single terrain whose backdrop no battle of the cartridge asks
  for; the Exterior's terrains are all grass but in the showcase's ChipSet
  entry, so the Inn is on that entry, paved with its tile of terrain 2,
  and terrain 2 gets a backdrop of its own, `Tavern`, ours. A pest in
  the inn —a Wasp, troop 24, with the "place" backdrop— draws the
  replacement, which the project file has to name now: `Ruins`. And the
  Inn is in `baked_events`, with a still event that changes pose drawn
  into its background, and an innkeeper with `ShowInn`.
* What stays in A Blurred Line: `battle-113` (`test_cores` and
  `test_display_accesses` ask for it) and `test_ag7_and_the_plant`'s
  "Components" list, which is AG7's common event 37; `test_grid_top`'s
  two maps of Lashe City. `battle-113-in-7` and `inn-after-battle` go.

### 2026-11-30, Chajá: the Conjurer, the Sentry's backdrop and the Inn

Numbers used, all of mine: switch 1821 (the Inn's cupboard), map 52 (the
Inn), skill 68 (Hex), enemy 17 (the Imp), troops 23 (the Coven) and 24
(the Pest). No variable, no item: the Gauntlet, item 301, was already
there, so the junk dealer and the Ladle do not move.

* **The Conjurer**, the annex's column 37: the Gauntlet and Firestorm for
  Kael, and the Coven. `test_battle_sp.py`: the Imp's SP after every turn
  is 24 less 8 per Hex so far, three Hexes and then something else, each
  Hex in its range and halved on a defender —tried seed by seed until a
  battle shows the three and an action after—; Firestorm with the
  Gauntlet asks no target, hits both and costs its 20 and not 23, and
  three attacks afterwards 3 each.
* **The Sentry's backdrop**, `test_battle_scene.py`: `SCN_BACKDROP` is
  the number of `Arena`, the arena's node's. The numbers are
  `battle.game_backdrops()`, the converter's rule read again from the
  dump, as A Blurred Line's harness did.
* **The Inn**, map 52, `test_inn.py`. The only terrains with a ChipSet
  table are the showcase's entry, 2, so the Inn is on it, paved with its
  tile 5001, terrain 2, which gets `Tavern`, a backdrop of ours drawn by a
  script. A tile event on that entry went above the hero —every upper tile
  ★—, and a CharSet's chest stayed an object —what it draws past its cell
  changes with its pose—, so upper tiles 61 and 70, which the showcase does
  not use, lose their ★ and are the cupboard's two poses: Wally draws it
  into the background (`map 52: 1 still event(s) drawn into the
  background`). `fallback_backdrop` goes from `"none"` to `Ruins`: the
  converter demands one once a battle can need it. The tests: the pest's
  battle has the Tavern's number and its clean backdrop is the Swarm's,
  byte for byte —the Ruins—; the cupboard opened, a battle, and its cell
  holds the open block and no run waits; the greeting with its gold
  window, before and after the battle, goldens. The inn's terms are new
  in the database: the first try had a space too many —easyrpg's
  `CommandShowInn` puts one between each part—.

### 2026-11-30, Chajá: verified, and what stays

#### What was run

* The test game, whole, in the-advocate's `chaja-pages` with the global
  tools (no Rust touched): **1367 passed, 47 skipped, 1 xfailed**; no old
  golden moved. `release/test-game.sfc` md5
  `0501ddd64dde06630c697294be6684ba`. The four new goldens, snes9x and
  bsnes alike, are in their own commit (`85559263`), and side by side in
  `/shared/captures/2026-11-30-pages-arena/`.
* A Blurred Line on the ports' `chaja-pages` (`f98dacd3`), `just
  cartridges` and then `just tests`: **828 passed, 2 skipped** —835 less
  the seven tests that left—. `release/abl.sfc` md5
  `0109af586ee9851959407d5de3293c06`.
* The book, `chaja-pages` (`55c94b4`): the enemies' AI divergence, the
  inn's gold window and `internals/the-msu-file.md` cite the test game's
  tests. No link was touched.
* `main` had not moved in any of the four repos: nothing to merge.

#### What stays in A Blurred Line

`battle-113`, for `test_cores.py`'s plant battle and
`test_display_accesses.py`, and `test_ag7_and_the_plant.py`'s
"Components" list, AG7's common event 37 (C). `test_grid_top.py`'s Lashe
City maps, with no page. The harness's `scene.replacement()` went:
nothing called it any more.

#### What no test covers

The fallback with MSU-1 —the Tavern read from the `.msu`— is not run: the
suite has no `.msu` for `release`. The `M_TERRAIN_PLANE` branch is run;
the per-cell one, for a map of several terrains, is not, here or before.

When merging: nothing to install, no Rust touched.

### 2026-12-07, Hornero: its captures moved

At taro's word, every capture folder of the move of ABL's tests into the
test game is now under `/shared/captures/test-migration/`, with the same
folder names.

### 2026-12-07, Hornero: done

Closed by taro, who looked at the move's goldens and captures: what
matters is that the tests were moved. The capture folders went with it.

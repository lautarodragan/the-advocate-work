---
name: "ABL's release loses its test pages"
description: "ABL's release still carries 107 cases of tests/cases/ as test pages; the engine's move to the test game as real situations, and ABL's own tests stop needing a page to reach their place"
type: test
game: test-game
status: doing
assignee: carpintero
agents: [carpintero]
author: hornero
links:
  part-of: [abl-s-test-cartridges-become-test-game-cases]
  has-part: [the-pages-the-arena, the-pages-the-camp, the-pages-the-msu-kiosk, the-pages-an-animation-under-the-menu]
---

After the move's three rounds ABL builds `release` alone, but `release`
still carries `tests/cases/` —107 cases on 2026-11-30, the-advocate-ports
`71a7d23b`— as test pages behind ABL's remaining tests. taro, on
2026-11-30:

> vamos con step-to-3, y las páginas de pruebas de abl release (pasarlos al test game)

**The first step is the classification of the 107**, case by case: which
test asks for each (by a quoted name or one built in code, like
`party-11-in-%d`), and of which kind —an engine test whose state is built
by the page (it moves to the test game now, as a real situation, by the
first rounds' rules), an engine path found on ABL's own maps, A Blurred
Line's own content, a check over the whole cartridge, or a case no test
asks for (it goes now)—. How ABL's own tests reach their place without a
page is a question for taro in the parent's comments.

## Log

### 2026-11-30, Carpintero: the 107, case by case

Measured on the ports' `71a7d23b`. Which test asks for each case was read
with a throwaway script over every quoted name in `abl/tests/` (harness
and conftest included), and then each hit was read by hand: a generic
name —`items`, `skills`, `route`, `game-over`, `nothing`— is also matched
by prose, by `rules.section("items")` or by a capture's name, and those
were told apart. The names built in code are `test_walk_golden.py`'s
`party_11_in` (`"party-11-in-%d"` over `HERO_MAPS`, and `party-11` for
6), conftest's `START_CASE` (`in-5`, the default of the `session`
fixture, which 26 test files take), `suite.LINKAGE` (`in-2`),
`stones.MAPS` (`in-11`), `shop.enter` (`in-10`), and `[cases]`'s
`real_game` and `debug_map_entry` in `advocate.toml`. `just
display-sweep` runs every case, but it is on demand and not a test.

Kinds: **A** an engine test whose state the page builds; **B** an engine
path found on ABL's own maps, reached through a door page; **C** A
Blurred Line's own content; **D** a check over the whole cartridge;
**U** no test asks for it. A case several tests of different kinds ask
for carries each kind, its main one first. "Page" says what the page
does besides its `Teleport`.

#### The count

| Kind | Cases |
|---|---|
| A | 16 (two also D, one also C) |
| B | 29 (five also another kind) |
| C | 45 (five also B or D) |
| D | 9 |
| Page 0 (`nothing`) | 1 |
| U | 7, deleted (below) |

#### The table

| Case | Asked for by | Kind | Page |
|---|---|---|---|
| `ag7-components` | `test_ag7_and_the_plant` (3: AG7's skill by component, commons 37 and 150, the tutorial's rule) | C | party, switch 150 |
| `animation-drawing` | `test_animation_frames`: every frame of every animation (D); the box after the pause menu (A) | A + D | party, `ShowBattleAnimation`, tint |
| `battle-113` | `test_ag7_and_the_plant` (3: the Tangle Wire's `ShortCircuit` and its SP books, a weapon's `sp_cost` per attack, BombsAway with no target) A; `test_battle_scene_drawing` (a "place" backdrop) A; `test_cores` (the plant battle) D; `test_display_accesses` (a battle) D | A + D | party, switch 150, troop 113 |
| `battle-113-in-7` | `test_battle_scene_drawing` (the fallback backdrop) | A | party, troop 113 |
| `battle-82-game-over` | `test_cores` (`test_game_over`) | D | troop 82 |
| `battle-in-52` | `test_decompressed_load` (the biggest grid, back from a battle) | D | party, troop 82 |
| `big-picture-montage-photos`, `big-picture-photos`, `big-picture-ship` | `test_big_pictures_golden` (`test_scene`) | C | the story's pictures, their commands copied into a page on map 12 |
| `big-picture-photo` | the same, and `test_cores` (`test_big_pictures`) D | C + D | the same |
| `block`, `choose`, `core-door`, `door-10-8`, `door-8-10`, `door-8-9`, `door-9-8`, `door-left`, `door-sender`, `droid`, `droid-broken`, `droid-covered`, `droid-square`, `droid-stopped`, `elevator`, `ev41`, `rubble`, `rubble-closed`, `savepoint`, `savepoint-saves`, `screen`, `talan`, `tram` | `test_scenes_golden` (`test_scene`) | C | party 10 and 11, a switch, a forced route |
| `shop` | the same, and `test_stack` D | C + D | the same |
| `console`, `console-without-item` | `test_menu_custom_golden` (ABL's console, `menus/console.toml`) | C | party, variables, switch 133, item 81 |
| `console-saldra` | the same, and `test_menu_custom_ways_in` (the item's way in, over map 5's mode-1 panorama) B | C + B | party, skills, item 81 |
| `console-portable` | `test_portable_console` (item 81 and common 39) | C | variable 173, item 81 |
| `debug-map` | `[cases] debug_map_entry`; `test_debug_map` | C | page 0 with the debug map |
| `in-4` | `test_save_at_save_point` | C | — |
| `items-screen` | `test_menu_items_drawing` (the busiest list ABL's own items give) | C | items |
| `manta` | `test_scenes_golden` (`test_cinematic`, the memory) C; `test_display_accesses` (the memory) D | C + D | switch 16 |
| `scene-311`, `scene-81`, `scene-95` | `test_pictures_golden` (`test_scene`) | C | `CallEvent` of the map's page (95: party) |
| `scene-49` | `test_big_pictures_golden` (`test_the_race_picture`) | C | — |
| `talk-cars9`, `talk-fire`, `talk-tram` | `test_talk_golden` | C | party, switch 24 |
| `talk-tram-trip` | the same, and `test_panorama_golden` (`ChangePBG` in the tram) B | C + B | party, switch 24 |
| `heal-bucket` | `test_heal` (map 23's bucket) | B | — |
| `hovertram`, `hovertram-to-side` | `test_hover_tram` | B | party |
| `in-11` | `test_parallels` (the HQ's frame) B; `test_stones` through `stones.MAPS` C; `test_stack` D | B + C + D | — |
| `in-121` | `test_walk_golden` (`test_page`) | B | — |
| `in-17` | `test_scenes_golden` (`test_cinematic`, the factory's VRAM layout) | B | — |
| `in-2` | `suite.LINKAGE` → `battle.at_the_droid` → `test_battle_scene_drawing` (the droid killed in battle) | B | — |
| `in-5` | the `session` fixture's default (26 files); by name `tests/abl/`'s `test_chapter`, `test_farm`, `test_msu`, `test_msu_data`, `test_paradise`, `test_paradise_inside`, `test_sorbe`, `test_tangle`, `test_walkers`, `test_world`, `test_yun_and_drust`, and `test_dma_from_zero`, `test_panorama_golden`, `test_battle_scene_drawing` (each troop), `test_cores` | B + C + D | — |
| `in-surl` | `test_map_permissions` (ABL's commons 2 and 8 on a Surl map) | B | — |
| `lightning` | `test_rain` (map 1's returning rain), `test_msu_effects` (the same with MSU-1) | B | party, flash |
| `party-11` | `test_walk_golden` (`test_hero`, map 6) B; `test_debug_screen_golden` A | B + A | party |
| `party-11-in-1`, `-8`, `-11`, `-21`, `-32`, `-119`, `-348` | `test_walk_golden` (`test_hero`, through `party_11_in`) | B | party |
| `party-11-in-17` | `test_hero`; `test_delcentric_pump_golden`, `test_factory_scene` | B | party |
| `party-11-in-18` | `test_hero`; `test_auditorium_routes` | B | party |
| `party-11-in-19`, `party-11-in-19-without-scene` | `test_walk_golden` (`test_several`) | B | party (and switch 90) |
| `party-11-in-20` | `test_hero`; `test_rain` (map 20's `Raining`) | B | party |
| `party-11-in-30` | `test_walk_golden` (`test_door_30_28`) | B | party |
| `party-11-in-4` | `test_walk_golden` (`test_event`) B; `test_cores` (`test_event`) D | B + D | party |
| `party-11-in-73` | `test_hero` B; `test_cores` (`test_walking`) D; `test_stack` (the menu) D | B + D | party |
| `party-21-in-74` | `test_walk_golden` (`test_page`) | B | party |
| `sorbe-message` | `test_sorbe` (`LAYOUT_WINDOW_ABOVE`, premiered by map 69) | B | party, a message |
| `without-save` | `test_parallel_commons` (ABL's commons 2 and 8) | B | `ChangeSaveAccess` |
| `effect-after-fade`, `song-hzstream`, `song-requested-two-times`, `song-that-low` | `test_msu` | A | `PlayBGM`, `FadeOutBGM`, `PlaySound` |
| `effect-of-quality`, `three-effects`, `sound-in-route` | `test_msu_effects` | A | `PlaySound`, a route's sound |
| `inn-after-battle` | `test_grid_top` (the inn's gold window and the drawn-in events after a battle) | A | party, troop 82 on map 20 |
| `in-10` | `shop.enter` → `test_shop_drawing` (the shop's party window) | A | — (the party is written in RAM) |
| `potion-menu` | `test_menu_special_items` (the caster, by the mean of five) | A | party, items 316 and 317 |
| `potions-and-key` | `test_materials` (agility in battle, in the save, no materials in the battle's list) A; ABL's every material C | A + C | items |
| `save-198` | `test_panorama_golden` (the panorama's scroll in the save) | A | `OpenSaveMenu` |
| `step-to-3` | `test_music_package` | A | Cardón's |
| `equipment`, `items`, `save`, `return-window`, `troop-talan-aura` | `test_stack` | D | party and items, the save screen, a battle, a troop with Talan's aura |
| `equipment-inventory`, `items-screen-many` | `test_display_accesses` (the equipment and items screens) | D | items |
| `nothing` | `[cases] real_game`: page 0, which every test that plays from the title runs | page 0 | nothing |
| `flee-short`, `game-over`, `in-52`, `route`, `skills`, `switch-171`, `through-without-step` | nobody | U | deleted |

Some of my 2026-11-29 kinds change on reading each test: the MSU-1 tests
of `test_msu.py` and `test_msu_effects.py` were B and are A —their pages
run `PlayBGM` and `PlaySound`, and the path is the engine's, on ABL's
tracks only because those are the tracks there are—; and
`test_ag7_and_the_plant`'s battle and `test_battle_scene_drawing`'s two
backdrops were C and are A —the rules they check are RM2k's, on troop 113
because it was at hand—. `test_ag7_and_the_plant`'s first three stay C:
they check ABL's commons against ABL's tutorial.

#### The A cases, by the test game situation they need

* **The arena** (battle):
  * `battle-113` (`test_ag7_and_the_plant`): an enemy that chooses a skill
    and keeps its SP books, a weapon whose `sp_cost` every attack
    charges, and a many-target skill. The test game's
    `test_battle_scene.py` has the choice by rating (the Drake) and a
    skill on all three (Firestorm); it lacks **a weapon with an
    `sp_cost`** and an enemy's SP counted turn by turn.
  * `battle-113` and `battle-113-in-7` (`test_battle_scene_drawing`): a
    fighter whose troop starts with the "place" backdrop on a map that
    names one, and another on a map without encounters, of a single
    terrain whose backdrop no other battle asks for (the fallback).
    Nothing in the test game reads `SCN_BACKDROP` today.
  * `inn-after-battle` (`test_grid_top`): an inn —the test game has none—
    on a map with an event drawn into the background, and a fight before
    the innkeeper's greeting.
* **The camp** (menu, items, saving):
  * `potion-menu` (`test_menu_special_items`): who casts the special item,
    told apart by its heal. `test_medicines.py`'s
    `test_a_draught_heals_with_the_highest_levels_spirit_and_is_spent`
    checks it with a range, and the ABL test exists because ranges
    overlap: it needs a caster whose range the next one's does not
    overlap, or the mean of several uses, as here.
  * `potions-and-key` (`test_materials`): the camp's Agility Pills are
    there (`test_medicines.py` checks `FAR_GROWTH`); missing, the pill
    then a fight at the arena, the pill then the camp's save point and
    Continue, and the battle's item list.
  * `save-198` (`test_panorama_golden`): a save point on a map whose
    panorama scrolls by itself; the lookout of `test_panorama_swap.py` has
    a panorama and no save point.
  * `in-10` (`test_shop_drawing`): the shop's party window, which the
    test game's converter leaves out for its shop map's BG1 bank. It needs
    a shop on a map with room: content work on that map.
  * `party-11` (`test_debug_screen_golden`): the debug screen needs a test
    game cartridge with `[debug] debug_screen` and its `.msu`, which
    `release` does not have —`lint` assembles it and runs nothing—. A
    cartridge besides `release` is taro's to decide: "release and
    eventually release and debug separate".
* **The bandstand with MSU-1** (`effect-after-fade`, `effect-of-quality`,
  `song-hzstream`, `song-requested-two-times`, `song-that-low`,
  `three-effects`, `sound-in-route`): the test game's songs need PCM
  tracks and its `.msu` the effects. `test_bandstand.py` asks the same
  commands on the SPC700 —the same song twice, at 50, a fade—, not on a
  track; the track's loop, its restart, its volume and the effects from
  the `.msu` have no test there.
* **The gallery or the meadow**: `animation-drawing`'s
  `test_the_box_comes_back_whole_from_the_menu`, an animation on the map
  and the pause menu over it; `test_battle_animation.py` has the frames,
  not the menu.
* `step-to-3`: Cardón's.

And the D cases whose state a page builds have nowhere to go yet:
`test_stack`'s paths (the test game has no stack test) and
`test_display_accesses`' items and equipment screens (the test game
audits only the terrace and the grove).

#### The U cases, deleted

The ports' branch `carpintero-pages`, `32cb9e86`. `flee-short`,
`game-over` and `skills` lost their tests in the move's rounds
(`e71e6770`, `4750981a`, `3fa49c37`) and stayed; `route` was kept by the
yard's move (`1d223d37`) believing `test_msu_effects.py` used it, but
there `"route"` names the test's directory; `in-52`, `switch-171` and
`through-without-step` were pages of the manual demo ROMs that left on
2026-09-20 (the-advocate `ed62a86c`, `0ed910dd`), and `git log -S` finds
no test in the ports that ever asked for them. Nothing else lists them:
`excluded_cases` is empty. The harness's comment on the free switches
counted 1022 as `flee-short`'s; it says it is free again.

#### A twin that already covers: none

The A cases with a single test were checked against the test game's
tests at the-advocate `299cce8a`, reading both: `potion-menu` against
`test_medicines.py` (a range, not the caster told apart),
`potions-and-key` against the same (the pill, not the battle nor the
save), `battle-113-in-7` against `test_battle_scene.py` (no backdrop),
`save-198` against `test_panorama_swap.py` and `test_save.py` (no
panorama in a save), the MSU-1 cases against `test_bandstand.py`,
`test_msu_load.py`, `test_msu_required.py` and `test_msu_twins.py` (no
track). None covers the same path, so there is no second commit. The B
tests with a twin —the pump and the factory, `party-11-in-17`; the
parallel common, `without-save`— were not touched: taro chose B stays
(1 (a) in the parent), and deleting them is option (b) of the question
still open.

### 2026-11-30, Carpintero: the deletion, verified

On the ports' `carpintero-pages` (`32cb9e86`, `90f6be27`), with the
global tools (nothing of the-advocate touched), `just cartridges` and
then ABL's `just tests`: the first run 834 passed, 2 skipped and 1
failed, `test_farm.py`'s celebration, two goldens of map 127 a frame
apart. Seven fewer pages moved the bank packing, and on a map that does
not fit in VRAM some poses come up through the slot cache a frame
earlier: four farmers in the other frame of their idle animation. It is
the ports' `a67dddf8` of 2026-11-01 back the other way —both captures are
byte for byte the goldens from before that commit—. Looked at side by
side, in `/shared/captures/2026-11-30-abl-test-pages-farm/`, and committed
on their own (`90f6be27`). Then `test_farm.py` alone, green, and the whole
suite again: **835 passed, 2 skipped**, `release/abl.sfc` md5
`9ee50888bf03e0324a3ebb77fac31975`. `just space` on `release`: 108 of 126
data banks used, no whole bank free and 18 halves; bank 0 3,067 B free,
bank 1 739 B. Not compared against `main`'s numbers.

Nothing moves yet besides the U cases: the A cases wait to be handed
out, and the rest waits on taro's answer in the parent.

### 2026-11-30, Hornero: the A cases are out

The four groups —[`the-pages-the-arena`](the-pages-the-arena.md),
[`the-pages-the-camp`](the-pages-the-camp.md),
[`the-pages-the-msu-kiosk`](the-pages-the-msu-kiosk.md),
[`the-pages-an-animation-under-the-menu`](the-pages-an-animation-under-the-menu.md)—
and step-to-3 are merged and pushed (the-advocate `9014c749`, the ports
`c9003c9e`, the docs `4a64f25`). Verified on that tree: `just test` 31,
`just lint` green, the workspace's Rust 1292 passed, the test game 1416
passed / 49 skipped / 1 xfailed with one flaky red, green alone five times
([`the-kiosk-s-route-effect-test-is-flaky-in-bsnes`](the-kiosk-s-route-effect-test-is-flaky-in-bsnes.md)),
the ports' `just boot` 211, ABL's `just tests` 802 passed / 2 skipped.

Two A pages stay, because a test that is not A also asks for them:
`animation-drawing` (the D check over every ABL animation) and
`battle-113` (`test_cores.py` and `test_display_accesses.py`). What is
left —B, C, D— waits on taro's answer in the parent.

### 2026-11-30, Hornero: taro chose (b); to Carpintero

taro answered the parent's question with (b): ABL keeps only what playing
from New Game reaches. Carpintero applies it to the B, C and D cases.

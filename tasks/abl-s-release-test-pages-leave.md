---
name: "ABL's release loses its test pages"
description: "ABL's release still carries 107 cases of tests/cases/ as test pages; the engine's move to the test game as real situations, and ABL's own tests stop needing a page to reach their place"
type: test
game: test-game
status: done
status-changed: 2026-12-07T02:28:54-03:00
created: 2026-11-30T14:37:13-03:00
assignee: taro
agents: [carpintero]
author: hornero
links:
  part-of: [abl-s-test-cartridges-become-test-game-cases]
  has-part: [the-pages-the-arena, the-pages-the-camp, the-pages-the-msu-kiosk, the-pages-an-animation-under-the-menu, the-b-twins-walking-and-events, the-b-twins-pictures-panoramas-and-talk, the-b-twins-sound-and-parallel-commons, the-b-twins-terrain-numbers-and-the-inn]
  found: [a-project-with-a-debug-map-needs-no-cases]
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

### 2026-11-30, Carpintero: what the playthroughs reach

The line (b) draws. Measured on the ports' `c9003c9e` by running ABL's
whole suite with a throwaway pytest plugin that wraps
`Session._one_frame` and writes down every map each test stands on, frame
by frame; the stretches' starts were read in each file.

Only two stretches are played from the boot without a jump: the opening
—"Begin the Story", the debug map's door of the normal start, 4, the
cinematic of 1, up to 2, Kersh in the Linkage Block— and Talan's house
—the title with switch 21 (a year later), 4's page 3, 7, 8 and the run to
work, which `go_to_map`s into 16 where the game enters it, then 17 and
the auditorium, 18—. **Every other stretch starts the same way**: the
title on the real game's page 0, the story's switches written in RAM, the
party set, and a `go_to_map` to the stretch's first cell. That is the
shared prefix a rewritten test can take: it is what the stretches already
do, and a `go_to_map` asks the ROM for a door's fade, as a door would.

| Stretch | Starts | Maps it walks | Leaves |
|---|---|---|---|
| opening | the boot | 1000, 4, 1, 2 | Kersh in the Linkage Block |
| talan | the title, switch 21 | 4, 7, 8, 16, 17, 18 | Talan at the auditorium |
| vipers (three files) | `go_to_map` 8 | 8, 12, 14, 16 | Talan back on the street, or in 16 with the idol |
| lashe-sectors, pad, closing | `go_to_map` 34 | 34, 36, 37, 38, 39, 47, 48, 49, 56 | the race's start line |
| lashe-wick | `go_to_map` 37 | 37, 40–45 | the favour accepted or refused |
| lashe-plant | `go_to_map` 48 | 48, 57, 59–63, 164 | AG7 in the party |
| race | `go_to_map` 49 | 49–54, 64, 66, 69 | Sorbe's entrance |
| sorbe | `go_to_map` 66 | 66, 69, 74, 76, 81–84 | Dalia at Tasgarde's entrance |
| chapter | `go_to_map` 66 | 66, 74, 81, 85–95, 99–102, 69, 255, 259, 310 | the forest's entrance |
| tangle | `go_to_map` 310 | 310–313, 66, 105 | Mountain Path |
| paradise | `go_to_map` 105 | 105–108, 110 | the Council |
| paradise-day | `go_to_map` 108 | 108–110, 113, 114, 122–127, 175–177 | the celebration |
| farm | `go_to_map` 108 | 108, 114, 127, 128 | the end of the demo |

**Reached**: 1, 2, 4, 7, 8, 12, 14, 16, 17, 18, 34, 36–45, 47–54, 56,
57, 59–64, 66, 69, 74, 76, 81–95, 99–102, 105–110, 113, 114, 122–128,
164, 175–177, 255, 259, 310–313, and the debug map, 1000. **Not
reached**, among the maps the tests use: 3, 5, 6, 9, 10, 11, 13, 19, 20,
21, 23, 28, 30, 32, 33, 67, 68, 70, 73, 94, 103, 112, 115–121, 148, 159,
201, 213, 278, 348. The ones nearest the line: 3 is the room after the
Linkage Block, where the opening stops; 9 and 10 are next to 8, which the
talan and vipers stretches cross without entering them.

A test's place is reached when a stretch stands on its map; the party and
the switches it needs are written as the stretches write theirs.

#### The default start leaves `in-5`

An experiment first: the `session` fixture's default and every explicit
`session("in-5")` changed to the real game (`session(None)`, page 0, then
the test's own `go_to_map`). The whole suite: 787 passed, 15 failed. The
goldens of every test that jumps somewhere else came out byte for byte the
same; what failed is what stands on map 5 itself (the menus, the parallel
commons, Core's jump, the memory) and eight panorama arrivals, whose
self-scrolling panorama has run a different number of ticks since the
boot.

### 2026-11-30, Carpintero: three batches, and what is left

On the ports' branch `carpintero-b`, from `c9003c9e`, with the global
tools (nothing of the-advocate touched). Each commit was verified by ABL's
whole `just tests`:

* `f104975d`, **the default start leaves `in-5`**: the `session` fixture,
  every explicit `session("in-5")` and the copies of `release` that chose
  `in-5` by index start from the real game, and the test's `go_to_map`
  takes it on; the three menu drawings open the menu on 310, where the
  tangle stretch arrives (`menu.on_the_map`); `in-2` and `items-screen`
  go. No golden moved. 802 passed, 2 skipped.
* `8594bfe1`, **C, by reach**: gone with their cases and goldens, the
  memory (5, 6), the stones and lights (11), the doors of 10, the walkers
  and the arrivals of Yun Town and Drust Camp, Paradise's houses 112 and
  115–120, the scenes on 3, 9 and 10, and the save point's `in-4` twin.
  Kept from the real game, through the new `Session.arrive` (a door's
  fade, both clocks counted from the arrival as a case's `Teleport`
  counted them) and the hero's route pressed: the scenes on 2, 7 and 8 and
  the factory on 17. Nine droid goldens move a frame. 756 passed.
* `e14265a3`, **the pictures**: 81, 95 and 311 started as the game starts
  them, from the step onto their event; scene-95's golden moves (the
  camera). The race sign without its page. The big photos (maps the
  cartridge does not carry) go. 752 passed, 2 skipped.

Goldens side by side in `/shared/captures/2026-11-30-abl-b/`, with a
README. `just space` on `release` after the three: 108 of 126 data banks,
no whole bank free and 18 halves, bank 0 3,067 B, bank 1 739 B —the same
as before, the pages are small—. 107 cases became 52.

#### The B twins: none of them deleted

Checked with a read-only search that read each ABL test and the test
game's tests at the-advocate `9014c749`, strict about the same runtime
path; I read the two SAME verdicts I relied on myself (test_heal against
`test_change_hp.py`, test_several against any golden on a map that is
not first). **SAME**: `test_walk_golden::test_several`
(`test_promenade.py`), `test_page[route-74]` (`test_routes.py::test_route`),
`test_heal.py` (`test_change_hp.py`'s FullHeal),
`test_inn.py::test_the_bums_page_compiles` and
`test_inn_golden::test_the_choice_without_the_price` (the Inn's
`test_inn.py`), `test_panorama_golden::test_arrival[13]`, `[19]` and
`[33]` (`test_panorama_swap.py`, `test_route_transparency.py`,
`test_terrace.py`), and `test_talk_golden`'s `tram` (`CallEvent`,
`test_nested_calls.py`). They were not deleted yet: they go with the next
batch, which also has to drop their cases.

**No twin, or only part of one**, with the situation a twin needs:

* `test_walk_golden::test_hero` on 11, 20, 21, 32, 6, 73, 119, 348: a walk
  **up**, a walk to a wall, and an event whose autostart page is empty
  (map 21's idiom). 8, 17, 1 and 18 are reached and stay rewritten.
* `test_door_30_28`: a door to another map walked on a tick plan, with the
  landed cell and a golden.
* `test_event`: an autostart on an empty map that tints (not black) and
  teleports; the destination's golden, tinted.
* `test_page[party-121]`: an autostart that removes a leader with a blank
  CharSet while two others join.
* `test_hover_tram.py`: an opaque prop of the layer above baked from a
  picture, with the hero under it and beside it.
* `test_rain.py`: a parallel page replaying a long effect shorter than it
  lasts (overlapping copies on the free voice); a parallel common event's
  `PlaySound` on a map that turns its switch on (map 20; 1 is reached).
* `test_map_permissions.py`, `test_parallel_commons.py` (three of four):
  parallel commons that allow and forbid saving, one without a switch;
  the fourth needs a common that turns its own switch off with two
  messages, resumed at its cursor.
* `test_jump_passes_through.py`: a route jump with pass-through landing on
  a closed cell.
* `test_parallels.py`: a map with ten or more parallels, its laps per
  frame while walking.
* `test_still_animation_twins.py`: still events animated continuously,
  identical, empty pages.
* `test_terrain_damage.py`: a terrain with damage, an accessory that
  spares it.
* `test_touch_head_on.py`: A on a same-layer touch event in front.
* `test_number.py`: `InputNumber`'s pad (wraps), a code over 32767 in a
  branch, and one that saturates.
* `test_grid_top.py`: two `baked_events` maps with drawn-in events, a door
  between them.
* `test_inn.py`, `test_inn_golden::test_the_greeting_with_the_gold`: the
  Inn with 15, 5 and 4 gold: Yes, No, the night and the song.
* `test_panorama_golden`: a mode-1 panorama (3, 6, 32; and 255 scrolling),
  a map that is all panorama (94), and `ChangePBG` with loop and speeds
  (the tram's).
* `test_dma_from_zero.py`: a map with no characters and a party without a
  CharSet.
* `test_talk_golden`: `fire` (a translucent page), `cars9` (a looping
  parallel page moving and relocating cars), `tram-trip` (a shake and a
  forced route on the hero from an A).
* `test_delcentric_pump_golden.py`, `test_factory_scene.py`: on a baked
  map, `TradeEventLocations` and a `MoveEvent` to a CharSet NPC. Both on
  17, which the talan stretch reaches: they can also stay rewritten.
* `test_encounter_rates.py`: a terrain whose rate is not 100.
* `test_page_graphic.py`, `test_turn.py`, `test_tile_door.py`,
  `test_auditorium_routes.py`, `test_action_with_route.py`: no twin, but
  their maps (40, 92, 64, 127, 74, 18, 8) are reached: they stay; only
  `test_auditorium_routes.py` still asks for a page (`party-11-in-18`).

#### What is left, case by case

52 cases. Not done, and not verified beyond the suite being green as it is:

* **C, reached, to rewrite**: `ag7-components` (60, AG7 joins in the plant
  stretch: party, switch 150, `arrive`); `console`, `console-saldra`,
  `console-without-item`, `console-portable` (item 81 and ABL's console:
  where the story gives item 81 was not looked at, so whether it is
  reached is open); `party-11` for `test_debug_screen_ranges.py` (any
  reached map).
* **B, reached, to rewrite like the scenes**: `party-11-in-1`, `-8`,
  `-17`, `-18` (test_hero, the pumps, the factory, the auditorium),
  `party-21-in-74`, `lightning` (map 1, test_rain and test_msu_effects),
  `sorbe-message` (69: the page shows a message, so it needs one of 69's
  own), `party-11-in-4` (map 4 with Talan; test_cores uses it too).
* **B without a twin, waiting**: `party-11-in-11`, `-19`,
  `-19-without-scene`, `-20`, `-21`, `-30`, `-32`, `-73`, `-119`, `-348`,
  `in-121`, `in-11` (test_parallels), `in-surl`, `heal-bucket` (SAME: it
  goes next), `hovertram`, `hovertram-to-side`, `without-save`, `in-5`
  (the parallel commons, Core's jump, the panorama arrivals), `talk-*`.
* **D**: not started. `test_cores` (`party-11-in-4`, `party-11-in-73`,
  `battle-113`, `battle-82-game-over`, `big-picture-photo`, and the
  battle on 28, which is not reached: the nearest reached battle is the
  world's, 66), `test_stack` (`in-11`, `party-11-in-73`, `equipment`,
  `items`, `save`, `return-window`, `troop-talan-aura`, `shop`: the menus
  and the save can be opened on 310 like the menu drawings; the battles
  need a reached one, the world's or the plant's on 60),
  `test_display_accesses` (`manta`, not reached: the nearest is the
  opening, which it already audits; `battle-113`, `equipment-inventory`,
  `items-screen-many`), `test_decompressed_load` (`battle-in-52`: 52 is
  reached by the race), `test_animation_frames` (`animation-drawing`, on 6,
  not reached: the box can be drawn on any reached map, but the page is
  what runs `ShowBattleAnimation`, so it needs a game page that shows one
  —none was looked for—), `test_battle_scene_drawing` and
  `test_msu_data` (Sector 27, 28, not reached).
* **`nothing` and `debug-map`** stay: they are page 0 and
  `[cases] real_game`. The `[cases]` machinery can only go once every
  other page has, and `debug-map` is the debug map's door, not a test.

### 2026-11-30, Hornero: taro chose (a); the rest handed out

taro answered the parent's second question with (a): the line is what
ABL's existing legs reach, the harness's door jump included. Carpintero
goes on here with ABL's side: the C tests on reached maps (`ag7-components`,
the console's four —look at where the story gives item 81—,
`test_debug_screen_ranges.py`), the B tests on reached maps
(`test_auditorium_routes.py`, the pumps and the factory, `sorbe-message`,
`party-11-in-4`), the twins already covered (`test_page[route-74]`,
`test_heal.py`), and the D checks over reached states. The B paths
without a twin go to four tasks, each with whole ABL test files, which
delete ABL's copy in the same change:
[`the-b-twins-walking-and-events`](the-b-twins-walking-and-events.md),
[`the-b-twins-pictures-panoramas-and-talk`](the-b-twins-pictures-panoramas-and-talk.md),
[`the-b-twins-sound-and-parallel-commons`](the-b-twins-sound-and-parallel-commons.md),
[`the-b-twins-terrain-numbers-and-the-inn`](the-b-twins-terrain-numbers-and-the-inn.md).

### 2026-11-30, Carpintero: ABL's side on reached maps

On the ports' branch `carpintero-b`, from `4f3e841a`, with the global
tools (nothing of the-advocate touched). Every rewritten test starts as the
stretches start —the real game, the story's party, switches, variables and
items written in RAM, and a door's jump— on a map a stretch reaches. Small
harness additions: `Session.set_variable`, `Session.set_item` (which
refuses an item the cartridge does not carry: nothing in the game gives
it), `battle.teach`, `battle.encounter` and its places and seeds, and
`stretch_plant.the_tangle_wire`.

#### The C and B tests

* `test_heal.py` and `heal-bucket` go: the test game's `test_change_hp.py`
  is the same `FullHeal`.
* AG7's skills on floor 1, 60; its battle list in floor 0's random
  encounter, troop 113 with seed 1.
* The console: **item 81 is given by the story on map 4**, page 3 of
  event 1, which the stretch of Talan's house plays. `menu.with_the_console`
  writes it with the party and the counters, on 310. The mode-1 map of
  `test_menu_custom_ways_in.py` is 105 instead of 32. The Saldra state is
  led by Talan: the cartridge carries walking graphics only for actors a
  game page makes leader, and Saldra, Lerle, Sern, Emily and Arden were
  leaders only on the deleted pages, so leading they walk invisible.
* The debug screen's ranges on 310 instead of 278; the auditorium (18), the
  pumps (17, 83) and the factory (17) with Talan; Sorbe's window with the
  man by the entrance; the returning rain of map 1 with the opening's party.
* `test_page[route-74]` was **not** touched: it is in `test_walk_golden.py`,
  which Tijereta owns whole.

#### The D checks

* `test_cores`: the event is the real game's boot on map 4; walking on
  Lashe City, 8; the scene in the world's encounter with three Oblings
  (66, troop 139, seed 9); the plant's battle; the Game Over losing the
  encounter outside the plant (59); the big picture is the race's sign on
  49. **Drust Camp's digits (68) went**: no `InputNumber` is on a reached
  map; `test_number.py`'s twin (Chajá) is what will run it in both cores.
* `test_stack`: the droid's battle fought out and closed; the race's map 52
  for the parallels (forty, against Lazer Teeth's eleven); the menu,
  equipment and items on 310; the shop of Sector 33 (56), buying and
  selling sandwiches; Lashe City's save point (8); Detect Aura's troop page
  in the world's east (66, troop 121, seed 42).
* `test_display_accesses`: **CORE and MANTA's memory goes** with `manta`
  (maps 5 and 6); the opening is the nearest box-heavy scene it audits. The
  battle, items and equipment as above.
* `test_decompressed_load`'s battle: the droid's, on 2. What the battle
  tramples in $7F is what lives behind the grid, whichever map.
* `test_animation_frames`: CORE's FURY PUNCH on 2 (event 22, page 3,
  switch 7) shows 78; the test lets its page end and then sets every
  animation. No golden moved.
* `test_battle_scene_drawing` and `test_msu_data`: the backdrop and every
  troop outside the plant (59, area 180, the same `ABLBackdropSJ03` as
  Sector 27): none of the 154 troop goldens moved. The composed and
  dead-enemy scenes are the world's Oblings, two new goldens.

#### Goldens

Side by side in `/shared/captures/2026-11-30-b-carpintero/`. Besides the
ones the new places move, removing pages moves others: every map carries the
graphics of every possible leader, so without the deleted pages' leaders
the maps where they appear as people pack their sprite palettes differently
(110, 127 and the debug map's doors to them), and item 9, which only a page
gave, leaves the items screen's busiest list.

### 2026-12-01, Hornero: the twins are in; the closing pass to Carpintero

The four B-twin groups are merged and pushed (the-advocate `74ed7cb0`, the
ports `ddff0881`, the docs `ebf9562`). Verified on that tree: `just test`
31, `just lint` green, the workspace's Rust 1292, the test game 1524
passed / 50 skipped / 1 xfailed, the ports' `just boot` 211, ABL's `just
tests` 660 passed / 2 skipped. Book of Three's ROM changed with Chajá's
converter fix (`d67d2a85`): items 239 and 83, which its maps 78 and 6 only
equip, are carried now.

`tests/cases/` has nine left: `party-11`, `party-11-in-4`, `-17`, `-18`,
`-20`, `-73` and `in-5`, which no test asks for any more (only prose names
them), and `nothing` and `debug-map`. Carpintero closes it: those seven go,
`debug-map` is reached as the legs reach their maps, and `release` ends
with no `tests/cases/` at all; plus `suite.TO_SAVE` and
`test_title_golden.py`, which still jump to map 5, no leg's.

### 2026-12-01, Carpintero: the closing pass

On the ports' branch `carpintero-close`, from `ddff0881`, with the global
tools: nothing of the-advocate touched, nothing to install when merging.
Six commits, each verified on its own; `main` merged at the end (no
change since `ddff0881`). **No golden moved** in any of them, so there is
no `/shared/captures/` folder for this pass.

#### What went

* **The seven cases** no test asked for (`6e5d5662`). Beyond quoted names,
  the built ones were looked for —`party_11_in`, `START_CASE`,
  `suite.LINKAGE`, `stones.MAPS`, `shop.enter`— and every `session(`,
  `case=` and `.cases` in `tests/`: none builds a case's name any more.
* **`suite.TO_SAVE` and `test_title_golden.py`** save at
  `menu.ON_THE_MAP`, 310, where the tangle stretch arrives, instead of map
  5 (`d31c00ef`); `test_title_drawing.py` takes the same `TO_SAVE`.
* **`nothing` leaves `release`** (`72787b3d`): the harness plays the real
  game by turning `TEST_SWITCH` on before the first frame, as a saved game
  brings it, so the page that asks for it —no code— wins over page 0
  (`suite.real_game`, `Session`'s `past_page_zero`, used by `suite.session`
  and the five tests that built a `Session` by hand). `advocate.toml`:
  `excluded_cases = ["nothing"]`. With one page nothing compares the
  case's variable, so it takes no slot: `test_pages.py` asserts that now,
  and that the slots are the game's alone, up to 204.
* **`Session.save_in`**, dead since the `save*` pages went (`aa4a6ee2`).
* **`[maps] test`** (`db685a17`): 121, 133, 261, 269 and 348 are game
  maps below `below` and not excluded, so `release` carried them anyway;
  the list only kept their patches unversioned. Empty, the five patches
  are versioned and the ROM is byte for byte the same.
* The prose (`4959cd46`): `advocate.toml`'s `[cases]` and `release`
  comments, `tests/README.md`, `suite.py`, `conftest.py`, the debug map's
  stale `mapa-de-debug`, `UNTESTED.md`, the timer and the save tests.

#### What stays, and why: `debug-map`

`release` ends with **one page, `debug-map`**, and the page that turns it
off. `debug-map` is not a test page: it is how "Begin the Story" reaches
the debug map, taro's from 2026-09-27, and `test_debug_map.py` already
enters it the way the player does —page 0, no case chosen—. Reaching the
map through `go_to_map` would not take the case out: **the tools require
it** while `[debug] debug_map = true`. What `advocate build` asks of a
project, read in `rm2k-snes/cartridge/src/cartridges.rs` at the-advocate
`74ed7cb0`:

* `[paths] cases`, a directory (`p.cases()`, line 248);
* `[cases] real_game` and `[cases] debug_map_entry`, both strings, always
  (lines 260–261);
* `[cartridges.release]` with `cases = "all"` (the check after reading
  the cartridges: "missing [cartridges.release], with cases = \"all\"")
  and `excluded_cases`, a list (line 295);
* **the JSON of whichever is page 0** —`debug_map_entry`'s with the map,
  `real_game`'s without it— (`first_case`, `manifest`). Measured: without
  `tests/cases/debug-map.json`, `just cartridges` stops with
  "debug-map.json: No such file or directory". Without `nothing.json` it
  builds with the map, but the clean delivery could not.

So `tests/cases/` keeps `debug-map.json` and `nothing.json`, and `[cases]`
keeps both keys. A project with a debug map and no cases at all would need
the tools to make the map's entry themselves —from `[debug] debug_map` and
the map's arrival cell— and to boot the real game with no page: a task for
the-advocate, for Hornero to open.

#### What ran

`just cartridges` before each suite. ABL's whole `just tests` five times:
after the seven cases, 660 passed / 2 skipped; after `nothing` left, 659
and one red —`test_pages.py`, the case variable's slot—, fixed, then
660 / 2; after the prose, 660 / 2; after the test maps, 660 / 2. The title
tests alone, 11 passed; the debug map, the opening, the MSU files, the
title and the video together, 68 passed. `just space`: `release` 107 of
126 data banks, 1 whole bank free and 18 halves, bank 0 3,067 B, bank 1
739 B. `abl.sfc` `9e82dda3`. The ports' `just boot` was not run: nothing
outside `abl/` changed.

**Not covered**: the clean delivery (`debug_map = false`) is not built by
any test; `test_debug_map.py` checks only the listing the build leaves,
`["nothing"]` without the map. And `just display-sweep` now has a single
case to run, page 0.

### 2026-12-07, Hornero: its captures moved

At taro's word, every capture folder of the move of ABL's tests into the
test game is now under `/shared/captures/test-migration/`, with the same
folder names.

### 2026-12-07, Hornero: done

Closed by taro, who looked at the move's goldens and captures: what
matters is that the tests were moved. The capture folders went with it.

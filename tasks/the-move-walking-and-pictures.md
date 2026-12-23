---
name: "The move: walking, routes, jumps and pictures"
description: "ABL's walking, routes, jumps and pictures tests move to the test game, with the pictures' common sets (PICTURE_SETS)"
type: test
game: test-game
status: done
status-changed: 2026-12-07T02:28:54-03:00
created: 2026-11-29T21:13:55-03:00
assignee: taro
agents: [mulita]
author: hornero
links:
  part-of: [abl-s-test-cartridges-become-test-game-cases]
  found: [a-teleport-s-fade-lasts-the-map-load-longer-than-rpg-rt-s, the-music-package-test-depends-on-where-the-hall-s-song-plays, the-test-game-does-not-open-in-rpg-rt]
---

**What moves**: the walking, routes and jumps group and the pictures group of the classification (ABL's scenes and arrivals stay, C), with `PICTURE_SETS > 0` of [`the-test-game-lacks-content-abl-s-runtime-branches-need`](the-test-game-lacks-content-abl-s-runtime-branches-need.md).

taro, on 2026-11-29, for the whole move:

> Continuá con toda la mudanza en el orden y paralelismo que puedas, hasta que solo queden los `release` de los juegos que no son el test game.

The rule is the parent's —[`abl-s-test-cartridges-become-test-game-cases`](abl-s-test-cartridges-become-test-game-cases.md), Carpintero's classification in its comments—: a case in the test game is a real situation reached by playing, not a test page; ABL's case, test and goldens go in the same change; B and C tests stay in ABL.

## Log

### 2026-11-29, Mulita: the yard, and the routes, turns and jumps moved

Worktrees: the-advocate `mulita-move` from `fc1845ae`, the ports
`mulita-move` from `876295f0`.

#### How a case plays in the test game

The yard is map 29, 100x100 of grass with a lattice of flowers (so a scroll
shows), keeping map 6's places: the open middle at (50, 50), a walker at
(22, 9). A tester case only sets variable 2400 and teleports there; the
yard's **director**, an autostart event with one page per case
(`variable 2400 >= k`), runs the rest on arrival and sets it back to 0. It
has to be on the yard: a case on the meadow's shelf is compiled on the
meadow, so its `MoveEvent` on event 1 moved nobody on the yard (measured:
the walker never moved), and command 34's graphics would not be in the
yard's bank —in ABL `--test-graphic` did that—.

`tests/arrival.py` counts ticks from the turn the fade ends. Measured
against ABL's harness: `route` on tick 18 has the hero at x = 836 px both
ways, `npc` has the walker on the same cells on 10, 27 and 40. So ABL's
ticks were kept.

**Switches past 2047 do not build**: the converter refuses them ("the ROM's
table holds 2048"). The handed-out ranges start at 1900, so every group
past 2047 hits it; mine uses variables 2401-2403 where ABL's cases set
switches 350, 351 and 360.

#### Moved (test game test ← ABL test)

* `test_routes.py` ← `test_routes_golden.py`, all of it (34 cases).
  `route-event`'s ABL ticks 89 and 91 were both before its tint (the route
  had grown slower): here 197 and 199 around the tint on 198, plus the
  ghost's cells asserted. `npc-diagonal` gets a last step both L's refuse.
  ABL's chest and save point (map 20) are the yard's chest (Object1) and
  petals; map 70's touch event is the yard's mat.
* `test_route_turns_and_diagonals.py`, `test_routes_moving_away.py`,
  `test_locked_direction.py`, `test_blocked_jump.py`, `test_stuck_jump.py`,
  `test_jump_speed.py`, `test_jump_in_place.py`, `test_hidden_hero.py`:
  same names. The tram passengers (ABL's Hover-Tram, played whole) are a
  hopper on a bush; map 9's tram is a cart with a fixed graphic; the gang
  member is a talker.

ABL: those nine files, their cases (except `route`, `route-speed`,
`sprite-actor` and `talk-tram`, which other tests still use) and their
goldens deleted; `test_graphics` keeps only `Future1`, for `sprite-actor`.

### 2026-11-29, Mulita: the pictures, the shared set, and what is left

#### Moved

* `test_gallery.py` ← `test_pictures_golden.py`'s six engine cases
  (`picture-two`, `-hue`, `-variable`, `-map`, `-battle`, `-menu`). The
  gallery is map 30: on the yard the converter left the pictures out —its
  characters take seven sprite palettes—. Pictures of ours, `Caption` and
  `Rec`. `picture-hue` halfway is asked from the RAM (the blend rounds a
  step apart in the two cores); `picture-variable`'s second golden is 40
  (it moves on 32 with this picture). ABL keeps its scenes 81, 95 and 311;
  `test_cores.py` drops the three picture cases.
* `PICTURE_SETS > 0`: the Postcard, common event 21, automatic on switch
  **1050** (outside my numbers: the switch table holds 2048), shows `Rec`
  and a digit on the clearing; `test_gallery.py`'s
  `test_a_common_event_shows_its_set`. (Moved to 1349 after Hornero gave this group switches 1300-1349: 1300-1334 the meadow already uses.) Not on the gallery (no room past its
  own pictures, `picture_common_maps`) nor on the meadow (a map that turns
  the switch on gets a copy compiled with it, `common_pages.rs`).

Goldens, ABL's beside the test game's: `/shared/captures/2026-11-29-move-walking-and-pictures/`.

#### Left, case by case, for whoever goes on

* `test_big_pictures_golden.py`'s paths —`big-picture-zoom`, `-final`
  (the fade), `-instructions` (the scroll), `-waves` (the tone), `-return`
  and `-return-without`—: they need full-screen pictures of our own drawn
  by script (a noisy photo of ~255 similar tiles for the zoom, one taller
  than the screen, a ramp from black) on the gallery or a map of their
  own; the cores check in `test_cores.py`'s `test_big_pictures` goes with
  them. `big-picture-zoom-music` needs a song: after Cardón's music lands.
  `-photo`, `-photos`, `-ship`, `-montage-photos` and `scene-49` are ABL's
  story (C) and stay.
* `test_walk_golden.py`'s `standing-*` and walks (the arrivals on ABL's
  maps stay, C).
* `test_empty_party.py` (a start with nobody: a cartridge whose `party`
  is empty, or a case that removes everyone, on the yard), 
  `test_sound_in_route.py` (needs a sound effect in the test game),
  `test_route_transparency_golden.py` (40 and 41 on an event and the
  hero), `test_remembered_place.py` (memorize and recall; the songs need
  music), `test_pan_axes.py`, `test_speed_with_l_and_r.py` (with
  `route-speed`, the case kept in ABL for it) and
  `test_teleport_against_rm2k.py`.

The scratch generators that wrote the yard and the gallery —the tiles, the
director's pages from ABL's cases and the overrides— are in
`~/scratch/mulita/move/tmp/` (`yard.py`, `director.py`,
`director_events.py`, `overrides*.py`, `yard-cases.txt`, `rebuild.sh`);
`Map0029.json` and `Map0030.json` are text like any map and can be edited
by hand.

### 2026-11-29, Mulita: verified, and twelve ABL goldens the cases moved

Taking the cases out of `release` moved goldens of tests that stay in ABL:
`shop-*` and `twin*-20/-160` (a sprite's shade, 14 and 6 pixels: the
colours merged for a map's sprites depend on the graphics the pages bring)
and `skills-returns-to-map`, `console-from-item-returns` (the water on
another frame). Bisected: at `876295f0` those four files pass; with the
routes' commit they fail; with its cases put back they pass; with
`test_graphics` put back they still fail. Taken again in their own commit,
before and after in the captures' `abl-moved-by-the-cases/`. Every group
of the move will meet this while `release` carries the test pages.

Run, on the branches as they are handed back: the test game's `just test`
396 passed, 7 skipped; ABL's `just tests` 1541 passed, 2 skipped;
`abl.sfc` sha256 `070bb84612f9a12d…`. Not run: `just lint` over the test
game (it needs `install-local advocate`; the runtime is untouched, but
`PICTURE_SETS` code is now assembled in its cartridges) and `just test` in
the-advocate (no tool changed).

Numbers used: map 29 (yard) and 30 (gallery); variables 2400 (the yard's
case), 2401-2405; switch 1349; common event 21. Not used: 31, 32, 22, 23,
chipset 6, animation 11, opcode 0x66.

The task stays `doing`: what is left is the list above.

### 2026-11-30, Mulita: the merged move's reds

Worktree and branch `mulita-reds` in the-advocate, from `5817c4d2`.

* `test_routes.py::test_step_on[through-chest]`, 42 pixels: the petals
  below the chest (`@tile:Exterior:33` and `:65`, which borrow another's
  sprite palette) come out browner. Nothing on the yard changed: the db's
  actors are the union of every group's, so the game has 8 possible leaders
  instead of 4 (`ACTOR_COUNT` in `mapdata.inc`, against the `mulita-move`
  build), and their graphics take more of the yard's sprite palettes.
  Retaken.
* `test_gallery.py::test_return_from_the_menu`, 840 pixels: the pause menu
  now has its terms (Item, Skill, Equip, Save, Quit, Lv, HP, MP, Ex, G),
  from the camp's `terms.json`; before, the test game had none. The party is
  the same, Hero at level 1. Retaken.
* the-advocate's `tests/test_no_game_names.py` flagged `People3` in
  `test_routes.py`'s `graphic-hero-own`. A `LINE_EXCEPTIONS` entry, with its
  reason: it is EasyRPG's RTP file, and no other CharSet the test game
  carries can stand in —the case needs one that no leader and no event of
  the yard uses, and People1 (the actors), People2 and Nobody (the other
  routes) and Object1 (the chest) are taken—. The same test also flags
  `test-game/tests/battle.py:867`, `ARDEN`, the arena's (Chajá's group):
  not touched here.

Before, after and difference: `/shared/captures/2026-11-30-move-reds-walking-and-pictures/`.

#### Run

With the global tools (no Rust touched), on `mulita-reds`: the two tests,
both cores, 8 passed. The whole test game, 745 passed, 25 failed, 35
skipped, 1 xfailed; none of the failures is this group's (`test_routes`,
`test_gallery`, the jumps and turns all pass): they are in
`test_battle_screens`, `test_encounters`, `test_items_past_255`,
`test_long_book`, `test_msu_twins`, `test_save_slots`, `test_title`,
`test_bandstand` and `test_change_system`, the other groups' reds.
the-advocate's `just test`: 30 passed, 1 failed, `test_no_game_names` on
`battle.py`'s `ARDEN` alone.

### 2026-11-30, Mulita: the second round

Worktrees and branches `mulita-move2`: the-advocate from `a79d5543`, the
ports from `3eaf2a86`, the docs from `c22f01a`.

#### Moved (test game test ← ABL test)

* `sprite-actor`'s case, which no ABL test asked for since the first round,
  and with it `Future1` from `release`'s `test_graphics`: no golden moved.
  `test_sprite_actor.py` stays in ABL (it is the save of the byte, on
  `save-198`, and Tijereta's group's by the classification).
* `test_speed_keys.py` ← `test_speed_with_l_and_r.py`: the clearing's
  `speed` case for the caps, R on the meadow before the tester's teleport,
  the yard's `route-speed` after two presses, and the tester's board open
  for "a box open". The first press after the boot is lost, as the board's A
  is: `press` runs five ticks first. ABL's `route-speed` case goes.
* `test_big_pictures.py` ← `test_big_pictures_golden.py`'s engine paths:
  the zoom (and the zoom with music), the instructions' scroll, the
  ending's tone, the waves, and the return, with four pictures of ours
  drawn by script (`Static`, `Scroll`, `Sunrise`, `Ripple`) on the gallery
  and, for the return, the yard. The ticks counted from the arrival land
  where ABL's did: mode 7 from 91 in both. `test_cores.py` keeps only the
  photo. Two traps: RM2k's `Wait` and a move's duration are tenths of a
  second, and a core is one console per process, so the music's and the
  return's two sessions run one after the other.
  Static's index 0 is an unused magenta: the zoom shows it with the
  transparent colour on, and with a sky colour there the sky came out with
  black holes.
* `test_promenade.py` ← `test_walk_golden.py`'s `standing` and `walking`,
  on a new map 31, the promenade: what each ABL case stood for, read from
  its first commits in the-advocate (`b88b3af0`, `a0b76c4a`): `edge` was
  the hero under the layer above (here a crown), `halves` and `covered` the
  walkers in the band of Y 224-255 and peeking at the bottom (four walkers
  8 and 9 cells below), `package` an event on the layer above in front of a
  lower hero (a sign). The walks: by the pond, the water stepping between 50
  and 52 pixels; down to the animated tiles, stepping at 60; and the yard
  mid-scroll right and down. The test asserts the pixels walked and that the
  animation steps where it says.
  ABL keeps `standing-covered`'s case: `test-special` carries it too, and
  `tooling/test_cartridges.py` needs a case in two cartridges.

#### Found

* **The conversion cache handed back a stale `release`**: I deleted a case
  file while `just cartridges` was running, the next build said "up to
  date", and 99 ABL tests ran the wrong case pages. `NO_CACHE=1` built a
  different ROM and those tests passed. Most likely my own edit mid-build
  (the stage read the cases before the deletion and the key after), which
  AGENTS.md already forbids; not reproduced cleanly, so no draft.
* `test_pan_axes.py` ← ABL's, on the yard's director (`pan-up` is ABL's
  `pan`, the one the others are measured against). The pans wait a second
  so they start after the arrival's fade; the test drops the still frames
  before the first that moves.
* `test_sound_in_route.py` ← ABL's, on the yard with `Knock`. ABL keeps
  `sound-in-route`'s case for `test_msu_effects.py`.
* `test_remembered_place.py` ← ABL's, tester pages between the yard and the
  promenade, with `Estro4-2` and `Estro5-1`; `test_cores.py`'s
  `test_remembered_place` goes too, as the test game runs both cores.

* The remembered songs are the yard's director's and play `Estro4-2` and
  `Rv540-1`. With `Estro5-1` —the hall's theme— played on the meadow or the
  yard, `test_music_package.py`'s two cases on the shed went red ("the
  shed's package went in whole beside the hall's theme"): a song played on
  another map changes what fits beside it in ARAM. Measured by swapping the
  song (red with `Estro5-1` at volume 100 or 70, green with `Rv540-1`); why
  it changes was not looked into. Worth knowing for whoever adds music:
  those two cases depend on which maps play the hall's theme.
* The promenade's two animated walks wait, after control, for the tick
  that makes the animation step at the case's pixels: the phase depended on
  how long the tester's menus took, and adding a tester group moved it.

Numbers used this round: map 31 (the promenade); yard and gallery case
values 72-87; variables 2406-2413. Not used: map 32, common events 22-23,
chipset 6, animation 11, opcode 0x66.

#### Left, case by case

* `test_route_transparency_golden.py`: 40 and 41 on four events drawn with
  ChipSet tiles over a panorama, and on the hero. It needs a map with a
  panorama and tile events —map 32 is free for it—; none of the test
  game's maps with a panorama is this group's.
* `test_teleport_against_rm2k.py`: its numbers were measured in the 2015
  RPG_RT on ABL's map 16 with Wine. Moving it means measuring a test game
  scene in RPG_RT the same way; until then it stays.
* `test_walk_golden.py`'s `test_hero`, the door, `several`, `event` and
  `page`, and `test_cores.py`'s `test_walking` on map 73: ABL's own maps
  (C).
* ABL's `golden/suite/bsnes-73-right-60.png` is referenced by no test that
  I could find; left as it was.

Captures: `/shared/captures/2026-11-30-move2-walking-and-pictures/`.

### 2026-11-30, Mulita: the last two, and the drafts

* `test_route_transparency.py` ← `test_route_transparency_golden.py`, on a
  new map 32, the window: the starry panorama over a strip of grass, and a
  tree drawn by four events with the ChipSet's tiles (4, 5, 10, 11) that
  five 40s fade into the stars, and the hero with four. Its director takes
  case value 88.
* `test_teleport_against_rm2k.py` ← ABL's, measured again in RPG_RT. The
  window's runner (an autostart page on variable 2414, laps counted in
  2415): twelve steps right, `Wait 15`, `Teleport` to the same cell, four
  laps. RPG_RT 2015 under Wine (a copy of the prefix, its own Xvfb), on an
  exported copy of the game starting on the window with the runner always
  on, recorded with ffmpeg `x11grab` at 60 fps and read frame by frame
  (`~/scratch/mulita/move2/wine/`: `run.sh`, `marks.py`, `fill.py`): 89,
  67, 2, 158 and 90 frames the hero moved, the same in every lap of two
  recordings. The ROM gives exactly that **in ticks**; in hardware frames
  its fade is 70 (the map load inside the black), so the test counts ticks
  and says why.
  * RPG_RT did not open the game at first: "Invalid Common Event was
    specified", because the database's lists have gaps. Filled in the copy
    only.
* Drafts:
  [`the-music-package-test-depends-on-where-the-hall-s-song-plays`](the-music-package-test-depends-on-where-the-hall-s-song-plays.md),
  [`a-teleport-s-fade-lasts-the-map-load-longer-than-rpg-rt-s`](a-teleport-s-fade-lasts-the-map-load-longer-than-rpg-rt-s.md),
  [`the-test-game-does-not-open-in-rpg-rt`](the-test-game-does-not-open-in-rpg-rt.md).

Numbers used: map 32, case value 88, variables 2414 and 2415.

With this, the group's list is done: what stays in ABL is its own maps
(the hero on each, the door, `several`, `event`, `page`, `test_cores`'
walking on 73) and its story's pictures.

To install when merging: nothing; no Rust or runtime was touched.

### 2026-12-07, Hornero: its captures moved

At taro's word, every capture folder of the move of ABL's tests into the
test game is now under `/shared/captures/test-migration/`, with the same
folder names.

### 2026-12-07, Hornero: done

Closed by taro, who looked at the move's goldens and captures: what
matters is that the tests were moved. The capture folders went with it.

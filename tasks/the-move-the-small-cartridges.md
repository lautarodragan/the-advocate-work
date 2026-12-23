---
name: "The move: the small cartridges and the B twins"
description: "test-teleport-missing deleted, test-twins and Zounds's test-exits as a test game map past EV_MAX, test-special's --no-speed-keys, EraseEvent's leftovers, and the twins of the B paths nothing else tests: a parallel common event and still events drawn into the background"
type: test
game: test-game
status: done
status-changed: 2026-11-30T06:50:05-03:00
created: 2026-11-29T21:13:55-03:00
assignee: hornero
agents: [carpintero]
author: hornero
links:
  part-of: [abl-s-test-cartridges-become-test-game-cases]
---

**What moves**: `test-teleport-missing` (already covered by the test game's `test_missing_teleport.py`: delete); `test-twins` and Zounds's `test-exits` (`--test-events-max`), as one test game map with more events than `EV_MAX` and an exit among what is trimmed; `test-special`'s `--no-speed-keys` (a port's choice: a project key or a test game cartridge without them); what is left of ABL's EraseEvent cases in `test-special`; and the B twins: `test_parallel_commons` (`COMPAR_N > 0`) and `test_delcentric_pump_golden`/`test_factory_scene` (`posed_stills`), with those branches of [`the-test-game-lacks-content-abl-s-runtime-branches-need`](the-test-game-lacks-content-abl-s-runtime-branches-need.md).

taro, on 2026-11-29, for the whole move:

> Continuá con toda la mudanza en el orden y paralelismo que puedas, hasta que solo queden los `release` de los juegos que no son el test game.

The rule is the parent's —[`abl-s-test-cartridges-become-test-game-cases`](abl-s-test-cartridges-become-test-game-cases.md), Carpintero's classification in its comments—: a case in the test game is a real situation reached by playing, not a test page; ABL's case, test and goldens go in the same change; B and C tests stay in ABL.

## Comments

## Log

### 2026-11-29, Carpintero: started; test-teleport-missing out

Worktrees from the brief's commits: the-advocate `fc1845ae`, the ports
`876295f0`, the docs `7fc76d7`, branches `carpintero-move`.

`test-teleport-missing`: the test game's `test_missing_teleport.py` asked
everything ABL's `test_teleport_to_a_missing_map.py` did but one thing,
that the page waits while the box is up; that assertion added there
(both cores green), and ABL's test, its case `teleport-missing` and the
cartridge deleted, with their lines in `advocate.toml` and
`tests/README.md`. `release` excluded the case, so nothing it carries
moves.

The EraseEvent leftovers: none. `test-special` no longer carries
`erase-event` or `erase-event-after` —they went with
[`abl-s-eraseevent-tests-leave-for-the-test-game`](abl-s-eraseevent-tests-leave-for-the-test-game.md),
merged in the ports' `fd59173b`—, and no case of `tests/cases/` names
`EraseEvent` for `test-special` any more. What stays is
`test_erase_event.py`, map 311 played, which is B.

### 2026-11-29, Carpintero: test-twins and test-exits as the bridge

The brief's "a bridge of boards" does not work as ABL's was: exits go
last, after every other page that runs, so a bridge of creaking boards
—pages that run, `Pages`— would be left out whole, with all its twins,
before any exit. For an exit to be left out with the real cap of 120,
the rows that are not twins have to be about 120 exits or named events.
So the test game's map 18, the bridge, 72x20 and written by a throwaway
script (`~/scratch/carpintero/move/gen/bridge.py`), is all exits:

* the road home, the east edge, twenty touch events each a `Teleport` to
  the meadow: one page twenty times, so 19 twins of event 1;
* 126 rotten planks, the bridge's north and south rows —lower tile 37, the
  plank with a hole; the middle row is sound—, each a fall into the pond
  and a swim to the shore straight across: a `Teleport` to its own shore
  cell, so no two are twins.

The converter says so: 146 events, 19 twins; 127 rows for 120, 8 left
out (139 to 146, the four easternmost columns), 139 the box's row.
`tests/test_past_the_ram.py`: 120 rows in `ev_total`, a twin of the road
goes home, the last kept plank (x 62) drops the hero, and the first left
out (139, x 63 north) and its twin (140, south) open the box with the
hero staying. Green on both cores on its first run: the behaviour was
there, the test moved. The guide's "Bridge" goes there, facing it from
the west. The Forest ChipSet, 4, whose water is not walkable: no new
ChipSet, so chipset 7 is not used.

ABL's `test_twins.py`, its case `twins` and `test-twins` deleted; Zounds'
`test_an_exit_left_out_says_so`, its constant and `test-exits` deleted —
Zounds keeps only `release`—, and `test_the_rifts_east_edge_leads_to_the_cave`
now names the test game's test as the engine's. The book's divergence
"Events that do not fit in the RAM" says it. `--test-events-max` stays in
the converter; no test uses it any more.

### 2026-11-29, Carpintero: --no-speed-keys, a test game cartridge

A test game cartridge, `no-speed-keys` (the clearing, alone), and not a
project key: a key is the whole game's, and the test game needs both
sides —`release` with L and R, this without—; and a cartridge's `flags`
is already where a port chooses it, so a key would add code and no
choice. No port turns them off today. `tests/test_no_speed_keys.py`:
three Rs, no bonus, a cell in 8 frames; and `release` assembles them.
Seen red against `release` (the bonus moves). ABL's
`test_a_cartridge_turns_them_off_with_no_speed_keys` and the flag on
`test-special` deleted; the rest of `test_speed_with_l_and_r.py` is
Mulita's. The book's L and R divergence updated.

### 2026-11-29, Carpintero: the B twins, the mill

Map 19, the mill, on the anvil's bare field, `[graphics] baked_events`
now `[15, 19]`:

* a switch panel, event 1 at (10, 5), on the hero's layer, the Exterior's
  upper tile 40 and, on switch 2000, 34; A turns 2000 on, A again off.
  The converter draws it into the background (`posed_stills`, `POSED_N`
  1);
* common event 7, "Millstone", parallel on switch 2000: variable 2000
  plus one, wait half a second (`COMPAR_N` 1);
* a miller, People1, who says `\V[2000]`.

`tests/test_mill.py`: `POSED_N` is 1, and goldens of the panel off, on
and off again (`mill-panel-off`, `mill-panel-on`); the millstone counts
only with its switch on, freezes when it goes off and goes on after.
The guide's "Mill" leaves the hero left of the panel: below it, their
head covered it in the first capture. ABL's B tests stay, as decided.

### 2026-11-29, Carpintero: verified; to testing

`main` of every repo had not moved from the brief's commits, so nothing
to merge. Branches `carpintero-move`: the-advocate `ad83cbb2`,
`f28a9c6e`, `80da781a`, `e38c9ccc`; the ports `35f43ffc`, `75771d00`,
`d3d4644c`; the docs `7498a48`, `ac606e0`.

Ran, at the end:

* the test game's `just lint`, with `just install-local .local-tools
  advocate` in the worktree: green on its four cartridges. `posed_stills`
  and `COMPAR_N` are now defined in `release`'s and `lint`'s `.dbg`, so
  Goombario walks both branches in the test game;
* the test game's `just test`: 266 passed, 7 skipped;
* ABL's `just tests`: 1600 passed, 2 skipped; `abl.sfc` sha256
  `47a5a113…cf69`;
* the ports' `tests/test_zounds.py`, after Zounds' `just cartridges`: 18
  passed.

Not run: the-advocate's `just test` (no Rust touched; the root's
`tests/test_test_game_assets.py` passed), and the other ports' `just
boot` (only Zounds' project changed).

What to install when merging: nothing; no Rust or runtime changed.

Numbers used: maps 18 and 19; switch and variable 2000; common event 7.
Not used: chipset 7 (the Forest ChipSet, 4, already has water that does
not walk), common events 8-9, opcode 0x63.

For the two content branches of
[`the-test-game-lacks-content-abl-s-runtime-branches-need`](the-test-game-lacks-content-abl-s-runtime-branches-need.md):
`COMPAR_N` and `posed_stills` are done by the mill.

Captures, for taro: `/shared/captures/2026-11-29-move-small-cartridges/`
—the bridge played, and the mill's two goldens—. No ABL golden was
deleted: none of the tests that went had any.

### 2026-11-30, Hornero: merged and done

Merged into main with the other groups of the move; taro looked at the
captures: "Las vi todas. All good."

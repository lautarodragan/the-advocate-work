---
name: "The B twins: walking, events and baked maps"
description: "Test game twins for the engine paths ABL found on maps no leg reaches: walking up and to a wall, a door on a tick plan, an autostart that tints and teleports, a leader with a blank CharSet, a jump through onto a closed cell, still twins, a head-on touch, two baked maps with a door, and a map with no characters"
type: test
game: test-game
status: done
status-changed: 2026-12-07T02:28:54-03:00
created: 2026-11-30T19:12:07-03:00
assignee: taro
agents: [tijereta]
author: hornero
links:
  part-of: [abl-s-release-test-pages-leave]
  found: [the-tramway-s-goldens-move-with-the-guide-s-length]
---

ABL's `test_walk_golden.py` (all of it, `test_several`'s twin included), `test_door_30_28`, `test_event`, `test_page[party-121]`, `test_jump_passes_through.py`, `test_still_animation_twins.py`, `test_touch_head_on.py`, `test_grid_top.py` and `test_dma_from_zero.py`. The situations each needs are in the parent's log, "The B twins: none
of them deleted" (Carpintero, 2026-11-30).

## Log

### 2026-11-30, Tijereta: the twins, on three maps and a cartridge

Branches `tijereta-b` in the-advocate (from `9014c749`) and the ports
(from `4f3e841a`). Nothing of the tools touched: the global ones.

#### The test game

Maps 56 to 58 (the cloister, the chapel, the wings), switches 1911 to
1916, and **actor 14, Nobody** —the gap in the actor table, with the
CharSet `Nobody.png`—, which the brief's numbers did not hand out: no
other group adds actors, and nothing else could lead with no picture.

| ABL's test | The twin |
|---|---|
| `test_walk_golden::test_hero` on 11, 20, 21, 32, 6, 73, 119, 348 | `test_cloister.py`: standing, and walking up, down, left and right until a wall, cells counted, past the Stillness, whose page 2 is an empty autostart on its own switch (map 21's idiom) |
| `test_event` | `test_cloister.py`: the wings' stage manager, cued by the guide's "Wings, cued", tints in a second, waited, and teleports to the cloister |
| `test_door_30_28` | `test_baked_doors.py`: the chapel's door walked down onto with the pad, the landed cell and facing, golden |
| `test_grid_top.py` | `test_baked_doors.py`: chapel → cloister → chapel, both `baked_events` with the mill's panel; the chapel's panel turned on before leaving; each arrival's posed cells against `POSED_LAST` |
| `test_page[party-121]` | `test_nobody_leads.py`: Nobody's friend makes Nobody the only one; the cloister's autostart on "actor 14 in the party" takes him out and brings Alda and Ivo |
| `test_jump_passes_through.py` | `test_jump_through.py`: the chapel's hopper, through on, jumps two down onto the wall |
| `test_still_animation_twins.py` | `test_marchers.py`: two People1 marchers, continuous animation, empty pages, drawn from the same OAM tile and stepping (snes9x only: bsnes exposes no VRAM) |
| `test_touch_head_on.py` | `test_touch_in_front.py`: the wings' keeper, touch on the hero's layer, with A from in front and by bumping |
| `test_dma_from_zero.py` | `test_nobody_drawn.py`, on a new cartridge `nobody`: the clearing alone, started led by Nobody, so the map record has no sprite tiles (checked first) |

`nobody` is a cartridge apart because who can lead is the whole
cartridge's question (`possible_leaders`): in `release` every map carries
the leaders' tiles. ABL's test patched a copy of its `release`.

`test_several` and `test_page[route-74]` had their twin already
(`test_promenade.py`, `test_routes.py`): deleted with their cases. route-74
was Carpintero's in Hornero's split, but the file is mine whole: done
here.

**Shown red**: `test_nobody_drawn` with `load_sprite`'s `beq no_tiles`
NOPed in both copies of the code in the built ROM: 57312 of 57344 pixels
off, both cores (27610 VRAM words differ). The rest red against a variant
of the maps built for it, then rebuilt as they are: the Stillness's page 2
with a `Wait` (the map held: the six cloister tests), the hopper's route
without "through" (never reached the wall), one marcher with a command
on its page (tiles 4 and 8: a slot each), the keeper's page not touch
(the bump triggers nothing). Not red against the runtime's old bugs
themselves: those fixes are in, and reverting them was not tried.

#### ABL

`test_walk_golden.py` keeps `test_hero` on 1, 8, 17 and 18, from
`session(None)`, `set_party(11)` and `Session.arrive` at the cell the page
used: the 20 goldens did not move. Gone: the five files above, the other
tests of `test_walk_golden.py`, cases `party-11-in-1`, `-8`, `-11`, `-19`,
`-19-without-scene`, `-21`, `-30`, `-32`, `-119`, `-348`, `in-121` and
`party-21-in-74`, their goldens and plans. Kept for tests not mine:
`party-11-in-4` (`test_cores`), `-17` (pumps, factory), `-18`
(auditorium), `-20` (`test_rain`), `-73` (`test_cores`, `test_stack`),
`party-11` (debug screen ranges).

Goldens side by side in `/shared/captures/2026-11-30-b-walking/`.

#### Verified

The-advocate `cc949fb4` (content and tests) and `c1c41fba` (goldens).
The test game whole, with the global tools: **1452 passed, 50 skipped, 1
xfailed**, with one test deselected,
`test_msu_effects.py::test_with_msu_the_sound_effect_plays_whole_and_at_its_rate[bsnes]`:
with this branch's ROM bsnes segfaults booting that test's second card,
and takes the process with it, every time; with main's ROM it does not.
It is Chajá's
[`the-test-game-s-msu-effects-break-bsnes-late-in-the-suite`](the-test-game-s-msu-effects-break-bsnes-late-in-the-suite.md):
what I measured of it went there.

### 2026-11-30, Tijereta: main merged three times, and where it bit

Main moved while I verified: Mulita's, Chajá's and Hurón's B twins. Each
merge into `tijereta-b` conflicted only in the test game's `hub.toml`,
`maps.json`, `README.md` and the meadow's hub (`Map0001.json`, written
again with `tests/hub.py`), all of them both sides kept.

* **The guide's order matters.** With my four guide entries before
  Mulita's, `test_tramway.py`'s three goldens went red, 246 pixels of the
  translucent ghost each, both cores; with mine after theirs, green
  (the-advocate `00801d93`). Mine stay last, after Chajá's and Hurón's
  too, so theirs keep the frames they were taken with; mine held their
  goldens through every shift. The draft
  [`the-tramway-s-goldens-move-with-the-guide-s-length`](the-tramway-s-goldens-move-with-the-guide-s-length.md).
* **The global `advocate` is older than main's `d67d2a85`** (the converter
  carries the items a `ChangeEquipment` puts on: Chajá's): with it,
  `test_terrain_damage.py` is red, the Wading Boots not worn. Built with
  `just install-local .local-tools advocate` in my worktree, green. **When
  merging: reinstall `advocate`** if it was not yet.

#### Verified on the last merge

The-advocate `40f514a5`, the ports `bde45e0f`, with `advocate` installed
locally from `40f514a5`:

* the test game whole, **1523 passed, 50 skipped, 1 xfailed**, with
  `test_msu_effects.py::test_with_msu_the_sound_effect_plays_whole_and_at_its_rate[bsnes]`
  deselected (above);
* ABL's `just tests`, **660 passed, 2 skipped**; `release/abl.sfc` md5
  `f355bdf63d1f09db1174d865605fe644`.

`just test` and `just lint` of the-advocate were not run: nothing outside
`test-game/` changed on the branch.

When merging: nothing of mine to install; `advocate` from main if the
global one is still older than `d67d2a85`.

### 2026-12-07, Hornero: its captures moved

At taro's word, every capture folder of the move of ABL's tests into the
test game is now under `/shared/captures/test-migration/`, with the same
folder names.

### 2026-12-07, Hornero: done

Closed by taro, who looked at the move's goldens and captures: what
matters is that the tests were moved. The capture folders went with it.

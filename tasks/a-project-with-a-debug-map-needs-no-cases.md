---
name: "A project with a debug map needs no cases"
description: "ABL's release carries no test page, but the tools still require [paths] cases, [cases] real_game and debug_map_entry, cases = \"all\" and a case JSON for page 0 and for the debug map's door; the tools could build the door from [debug] debug_map and start the real game with no page"
type: refactor
status: doing
assignee: carpintero
agents: [carpintero]
author: hornero
links:
  found-in: [abl-s-release-test-pages-leave]
---

Found by Carpintero on 2026-12-01, closing
[`abl-s-release-test-pages-leave`](abl-s-release-test-pages-leave.md):
ABL's `release` ends with no test page, but `advocate.toml` still has to
carry what `rm2k-snes/cartridge/src/cartridges.rs` (the-advocate
`74ed7cb0`) asks for —`[paths] cases` (line 248), `[cases] real_game` and
`[cases] debug_map_entry` (260-261), `cases = "all"` with
`excluded_cases` on `[cartridges.release]` (295)— and `tests/cases/` two
JSON files: `debug-map.json`, the door "Begin the Story" goes through
(taro's, 2026-09-27), and `nothing.json`, page 0, which the clean delivery
(`debug_map = false`) builds with. Measured: without `debug-map.json`,
`just cartridges` stops with "No such file or directory".

What to do: the tools build the debug map's door themselves from
`[debug] debug_map` and its arrival cell, and start the real game with no
page, so a project with no cases needs none of those keys; ABL's two JSON
files and its `[cases]` go in the same change. Every other game already
carries no cases: check that nothing of theirs changes byte for byte.

## Log

### 2026-12-01, Hornero: opened, straight to todo

From Carpintero's report. Promoted by Hornero: the tools' lines are named,
the fix is not in doubt (what a project without cases needs is nothing),
and nothing seen or heard changes.

### 2026-12-02, Hornero: taken, to Carpintero

taro, the same day:

> Genial! Podes encarar esa tarea? Es simplemente eliminar esa restricción
> innecesaria?

Not only that: the door is ABL's content —`debug-map.json` is page 0's
`Teleport [1000, 13, 9]` and two `ChangePartyMembers` (actor 10 out, 14
in)—, so it needs a home first. The plan: with `[debug] debug_map` on, the
tools set the game's start position (RM2k's own, in the map tree) to the
debug map's arrival cell instead of a page 0 that teleports; the party
change goes to an autostart page of map 1000 itself, in ABL's patch, run
once on arrival; then `[paths] cases`, `[cases]` and `excluded_cases` are
optional for a project with no cases, and ABL drops them and its two JSON
files. To Carpintero, who found it.

### 2026-12-02, Carpintero: started

From the-advocate `540cbbb2`, the ports `150f32c1`, the docs `1b31117`;
branches `carpintero-no-cases`, worktrees under
`~/scratch/carpintero/no-cases/`.

`git blame` on `cartridges.rs` 240-300 and on `first_case` /
`excluded_cases`: all of it is `47e9b03d` (2026-09-29), the port of
`cartridges.py` to Rust; page 0 as `[cases] real_game` or
`debug_map_entry` is that file's, from taro's door of 2026-09-27. On
purpose, then, and what changes is where the door lives, not a bug.

Not every other game is without cases: Zounds has a debug map entered
by its own `debug-map.json` page 0 and seven more cases, Book of Three
has twenty-eight, and the test game has its own. So the start position
has to be opt-in, and a project with `[paths] cases` keeps everything
as it is.

### 2026-12-02, Carpintero: the start position, and what the harness does without page 0

#### The tools

* The debug map's arrival cell lives in **the map's own JSON**, as a
  `start` in the shape of the tree's start position
  (`{"party_map_id": 1000, "party_x": 13, "party_y": 9}`): it is a
  property of the room, moves with its doors, and is where RM2k keeps it.
  `fork.rs` checks it (only the party's three fields, on the map itself);
  the converter writes it over the tree's `start` in the dump it hands
  every stage (`fork::with_patches`, from `with_common_events`; Ditto
  learnt `Dump::with_changes` and `tree_json`), so Wally's hero cell and
  `reach` read it from where they always did. Only when the cartridge
  boots on that map; a dump without it keeps its old name, so no other
  game's cache or ROM moves.
* `cartridges.rs`: a cartridge whose `start_map` is the tree's start map
  and that carries the debug map boots on it (`--map-id 1000`, the old
  start map among `--maps`). `[paths] cases` is optional; without it
  `[cases]`, a cartridge's `cases` and `excluded_cases` are refused if
  present, and none is needed. With the debug map on, exactly one way in:
  a `start`, or `[cases] debug_map_entry` (Zounds keeps the second).
  `advocate.json`'s listing gains `debug_map_starts` and `game_start`;
  `real_game`, `debug_map_entry`, `first_case` and `cases_dir` are null in
  a project without cases.

#### ABL

* `Map1000.json`: the `start`, and event 28, an autostart page that does
  what `debug-map.json` did besides the `Teleport` —Talan in, DummyHero
  out— and turns **switch 1007** on, which its second page asks for. 1022
  was the first choice and the converter left the event out: the switch
  table is sized from the dump's maps only, and 1008 is the highest ABL
  names. Draft: `a-new-map-s-own-switches-and-variables-are-not-swept`.
* `advocate.toml` without `[paths] cases`, `[cases]`, `cases` and
  `excluded_cases`; `tests/cases/` gone.

#### The harness's real game

First try: boot on the room, the arrival switch on, and a door's jump to
map 4 (10, 12). Nineteen of the twenty scene goldens moved: the frame that
ends the fade is also map 4's router's first turn, which tints the screen
black and teleports, so every test that jumped elsewhere afterwards found
two fades at once. What does work: **the boot with the arrival page held
off and the hero left in the room** (`room_switch`, which replaces
`past_page_zero`). The tests that start from the real game jump to their
place first, and from the room or from map 4 the jump leaves the same
state: 17 of the 20 scenes passed unchanged. The three that look at the
game's own start (`cinematic`, `opening`, `picture`) now `arrive` there,
with the map and without it.

Measured on a second checkout built with `debug_map = false` (the clean
delivery): the same three goldens and the same pixel counts move in both
(`cinematic-110` 24547, `opening-890` 677, `picture-860` 475 on the first
round), so the suite still does not depend on the knob. Before the change
to those three, the clean delivery passed all twenty scenes.

#### The playthroughs, and the final shape

The whole suite after that: sixteen red, all tests that **play** from the
game's start (map 4's router taking them to map 1, Talan's house, the
car talk) and found the hero in the room. They ask for it now:
`session(at_the_start=True)` / `playthrough(..., at_the_start=True)`
arrive at the tree's start, on both configurations: `with_music`, the
save point's two, `talan`, three of Lashe's, Lashe's three endings,
`test_display_accesses.test_the_opening`. With that the suite is green
but for twelve scene goldens, which moved and were looked at one by one:
rain drops and the panorama's clouds timed from the arrival, and in
`cinematic-110` one step of the fade-in ramp. Side by side in
`/shared/captures/2026-12-02-no-cases/`, with the clean delivery's first
frames.

#### Checked

* **Other games, byte for byte** (`.sfc` and `.msu`, main's tools against
  this branch's): Book of Three, Desert Nightmare, Dooms 2, El Dorado,
  Frozen World, Sunset over Imdahl, Vampires Dawn, Zounds, and the test
  game's ten cartridges. ABL's `.msu` is the same; its `.sfc` moves: map
  1000 is first in the table and the boot map, no test page on map 4 and
  no `TEST_SWITCH`/`CASE_SLOT`, the switch table one byte shorter (1008
  is the highest switch, not 1023), event 28 on map 1000. `just space`:
  1 free bank and 18 halves, bank 1 with 739 B, as before.
* **The clean delivery** (`debug_map = false`, built once in a second
  checkout): "Begin the Story" lands on map 4 at (10, 12) with DummyHero
  alone, black (the game's empty router), and by frame 120 map 1's
  opening, tinted blue —the original's start—. Its suite: all twenty
  scenes green, and two reds that main has too with the map off (draft
  `abl-s-suite-is-not-green-without-the-debug-map`).
* `test_debug_map.py` and the doors' goldens did not move;
  `debug-map-arrival` passes with the hero booted on the room.

---
name: "StoreEventID does not compile"
description: "RM2k's 'store the id of the event at a cell' (10920) has no opcode, so the page that asks leaves out whole: in Ib, the five pages that check whether a pushed statue or doll stands on its switch, and with them the doors those puzzles open"
type: feature
status: testing
status-changed: 2026-12-16T08:47:51-03:00
created: 2026-12-15T13:27:36-03:00
author: cardon
agents: [Cardón]
game: ib
assignee: taro
links:
  found-in: [ib-what-it-takes-to-port]
---

Seen by Cardón on 2026-12-15, measuring Ib for
[`ib-what-it-takes-to-port`](ib-what-it-takes-to-port.md), with the
tools at `dc2d6352` of the-advocate: `StoreEventID` —code 10920, "Get
Event ID" in the editor— is in no arm of `compile_command` in
`rm2k-snes/events/src/compile.rs`, so a page that has it does not compile.

**In Ib it is five pages, and each one is a puzzle the game cannot get
past without**: a parallel page asks which event stands on a cell and, if
it is the pushed one, turns on the switch that opens the way.

| map | event | page | asks for the cell | then |
|---|--:|--:|---|---|
| 20, Right Room | 11 | 2 | (12, 8) into variable 36 | shatters, switch 116 |
| 33, Passage | 31 | 1 | (15, 22) into 23 | moves event 33 |
| 42, Two Rooms | 6 | 1 | (3, 6) into 28 | switch 79 |
| 59, Bridge | 13 | 1 | (9, 8) into 30 | switches 244 and 245 |
| 60, Cord Room | 17 | 1 | (15, 12) into 31 | opens the door, switch 246 (needs 245 from map 59) |

All five give the cell as constants (`parameters[0] = 0`); RM2k also takes
it from two variables. The ROM already has `StoreTerrainID`, the same
question about the terrain (`STORE_TERRAIN_ID` in the compiler).

How to see it: `just culprits` in `ib/` of the ports' `cardon-ib` branch,
with `GAME_DIR` at the game's `Data/` unzipped (the branch's `ib/README.md`
says how to recreate its `data/`).

## Log

### 2026-12-15, hornero: Promoted to todo

Promoted by Hornero: counted in Ib with its maps and pages, what RM2k does and the console does not, with the fix doing what RM2k does; engine-wide, whether or not Ib is ported.

### 2026-12-15, hornero: Taken by Cardón

Taken by Cardón, in a series of engine fixes taro asked for on 2026-12-15 (all the existing bugs and missing features of the engine, leaving the hardware limits aside for now), one after the other from the-advocate's local main 26846bf1.

### 2026-12-15, Cardón: Done: OP_EVENT_AT

In the-advocate's `cardon-fixes`, "StoreEventID compiles". `OP_EVENT_AT` (0x64 on the branch) carries `OP_TERRAIN`'s operands, then the map's events' ids by index, which the compiler knows (`MapEvents::ids`, the destination's after a jump); `op_event_at` walks `ev_pos_buf` from the last event to the first, as `Game_Map::GetEventAt` does, erased or not, and writes the id it finds, 0 for nobody. Both cell modes (`ValueOrVariable`). Without a map (a common event's shared body) or on a map the compiler does not know, it does not compile.

Not looked at: the twins, the events past the console's RAM; a line in the book's "Events that do not fit in the RAM" says so (branch `cardon-fixes` of the-advocate-docs).

Tests: `store_event_id_carries_the_map_s_ids_by_index`; the test game's `store-event-id`, which jumps to the workshop and asks for the Still, the Mover, an empty cell and, by variables, the Twin; red with the tools before the series. Ib's five pages not measured: the port is on the ports' `cardon-ib`, not merged.

### 2026-12-16, Cardón: Verified on the merged tree; to testing

The-advocate's `cardon-fixes` at f6221d49 (main baf36e61 merged in), with its tools installed locally, run one suite at a time:

* `just test`, `just lint` (rustfmt, clippy, Goombario over every cartridge of the test game) and the event compiler's, mapdata's and bytecode's crate tests: green.
* `just test-game`, both cores: green but for `test_retro.py`'s two bsnes audio tests, which need a bsnes core built with `bsnes-audio-queue.patch` (merged into main with Carpintero's series) and fail on this machine's core whatever the branch. `test_screen_letters`'s bsnes case went red once in a parallel run and passes alone.
* ABL's `just build` and `just tests`: green.
* The ports, built one game at a time, and `just boot`: green with the ports' `cardon-fixes` (abeff60b), which starts Vampires Dawn's flying-head case with switch 17 on, since map 58's autostart now compiles and runs as in RM2k.
* Vampires Dawn's `culprits.json` against main's: 18,559 map pages compile instead of 18,556 (the ControlSwitches range, a ControlVars and the seven MoveEvents), and none is lost.

The new runtime code (`op_var_range`, `op_switch_range`, `op_var_at`, `var_slot_of`, `op_event_at`) runs in the test game's cases on both cores. What no test covers: a twin's cell in `StoreEventID`, a pointer into a variable no page names, a toggled range past 64, a `Teleport` inside a branch, and The Longing Ribbon and Ib, which are not ported here.

### 2026-12-16, Hornero: Merged and verified

Cardón's series is merged into main: the-advocate 8562ddcd, ports 7f375839. Verified on the merged tree, with Hurón's and Cardón's series together, using the merge's tools: cargo fmt; just test; the screens, mapdata, convert, wally and events crate tests; just lint; just test-game on both cores with Carpintero's patched bsnes core (1775 passed); the ports' just build and just boot (269 passed); and ABL's suite (659 passed). At the merge, Cardón's four opcodes moved up one, to 0x62-0x65, after Mulita's OP_EQUIP_HANDS.

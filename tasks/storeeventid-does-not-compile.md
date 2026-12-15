---
name: "StoreEventID does not compile"
description: "RM2k's 'store the id of the event at a cell' (10920) has no opcode, so the page that asks leaves out whole: in Ib, the five pages that check whether a pushed statue or doll stands on its switch, and with them the doors those puzzles open"
type: feature
status: doing
author: cardon
agents: [Cardón]
game: ib
assignee: cardon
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

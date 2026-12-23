---
name: "A common event's copy hides who stands on the map's corner from StoreEventID"
description: "The copy a map gets of a common event with pictures stands at (0, 0), last in the table, and StoreEventID looks from the last event to the first: on such a map, asked for the corner, it finds the copy and stores 0 although an event of the game stands there"
type: bug
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-21T21:29:36-03:00
author: calandria
agents: [Calandria, Aguará]
assignee: taro
links:
  found-in: [a-common-event-s-copy-takes-the-id-a-call-to-a-missing-event-names]
---

Found by Calandria on 2026-12-21 while doing
[`a-common-event-s-copy-takes-the-id-a-call-to-a-missing-event-names`](a-common-event-s-copy-takes-the-id-a-call-to-a-missing-event-names.md),
from the-advocate `9c556f25`.

**What happens**: `CommonPages::event` in rm2k-snes-convert puts the event
with the copies at cell (0, 0) and last. `op_event_at`, in
`runtime/interpreter_map.s`, walks `ev_pos_buf` from the last event to the
first, as RM2k does, and stops at the first one on the cell. Asked for
(0, 0) on a map with the copy, it stops at the copy: it stored the copy's id
until that task and stores 0 since, where RM2k stores the id of the event of
the game that stands there, if one does.

**Not seen in any port**: only Ib has `StoreEventID`, five of them, none by
variables or for the corner.

**To reproduce**: in the test game, move the card rack's Caller, event 1 of
`src/maps/Map0380.json`, back from (1, 0) to (0, 0), and run
`postcard-not-called` in `test_shared_copies.py`: variable 3262 still ends in
0, on both cores, where RM2k would store 1.

**What it costs**: skipping a 0 in `op_event_at` is one branch, and moves the
code of every cartridge; putting the copy on a cell off the map changes only the
cartridges with copies, once it is checked that nothing reads that cell.

## Log

### 2026-12-21, hornero: Promoted

Promoted by Hornero: confirmed on both cores, and RM2k answers the game's event there. The way is
to put the copy off the map, which changes only the cartridges that carry copies.

### 2026-12-21, hornero: Taken for Aguará

### 2026-12-21, aguara: Off the map, and nobody in its own pages

The copy stands at (-2, -2), `COPY_CELL` in rm2k-snes-events, which the event compiler and the
converter share as they do `COPY_EVENT`.

**What else reads a copy's cell**, looked at in `runtime/` over `ev_pos_buf` and in the crates over the
event's `x` and `y`:

* `op_event_at`, `cell_blocked`, `action_in_cell`, `collision_here`: they compare it with a cell. A
  diagonal step off the corner asks about (-1, -1), so not that one.
* Drawing, planting, the steps by type, the passage a tile imposes: only for an event with a graphic or a
  route, which a copy has not. The camera reads the hero's.
* The converter: the event compiler and `map_pictures.rs` carry it to say where a loss is. Nothing decides
  by it.
* **`ControlVars` of "this event"'s cell, in the copy's own pages**: this one did depend on it. "This
  event" was the copy, and its cell gave 0 because the copy stood on 0, which is what RM2k answers because
  an automatic common event runs with no event. Now "this event" is nobody in a copy, so its cell is 0
  wherever the copy stands, routes and flashes on it do nothing, and `EraseEvent` erases nobody, as in
  RM2k: it erased the copy. No automatic common event with pictures of the ports does any of it.

**The test**: the card rack's Caller is back on (0, 0) and `postcard-not-called` asks for its own cell.
Red on snes9x and bsnes with the tools of before, 0 for 1. What "this event" is in a copy has a unit test,
`this_event_is_nobody_in_a_copy_of_the_common_events`, and nothing on the console.

**The ports**, `advocate compare` against `main`'s builds: Desert Nightmare, Ib and Sunset over Imdahl
change, the three that carry copies, in four bytes per map with one, its cell in `ev_pos`. The rest do
not change for this.

### 2026-12-21, aguara: Verified

The three tasks are one branch, `aguara-tidy`, with one verification, at the-advocate `d27964b5` and the ports `169ee306`:
`just lint` and `just test` (41) green; `just test-game`, 2530 passed, 8 skipped, 1 expected failure; `just boot`, 328
passed; ABL's `just tests`, 660 passed, 2 skipped; and the crate tests of events, convert, audio, cartridge and project.

### 2026-12-22, hornero: In main

Merged and pushed, the-advocate `e3cc6e3c`, the ports `04587f54`, with the whole verification green on
the merged tree: `just test` 41, lint, `just boot` 328, ABL 660, the test game 2534, and the crates
rm2k-snes-audio and events.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale

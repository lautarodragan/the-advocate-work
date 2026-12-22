---
name: "A common event's copy hides who stands on the map's corner from StoreEventID"
description: "The copy a map gets of a common event with pictures stands at (0, 0), last in the table, and StoreEventID looks from the last event to the first: on such a map, asked for the corner, it finds the copy and stores 0 although an event of the game stands there"
type: bug
status: doing
author: calandria
agents: [Calandria, Aguará]
assignee: aguara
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

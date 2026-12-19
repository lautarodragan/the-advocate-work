---
name: "An event only moved by a page that jumped from another map shows one pose"
description: "A page that teleports and then sends one of the new map's events on a route finds it still, with the pose of its page: it is drawn as scrambled tiles while it walks, and a door does not close"
type: bug
game: the-longing-ribbon
status: queued
author: cardon
agents: [Cardón]
assignee: hornero
links:
  found-in: [el-dorado-the-jaguar-with-its-mouth-open-is-brown-and-blue]
---

Found on 2026-12-19 with the-advocate's branch `cardon-jaguar`.

A foreground page goes on after its `Teleport`, and a `MoveEvent` by id there is
the new map's event. The compiler numbers it so, but who walks on a map is asked
of that map's own pages only —`moves` in `rm2k-snes/wally/src/moves.rs`, from
`route_targets`—. An event nobody else moves gets a still row, with the single
pose its page shows.

**Played**, in The Longing Ribbon, every ten ticks from the arrival:

![A door that stays open, and Matthew in pieces](images/an-event-another-map-s-page-moves-has-one-pose/a-door-and-matthew.png)

* Above, map 87, reached from 85 through event 5, which sends the door, event 1,
  on `[12, 23, 13, 23, 14, 35…]`: it has to close behind her, and stays open. The
  build's answer has one pose of that character, the 10th.
* Below, map 46, reached from 45 by its cell (71, 69): event 1, Matthew, runs up
  past her with `[36, 3, 0, 0, 1, 12]`. He is seen for a moment, gone, in pieces,
  as two small bars, and whole again at the end.

**The others**, by reading, all in The Longing Ribbon: from map 22, the doors 6
and 7 of map 18; from 45, event 3 of 46, Matthew from the other cell; from 53,
the door 15 of 52; from 99, the doors 46 and 47 of 44. None in the other twelve
ports.

What is needed is already there since that branch: `routes_landed` says, for each
map, the events other maps' pages send on a route and what it can make them
show. `moves` would take them as it takes `route_targets`. Each one costs its map
a slot in VRAM.

## Log

### 2026-12-19, Cardón: opened as a draft

Read in the code and played; not fixed.

### 2026-12-19, hornero: Promoted, and queued

Promoted by Hornero: played, its cause is read, and what it needs is already
there. It waits for the merge it was found in.

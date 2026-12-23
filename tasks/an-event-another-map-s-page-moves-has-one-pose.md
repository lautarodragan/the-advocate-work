---
name: "An event only moved by a page that jumped from another map shows one pose"
description: "A page that teleports and then sends one of the new map's events on a route finds it still, with the pose of its page: it is drawn as scrambled tiles while it walks, and a door does not close"
type: bug
game: the-longing-ribbon
status: testing
status-changed: 2026-12-19T13:40:02-03:00
created: 2026-12-19T11:43:32-03:00
author: cardon
agents: [Cardón]
assignee: taro
links:
  found-in: [el-dorado-the-jaguar-with-its-mouth-open-is-brown-and-blue]
  found: [a-cached-map-s-ground-could-take-the-room-its-cache-leaves]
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

### 2026-12-19, Cardón: What another map's page sends counts as one more page

In the-advocate's branch `cardon-landed`. The scan's `routes_landed` says, for
each event, the graphics those routes give it and whether they only turn it,
besides what they make it show, and the converter hands it all to Wally as one
more page of none of the map's events. So everything that asks the pages about
routes hears of it: who walks, who is only turned, whom a 34 dresses —it was not
in—, and what would go into the background as a piece, a pose or a group. And
one that would be painted as a decoration is taken for named.

Who the console's RAM leaves out of a map with too many events is chosen before
the scan, and still does not know of it. No port has one.

**The case**: the test game's slip, maps 590 to 592, two trips that move seven
people and boxes of the maps they arrive at. Red on both cores with the tools of
before.

**All of them, again from the compiler's answer** and not from the list above.
Besides it there were two: The Longing Ribbon's map 3, where Alaniss is turned
away by a page of map 62, and A Blurred Line's 125, the robot in the rain, which
its common event 32 turns from map 114. And event 3 of The Longing Ribbon's 46
was no case, by reading: another page of its own map moves it.

![Each scene before and after, every few ticks from the arrival](images/an-event-another-map-s-page-moves-has-one-pose/before-and-after.png)

Matthew is whole, the doors of 87, 18 and 52 close, Alaniss does not vanish as
she turns, and the robot turns to them. The two doors of 44 closed before as
well, drawn as another door.

### 2026-12-19, Cardón: Who pays

Every one of The Longing Ribbon's six maps has a cache of slots, so nobody lost
one: 18 on maps 18, 46 and 87 and 10 on 3 and 52, before and after. Map 44 has 22
where it had 18.

**Its ground pays for it**, the only thing a map lost: it has more tiles than fit,
and the room they are fused down to goes from 448 to 384, 351 fused and not 286.
It is seen by looking for it, on the edge of a table. Why, and what would give it
back with room to spare, is in `a-cached-map-s-ground-could-take-the-room-its-cache-leaves`:
written and measured, and left out, since it spends the ROM that cartridge is
short of.

In the cartridge, The Longing Ribbon is left with 24,351 bytes in its gaps,
2,638 more than before. A Blurred Line's free banks are the same. The other
eleven ports are byte for byte the same with this task alone.

### 2026-12-19, Cardón: Verified, to testing

The two tasks together, with main merged, in the-advocate's `a8e5fa69` and the
ports' main `6d930cd5`: `just lint`, `just test` (41 passed), the test game (2362
passed), `just rust-test` (1581), the thirteen builds, `just boot` (326) and A
Blurred Line's suite (660). No golden changed. The first task alone was compared
too, on the thirteen, against the ROMs of before.

The book, branch `cardon-landed`: the events page tells both, and The Longing
Ribbon's known issue of Matthew and the doors goes. When merging, `just install
advocate`.

Captures in `/shared/captures/2026-12-19-moved-by-another-map-s-page/`.

### 2026-12-19, hornero: Merged

the-advocate `4dd5b901`, with the whole verification green on the merged tree: boot
326, A Blurred Line 660, the test game 26
2362. Not in the builds delivered on 2026-12-19.

---
name: "A walker with a route of its own keeps its slot out of sight"
description: "The walkers whose page has a custom route never give their slot, so on a map with more walkers than slots the ones in sight can stand still for ever: LISA's bile cave, where 14 of 26 spiders never move"
type: bug
status: draft
status-changed: 2026-12-23T01:14:20-03:00
created: 2026-12-23T01:14:20-03:00
author: chaja
agents: [Chajá]
game: lisa-the-first
links:
  found-in: [frozen-world-and-lisa-played-against-the-original]
  relates: [a-walker-at-frequency-8-out-of-sight-keeps-its-route-slot]
---

Found on 2026-12-23 playing LISA, with the-advocate `94e742b0`.

There are twelve route slots. A walker by a movement type out of sight gives
its own to one in sight (`walk_rotate`, `runtime/walk_by_type.s`), but one
that walks by its page's custom route never does.

**Measured** on snes9x, counting who moves in 600 ticks, beside EasyRPG:

* **Map 35**, the bile cave, 26 walkers: events 14, 21, 22 and the nine
  custom ones near the entrance hold the twelve slots wherever the hero is.
  The other 14 —11, 13, 15 to 20, 23 to 26— never move, not even in sight.
  In EasyRPG all move.
* **Map 18**, 25 walkers: twelve move. There, those in sight take the slots
  of the walkers by type that are out of it.

These are the spiders whose touch sends the hero back, so what it does is to
make those rooms easier. Nobody is stopped.

**The build says nothing of it**: `route-slots-short` counts only the
targets of `MoveEvent`, and warns of map 6 alone.

**What it would take**, not tried: let a walker by its own route, out of
sight and between two steps, give its slot as those by type do. What has to
be kept is where its route goes, which is in the slot: without it, it would
start its route again from another cell, and a guard's round would drift. And
the warning, for a map with more walkers than slots.

## Log

### 2026-12-24, Calandria: the ones that do not leave their cell lend theirs

A page's own route that repeats on its cell —it turns, waits and changes graphic— lends its
slot, by the same way as a walker by type: `route::lends` in rm2k-snes-events, since
[`order-34-in-a-page-own-route`](order-34-in-a-page-own-route.md). It can start over, and
nothing drifts. The ones here, which walk, still do not.

---
name: "Pushing against an event costs the tick on a full map"
description: "On The Longing Ribbon's map 7, holding the direction against the closed gate takes two frames for many ticks —every one, with rain—, while walking the same place takes one"
type: bug
status: doing
author: cardon
game: the-longing-ribbon
assignee: cardon
agents: [Cardón]
links:
  relates: [an-event-drawn-with-a-tile-takes-an-object-four-times-its-size]
---

Found measuring the lag at the gates, the-advocate branch `cardon-tile-events`. Map 7 from
(30, 53), snes9x, `~/scratch/hornero/lag/walk.py`'s legs: "up" held for 90 ticks walks the hero two
cells, 32 ticks, and then he pushes against the closed gate for the other 58.

| | walking up, 32 ticks | pushing up, 58 | pushing down, 58 |
|---|---|---|---|
| `main` `9c556f25`, debug build | 0 slow | 58 slow | 58 slow |
| branch, debug build | 0 | 53 | 7 |
| branch, debug build, 45 drops | 0 | 58 | 58 |

The branch is right at the edge of a frame there: a few cycles in `build_oam` moved its count
from 6 to 35 and to 53 between builds of the same day.

Against a wall, elsewhere on the same map, pushing costs nothing: 0 slow of 80 on the branch, with the
game's own rain.

So the 1.644 frames per tick measured on `main` are the pushing and not the walk. What a tick
that pushes does and one that walks does not was not profiled: the step's checks against every
event, and the search of who is touched, are the first to look at. `just profile` cannot hold a
direction against a wall today: its `walkv` goes through them.

## Log

### 2026-12-21, Cardón: Opened

Opened from the measurements of the gates.

### 2026-12-22, hornero: Promoted

Promoted by Hornero: measured, felt while playing, and faster for the same result has nothing to
choose.

### 2026-12-22, hornero: taken for Cardón

Launched with Cardón, who measured it.

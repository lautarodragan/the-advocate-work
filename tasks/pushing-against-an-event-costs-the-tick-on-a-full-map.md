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

### 2026-12-22, Cardón: the page table, halved

`just profile the-longing-ribbon 7:30:51:holdup` —`hold<direction>` is new, in the ports' profiler—,
against the same cell standing still, in frames per tick:

| | standing | pushing, before | pushing, after |
|---|---|---|---|
| frames per tick | 1.000 | 1.967 | 1.000 |
| the tick's work | 0.537 | 1.003 | 0.690 |
| `move_hero` | 0.004 | 0.454 | 0.147 |
| `active_layer`: does who is in front stop him | | 0.175 | 0.022 |
| `seek_event_page`: does his page answer a touch | | 0.173 | 0.020 |

Both walked the map's whole page table for one event's pages, on every tick; a step that starts
onto a free cell asks for neither, and a wall has nobody in front. The table is in the order of the
events, so `pages_of` (`runtime/action_key.s`) halves it to the event's first page and the walks go
on from there. The pages and the conditions looked at are the same. A boot map with test cases has
event 0's pages at the end; the order is counted from the first page's event, and `check_counts` in
rm2k-snes-mapdata refuses a table in any other.

What is left of the push are the two walks of every event's cell, `action_in_cell` 0.043 and
`cell_blocked` 0.037, one compare a row, and the step's own checks.

`walk.py`, snes9x, slow ticks, the same with rain and without:

| | up, 90 | still by the gate, 60 | down, 90 | left, right |
|---|---|---|---|---|
| before | 53 | 1 | 7 | 0 |
| after | 0 | 0 | 0 | 0 |

Test: `test_longing_ribbon.py`, sixty ticks against the gate, on both cores: 55 slow before, none
after. Bytes on The Longing Ribbon: bank 0 gives back 50, FAR4 takes 100.

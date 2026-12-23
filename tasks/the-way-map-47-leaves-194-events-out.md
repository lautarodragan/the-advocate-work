---
name: "The Way: map 47 leaves 194 events out"
description: "E1Map14, 170x142 cells, has 372 events and the console's RAM holds 120: after the twins, 194 are left out, 38 of them losing a wall"
type: bug
status: draft
status-changed: 2026-12-10T19:52:19-03:00
created: 2026-12-10T19:52:19-03:00
author: tijereta
assignee: hornero
links:
  found-in: [the-way-ported]
---

Seen by Tijereta on 2026-12-10, in `converter.log` of the-way's
`release`, with the-advocate `c7e52759` (branch `tijereta-the-way`) and
the ports' branch `tijereta-the-way`. Not played up to it.

**What the converter says** about map 47 (E1Map14, 170 by 142 cells, the
game's biggest):

* 372 events. 72 are twins of 17 others —the same pages, nothing drawn,
  still— and share their rows.
* Of the 300 left, the console's RAM holds 120, so 194 are left out:
  * 9 lose nothing: a still wall, closed into the map's passability;
  * 105 lose only their looks;
  * 42 lose only their looks, and their wall stays in the passability;
  * 9 lose an invisible wall;
  * 29 lose their looks and a wall.

  The event numbers of each kind are in the warning.
* 13 of its pages do not compile as a whole, and one stops at a
  `TimerOperation` (event 273).
* Its pictures fit no VRAM layout (379 tiles).
* No battle animation is drawn there: the 8 sprite palettes are taken.

Zounds went through the same limit:
[`zounds-maps-over-120-events`](zounds-maps-over-120-events.md).

**Reproduce**: `just build` in `the-way/`, and `grep "map 47:"
build/release/converter.log`; `just culprits` for its pages.

## Log

### 2026-12-10, Hornero: kept as a draft

Left a draft by Hornero: what to give up on a map of 372 events when the console holds 120 is a cost for taro, but which events matter there is not measured yet; first that, then the question.

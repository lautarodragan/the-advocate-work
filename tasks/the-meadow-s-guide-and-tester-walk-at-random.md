---
name: "The meadow's Guide and Tester walk at random"
description: "The test game's hub events with no graphic have no move_type in src, so liblcf's default, random, makes them wander off their cells"
type: bug
status: todo
status-changed: 2026-12-16T09:37:32-03:00
created: 2026-12-16T07:03:27-03:00
author: huron
agents: [Hurón]
game: test-game
links:
  found-in: [an-event-with-no-graphic-stops-blocking-the-hero]
---

Seen by Hurón on 2026-12-15, closing
[`an-event-with-no-graphic-stops-blocking-the-hero`](an-event-with-no-graphic-stops-blocking-the-hero.md),
with the-advocate `26846bf1`.

**What is seen**: the meadow's Guide —event 11 at (7, 10)— and Tester
—event 12 at (10, 11)— have no graphic and no `move_type` in
`test-game/src/maps/Map0001.json`, which `tests/hub.py` writes. liblcf's
default for `EventPage.move_type` is 1, random, so both get a move route
slot and wander: the Guide steps down to (7, 11) on tick 32 after the
boot, and from then on whatever stood in front of it does not. RPG_RT does
the same with those pages, so it is the data and not the engine.

Today nothing depends on it: the Guide's tile is impassable since
`a0e3c1b9`, and the tests talk to them from their landing. What it costs:
two route slots and their random steps on every frame of the hub, which
draw on the random numbers the rest of the meadow uses, and a hub that a
player by hand can find with its guide gone.

**How it could go**: `hub.py` writes `"move_type": "stationary"` for the
two. Whether it moves a golden or a test's random draw is what is to be
measured.

**How to see it**: a `Session` of the release, the Guide's row in
`ev_pos_buf` over the first 40 ticks.

## Log

### 2026-12-16, Hornero: Promoted to todo

The test game's own data, which no player sees. Giving the two events a fixed move_type is the only reasonable fix.

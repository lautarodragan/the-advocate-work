---
name: "An event with no graphic on the hero's layer stops blocking the hero"
description: "On the test game's meadow, a graphic-less event on the hero's layer stops the hero right after the boot, and lets them walk through it once the game has idled thirty ticks"
type: bug
status: cancelled
status-changed: 2026-12-16T07:03:27-03:00
created: 2026-11-22T16:55:43-03:00
agents: [cardon, Hurón]
author: tijereta
game: test-game
links:
  found-in: [the-test-game-playable-by-hand]
  found: [the-meadow-s-guide-and-tester-walk-at-random]
---

Seen by Tijereta on 2026-11-22, doing
[`the-test-game-playable-by-hand`](the-test-game-playable-by-hand.md),
with the-advocate `tijereta-test-game-playable` at `a0e3c1b9`.

In RM2k an event on the hero's layer blocks the hero whether it has a
graphic or not. The meadow's guide, event 11 at (7, 10), is one with no
graphic, `layer: same` and an action page, on a sign tile. With the tile
passable —ChipSet 1's upper tile 10038 at 15, as it was before that commit
made it 0—:

* booted and walked left at once, the hero stops at (8, 10), in front of
  it, and A starts its page;
* booted, thirty ticks with nothing pressed, and walked left, the hero
  walks through (7, 10) to (1, 10), and A in front of it starts nothing.

How to see it: put 10038's entry in `test-game/src/db/chipsets.json`
—row 4, third column of the first table— back to 15, `just cartridges` in
`test-game/`, and in a `Session` of the release: `run(30)`,
`walk_until_blocked("left")` from the start, which answers (1, 10) instead
of (8, 10). Without the `run(30)` it answers (8, 10).

What was not looked at: which tick it changes on, and whether the meadow's
parallel pages —"Every Frame", event 9, is one— or the boot's test page
refreshing the pages are what drops the event from what blocks. The tile
is impassable since that commit, so the hub does not depend on it, and no
test covers it.

## Log

### 2026-11-24, Cardón: to todo

A bug against RM2k (a graphic-less event on the hero's layer always
blocks), reproduced with the steps above on the test game, nothing to
choose. No commit on the-advocate's `main` since `a0e3c1b9` mentions it
(searched the log for blocking and graphic). The task is finding which
tick drops the event from what blocks; it needs a case in the test game,
whose tile is impassable since `a0e3c1b9`.

### 2026-12-15, hornero: Taken by Hurón

Taken by Hurón, in a series of engine fixes taro asked for on 2026-12-15 (all the existing bugs and missing features of the engine, leaving the hardware limits aside for now), one after the other from the-advocate's local main 26846bf1.

### 2026-12-15, Hurón: Not a bug: the Guide walks at random; closed

**Not an engine bug: the Guide walks away.** Reproduced as the task says
—10038 back to 15 in a copy of the test game, built with the global tools
of main—: `walk_until_blocked("left")` stops at (8, 10) after up to 11
idle ticks, and walks to (1, 10) after 12 or more. The ROM's state of
event 11 over the first 70 ticks (`ev_pos_buf` and its move route slot):
its page has `move_type` random —the src's page does not write the field,
and liblcf's default for `EventPage.move_type` is 1, random
(`generator/csv/fields.csv`)—, so it has a route slot whose wait runs
out on tick 32 and it steps down to (7, 11). A hero walking left from
(10, 10) reaches (8, 10) around then: before it the Guide is in front of
him, and blocks; after, the cell is empty. The slot's flags hold 0 the
whole time —not walking through anything— and the layer stays the hero's.
RPG_RT does the same with a random page and no graphic: the event walks.

So nothing to fix in the engine; closed. That the meadow's Guide and
Tester walk at random, invisible, is the test game's data, and is its own
draft: [`the-meadow-s-guide-and-tester-walk-at-random`](the-meadow-s-guide-and-tester-walk-at-random.md).

---
name: "A walker's step searches the rows twice"
description: "Deciding an event's step costs 43 lines: two linear passes over the NPC rows for what a tile event imposes on each cell, and one over the events for who stands there; on Vampires Dawn's Shannar, with 8 walkers, 0.18 frames a tick"
type: optimization
game: vampires-dawn
status: doing
assignee: Cardón
author: cardon
agents: [Cardón]
links:
  found-in: [vampires-dawn-klennar-and-asgars-schloss-lag]
  relates: [walkers-off-screen-decide-their-steps-less-often]
---

Seen by Cardón on 2026-12-06, measuring
[`vampires-dawn-klennar-and-asgars-schloss-lag`](vampires-dawn-klennar-and-asgars-schloss-lag.md),
with the-advocate `ecc54b43` and the ports `bbfb62b3`, Vampires Dawn's
`release` with `decorative_events = false`, on Mesen2's core with a
sampling profiler.

**What was seen**: `cell_allowed` (`runtime/cells.s`), which decides
whether a walker's step can be taken, calls `pass_with_event`
(`runtime/hero.s`) for the cell being left and for the one being entered,
and `cell_blocked` (`runtime/event_pages.s`) for whoever stands on the
target. `pass_with_event` walks the NPC table from the end, every row,
looking for a tile event on the cell; it is skipped only on a map where
no row imposes anything (`pass_has`), and Shannar has some.

| Shannar, map 15, per tick | calls | frames |
|---|---|---|
| `cell_allowed` | 1.1 | 0.18 |
| — `pass_with_event` | 2.2 | 0.10 |
| — `cell_blocked` | 1.0 | 0.06 |
| `move_events`, the whole | 1 | 0.38 |
| work of the tick | | 1.32 |

A step decision is 43 lines, and they bunch: a tick where three walkers
start a step pays three. Shannar's p90 tick is 1.58 frames against a mean
of 1.32.

**Estimated gain**: most of `pass_with_event`'s 0.10 if only the rows
that impose something were walked, and part of `cell_blocked`'s; about
0.1 frames a tick on Shannar.

**Where it breaks**: the rule is `Game_Map::IsPassableTile`'s, the last
row that imposes wins, and an event walking through walls is not there;
a tile event may change page or be erased.

**To reproduce**: map 15 at (17,10), standing, from a new game.

## Log

- 2026-12-06, Hornero: promoted to `todo` when merging: measured, only cycles: the rule stays `IsPassableTile`'s, and the task says where it breaks.

- 2026-12-06, Hornero: taken for Cardón, one of a chain of Vampires Dawn's lag cuts done one after the other, at taro's word (see `vampires-dawn-klennar-and-asgars-schloss-lag`).

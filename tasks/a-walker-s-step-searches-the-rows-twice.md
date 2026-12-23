---
name: "A walker's step searches the rows twice"
description: "Deciding an event's step costs 43 lines: two linear passes over the NPC rows for what a tile event imposes on each cell, and one over the events for who stands there; on Vampires Dawn's Shannar, with 8 walkers, 0.18 frames a tick"
type: optimization
game: vampires-dawn
status: done
status-changed: 2026-12-06T23:32:00-03:00
created: 2026-12-06T18:19:14-03:00
assignee: taro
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

### 2026-12-06, Cardón: ask first whether the tile event stands there

the-advocate `b7f8bfaa`, branch `cardon-vd-cuts`. Not one pass instead of
two: `pass_has`, which said whether some row may impose, now says which
when it is one event —0 none, the event plus one, `PASS_SEVERAL` past
one—, set by `pass_look` when the table loads and by `page_graphic`
(`pass_note`), never taken back until the next map. With one,
`pass_with_event` asks `pass_near` whether that event stands on the cell,
and walks the rows only then, as before, so the last row that imposes still
wins; with several it walks as before. The hero's steps too. Shannar and
Shannar danach have one tile event (event 8); Asgars Schloss has ten, and
walks as before; Klennar none. `pass_look` moved from bank 1 to FAR4.

A first version kept a list of up to sixteen events in far RAM: Desert
Nightmare has four bytes of far RAM left, and it did not link. One event
is what Shannar needs, with no RAM.

Measured with `just profile vampires-dawn`: 15 calm at (17,10) 1.34 → 1.13
frames per tick, work 0.98 → 0.91, `cell_allowed` 0.14 → 0.07 frames a
tick; a refresh each tick on 15, 2.34 → 2.13. `cell_blocked`, the pass
over the events for who stands on the target, is left: 0.055 frames a tick
there, about twelve lines per step, already a tight loop.

### 2026-12-06, Cardón: to testing

What ran, on the stack of the six cuts (the-advocate `17fe9bb1`, ports
`ead1047d`, with `.local-tools/bin` of that worktree on the PATH): `just
test`; `SOUNDFONT=…/FluidR3_GM.sf2 just test-game`, 1581 passed; `just
lint` with the same SoundFont, Goombario clean; ABL's `just tests`, 664
passed; the ports' `just build` —every game links— and `just boot`, 241
passed. No golden moved. For taro to play:
`/shared/builds/vampires-dawn-cuts/` (sha1 `ba11cb82`), from the branch.
To install when merging: `advocate` (the event compiler and the runtime).

No test has a map with exactly one tile event and walkers stepping beside and onto it: Shannar is that, measured, not tested.

### 2026-12-06, Hornero: done

Closed on taro's test: they played Vampires Dawn from main (the-advocate
`ed71788a`) on the FX Pak up to Asgar's castle, with and without rain, and
report it playable, with no lag that bothers and only the shadows as an
ugly visual bug. In Mesen2 Schauerwald's lag counter stayed at zero; the
thunder costs about one frame.

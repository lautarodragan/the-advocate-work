---
name: "The hub's graphicless events wander"
description: "Event pages of the test game that do not say how they move take RM2k's default, random, so the hub's chain, every-frame and jump-away events walk off their cells unseen; the camp's did the same and broke a save test"
type: test
game: test-game
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-11-30T06:56:23-03:00
assignee: taro
agents: [calandria, Mulita]
author: calandria
links:
  found-in: [the-move-menu-shop-title-and-saving]
  found: [a-walker-at-frequency-8-out-of-sight-keeps-its-route-slot]
---

Seen by Calandria on 2026-11-30, on the move's merged tree (the-advocate
`5817c4d2`), doing
[`the-move-menu-shop-title-and-saving`](the-move-menu-shop-title-and-saving.md).

An event page's `move_type` defaults to random —liblcf's
`generator/csv/fields.csv`, `EventPage,move_type`, default 1— and the dump
leaves defaults out, so a page in `src/maps/` without `"move_type"` moves at
random, graphic or not. On the camp, map 33, that sent the save point and
the barrel wandering and turned the second save of
`test_the_slot_screen_loads_the_chosen_one` red; they say `stationary` now
(the-advocate `2e11e2b4`, branch `calandria-reds`).

The hub, map 1, has the same: booted with `release` and 1,200 ticks run,
`ev_pos_buf` has **Chain 5** gone from (18, 5) to (17, 7), **Chain 6** from
(18, 6) to (14, 8) and **Every Frame** from (18, 7) to (16, 9); the others
without a `move_type` (Chain 1-4, Jump Away, Guide, Tester, the Shelves…)
are boxed in or did not move in that run. They are below the hero, so
nothing walks into them, and no test is red for it; but a test that looks at
where they are, or a Chain page started by walking on it, depends on the
dice. Reproduce: `sess = boot(core)`, `sess.run(1200)`, and compare
`sess.event(i)` with the map's `x`, `y`.

What to do: `"move_type": "stationary"` on every page that is not meant to
move —on map 1 from `tests/hub.py`/`hub.toml` if they write those events,
then `python3 tests/hub.py`—, and perhaps a test that every event page of
the test game says how it moves, so the default does not come back.

## Log

### 2026-11-30, Hornero: promoted

Promoted by Hornero: verified by Calandria with 1200 ticks on the hub, the fix
(`stationary`) is not in doubt, and graphicless events change nothing that is
seen.

### 2026-12-17, Hornero: Queued by taro, and taken

Checked on 2026-12-17: 372 of the test game's 1116 event pages do not say how they move, 312 of them on map 1, which tests/hub.py writes.

### 2026-12-17, Mulita: Every page says how it moves, and a test asks for it

The 372 pages looked at one by one: 303 are the Guide's, the Tester's and
the Shelf's, written by `tests/hub.py`, which now writes the key; 69 by
hand, 9 on map 1 and 60 on 24 other maps. None is there to walk —they are
parallel and automatic pages with no graphic, second pages that switch
something off, the crossing's two events on one cell, the theatre's
Prompter, the Bird's page once it has flown—, so all are `stationary`. The
ten pages that say `random` already said it.

`tests/test_moves_said.py` reads `src/maps/`, runs no ROM, and is red for a
page without the key: red before, with the 372.

### 2026-12-17, Mulita: The suite: one test lived on the dice

`just test-game` whole, with FluidR3_GM: 1983 passed, 7 skipped, 1 xfailed,
and one red on both cores, `test_flight.py`. No golden moved, and no other
test's timing.

The walkers' draws come from one generator, `walk_rng`, which starts at the
same seed on each boot: the hub's events no longer draw from it, so the
flight's walkers got other draws. The test asked that eight of the ten
wanderers walk, and one of the three that flee runs east ahead of the hero
and, in about half of 20 draws tried, is still in sight there with its
slot, so seven have one: the console does right and the test was green by
its draw. It now takes off the eight the ones that flee that were in sight.
Green on both cores, and on 23 of 24 draws in snes9x.

The one left is a bug of the engine, not fixed:
[`a-walker-at-frequency-8-out-of-sight-keeps-its-route-slot`](a-walker-at-frequency-8-out-of-sight-keeps-its-route-slot.md).

### 2026-12-17, Mulita: Ran, and what to install

the-advocate `63348ed5`, the ports `13d1720c`, the book `f6ff719`, all
`mulita-three`: `just test` 38 passed, `rm2k-snes-screens`' tests green,
`just lint` clean, `just boot` 284 passed, ABL's `just tests` 660 passed and
2 skipped. When merging, `just install advocate`.

### 2026-12-17, Hornero: Merged and verified

Merged into main and pushed: the-advocate f87f0f63, ports 5784b294, docs 572b5cf1. The merged trees are Mulita's branches', so her runs hold; the test game's whole run had test_flight.py's two reds, fixed after it and run alone, and CI plays it whole on this push.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale

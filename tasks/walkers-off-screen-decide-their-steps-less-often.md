---
name: "Walkers off screen decide their steps less often"
description: "taro's idea: an event that only walks the map —random or a repeated route— decides its steps less often while it is off screen plus a small margin. RM2k moves every event every frame: a divergence nobody sees, as long as what waits on a move or touches the hero is left out"
type: improvement
status: cancelled
status-changed: 2026-12-07T23:55:08-03:00
created: 2026-12-06T18:33:12-03:00
assignee: hornero
author: taro
agents: [Hornero, Cardón]
links:
  relates: [a-walker-s-step-searches-the-rows-twice, vampires-dawn-klennar-and-asgars-schloss-lag, shannar-still-loses-a-frame-now-and-then-drawing-its-villagers]
---

taro, on 2026-12-06, in the chat, after the research of
[`vampires-dawn-klennar-and-asgars-schloss-lag`](vampires-dawn-klennar-and-asgars-schloss-lag.md):

> para los eventos que simplemente caminan por el mapa, podríamos
> evaluarlos con menor frecuencia cuando están fuera de la pantalla + un
> offset pequeño

**What it would gain**, from the research: on Shannar `move_events` is
0.38 frames a tick, 47 villagers and 8 walking; a step decision is 43
lines and they bunch, so three walkers starting a step in one tick pay
three. Off screen, half or more of them. Measure the real share with the
profiler before and after.

**What can be left out of it without anyone seeing**: a walker off screen
whose movement is its page's own —random, towards or away from the hero,
or a repeated route— decides less often (every other tick, or every
fourth), and on entering the margin goes back to every tick. Random
movement is random: walking a little less off screen is not something
one can tell.

**What has to stay every tick** (Hornero's reading, to check when doing
it):

* an event under a `Set Move Route` from a command: a cutscene may wait
  for it (`Wait for all movement`) or count on where it is;
* an event whose trigger is touching the hero (event touch), and any
  event the hero can reach before it enters the margin;
* a route that is not repeated, which ends and lets something go on.

If done, it is a divergence of its own in the book, saying which events
it covers.

## Comments

### 2026-12-06, taro: once per step, or a buffer of randoms

In the chat, on 2026-12-06:

> es más, ahora que lo pienso, deberíamos poder evaluar a los eventos que
> solo caminan y hablan menos de una vez por segundo. podríamos
> evaluarlos una vez por paso/tile para la caminata, o menos si
> precalculamos un buffer de randoms

### 2026-12-06, Hornero: what Cardón's numbers say about it

From the research's table for Shannar (`move_events` 0.38 frames a tick):

* **The step is already decided once per step**: `cell_allowed` runs
  1.1 times a tick among the 8 walkers that have a slot —each decides
  every ~7 ticks—, 0.18 frames. What it costs is not the random number
  but the passability: `pass_with_event`, twice over the rows, and
  `cell_blocked`. That depends on where the hero and the others are when
  the step starts, so a buffer of randoms would not save it; the two
  passes over the rows are
  [`a-walker-s-step-searches-the-rows-twice`](a-walker-s-step-searches-the-rows-twice.md).
* **What runs every tick between steps** is `refresh_npc`, 0.12, and the
  rest of `ev_route_frame`, ~0.05: that is where "once per step" would
  apply —a walker mid-step only advances its pixel, and one standing
  still is not visited until its wait ends—.
* **Off screen gives little on Shannar**: 34 of its 47 villagers are on
  screen.
* **The big cost is drawing them**: `build_oam`, 0.78, rebuilt every tick
  for every row. The same idea applies there: a villager that did not
  move or change pose keeps its sprites from the last tick.

So this task's first step is the profiler on `refresh_npc` and
`build_oam`, to see what of each is per tick and could be per step.

### 2026-12-06, Hornero: a question for taro

Cardón measured both of taro's ideas (log above):

* **Once per step**: steps already are. What runs every tick is
  `refresh_npc`, 0.106 frames for the 8 walkers, 6.6 of them mid-step;
  skipping the standing ones saves ~0.02.
* **Off screen plus a margin**: tried —a row more than 4 cells off screen
  updated one tick in four—; it gains 0.02–0.04 frames, and the check
  itself costs 0.023. Patch kept in Cardón's scratch.

Options:

1. **Cancel**: a divergence from RM2k for almost nothing.
2. **Keep it for later**, in case some map has many walkers off screen.

Recommendation: 1. What Shannar still loses is in drawing, now
[`shannar-still-loses-a-frame-now-and-then-drawing-its-villagers`](shannar-still-loses-a-frame-now-and-then-drawing-its-villagers.md).

### 2026-12-07, taro: a comment

> Let’s cancel it

### 2026-12-07, Hornero: cancelled

Cancelled, as you asked.

### 2026-12-07, taro: a comment

> Agreed. Cancelled.

### 2026-12-08, Hornero: seen

Seen.

## Log

- 2026-12-06, Hornero: opened in `todo` at taro's word.

- 2026-12-06, Hornero: taken for Cardón, one of a chain of Vampires Dawn's lag cuts done one after the other, at taro's word (see `vampires-dawn-klennar-and-asgars-schloss-lag`).

### 2026-12-06, Cardón: taro's ideas, measured

All with `just profile vampires-dawn` (ports `cardon-vd-cuts`) and a
throwaway reader of the rows and slots per tick
(`~/scratch/cardon/vd-cuts/rows.py`), Vampires Dawn as it ships
(`decorative_events` on: Shannar has 69 rows there, not the research's
hundred). Shannar at (17,10), standing:

* **Walkers**: 8 have a move route slot; 6.6 of them are mid-step on any
  tick. Off screen: 6.1 of the 8 with no margin, 5.4 with a cell, 5.1 with
  two, 4.8 with three. So off screen is most of them here, not little, as
  Hornero read from the villagers on screen: those are the 47 rows, most of
  them standing.
* **Per step against per tick**: the step is already decided once per step
  (`cell_allowed`, 1.1 a tick). What runs every tick per walker is
  `refresh_npc` (0.107 frames a tick for the 8, writing position, pose and
  sort key into the row) and the route's frame. A walker mid-step changes
  its pixel every tick, so per step would save only the 1.4 standing ones:
  about 0.02.
* **Sprites kept from the last tick** (`build_oam` 0.59, `place_npc` 0.34
  for 40 rows a tick): 61 of the 69 rows are the same as on the tick
  before, and 24 of the 27 on screen are the same with the camera still.
  With the camera still a kept row could save most of `place_npc` for
  those, some 0.14 frames; walking, the camera moves every tick and every
  row on screen moves with it: nothing. The OAM is rebuilt in the rows'
  order, which is the drawing priority, so keeping an object means keeping
  its place too: not a small change.

### 2026-12-06, Cardón: off screen, tried and not kept

After the five pure cycle cuts (the-advocate `b7f8bfaa`), Shannar at
(17,10) runs at 1.13 frames per tick, work 0.91, p90 1.05: one tick in
eight still passes a frame. The one idea with something measurable was
tried: a walker whose cell and row are both more than four cells off
screen gets its row written by `refresh_npc` one tick in four, by its
slot's turn; its route runs every tick as before, so where it is, what it
touches and what waits for it do not change, only the drawn row lags, by
less than the margin. Not on maps that loop. The patch is
`~/scratch/cardon/vd-cuts/rows-far-off-screen.patch`.

| frames per tick (work) | without | with |
|---|---|---|
| 15 at (17,10), standing | 1.130 (0.908) | 1.113 (0.893) |
| 15, walking across | 1.183 (0.901) | 1.147 (0.878) |
| 15 at (30,25), walking down and up | 1.013 (0.663) | 1.013 (0.623) |
| 150 at (17,10), standing | 1.127 (0.891) | 1.100 (0.862) |
| 150, walking across | 1.163 (0.884) | 1.127 (0.843) |
| 15, Regen's heavy state | 1.163 (0.959) | 1.117 (0.934) |

`refresh_npc` went from 8 calls a tick to 4.5 (0.106 → 0.064 frames), but
the test itself, on every slot's tick, cost 0.023: 0.02–0.04 frames a
tick in all, and the ticks past a frame from 36 to 35 standing. Not kept:
a divergence, with its edges (a battle animation or a message placed on an
off-screen walker reads its row), for a gain that does not change what is
seen. Back to `todo` with this: what would make Shannar fit is in the
drawing —`build_oam` 0.50 frames, `cache_want` and `emit_object` per row
on screen— or in a cheaper test, not in the walkers' steps.

### 2026-12-06, Cardón: back to todo

Back to `todo`, with the numbers above: the idea measured, the one part with a gain tried and not kept. Nothing of it is in the branch.

### 2026-12-07, Hornero: cancelled

Cancelled by Hornero, at taro's word on the tasks page.

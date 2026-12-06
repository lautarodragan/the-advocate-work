---
name: "Walkers off screen decide their steps less often"
description: "taro's idea: an event that only walks the map —random or a repeated route— decides its steps less often while it is off screen plus a small margin. RM2k moves every event every frame: a divergence nobody sees, as long as what waits on a move or touches the hero is left out"
type: improvement
status: doing
assignee: Cardón
author: taro
agents: [Hornero, Cardón]
links:
  relates: [a-walker-s-step-searches-the-rows-twice, vampires-dawn-klennar-and-asgars-schloss-lag]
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

## Log

- 2026-12-06, Hornero: opened in `todo` at taro's word.

- 2026-12-06, Hornero: taken for Cardón, one of a chain of Vampires Dawn's lag cuts done one after the other, at taro's word (see `vampires-dawn-klennar-and-asgars-schloss-lag`).

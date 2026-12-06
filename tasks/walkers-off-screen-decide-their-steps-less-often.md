---
name: "Walkers off screen decide their steps less often"
description: "taro's idea: an event that only walks the map —random or a repeated route— decides its steps less often while it is off screen plus a small margin. RM2k moves every event every frame: a divergence nobody sees, as long as what waits on a move or touches the hero is left out"
type: improvement
status: todo
author: taro
agents: [Hornero]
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

## Log

- 2026-12-06, Hornero: opened in `todo` at taro's word.

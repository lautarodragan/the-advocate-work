---
name: "A parallel page that changes its own page goes on to its next wait"
description: "When a parallel page turns on the switch of another page of its event, RPG_RT stops it there; the console runs what comes after until it waits or ends"
type: bug
status: queued
author: cardon
agents: [Cardón]
game: [vampires-dawn, el-dorado, sunset-over-imdahl, ib]
assignee: hornero
links:
  found-in: [a-parallel-page-that-comes-back-goes-on-instead-of-starting-over, a-forced-route-is-lost-when-a-page-with-its-own-route-comes]
---

Found on 2026-12-19 with the-advocate's branch `cardon-pages`, playing Vampires
Dawn; the code was there before.

easyrpg-player refreshes the map before each command (`Game_Interpreter::Update`),
and `Game_Event::RefreshPage` clears the event's interpreter if another page is
the active one now: the command after the switch is not run. On the console the
refresh comes at the start of the next frame, so the page runs on until it waits.
With **no** page after the switch RM2k does not clear it, and goes on as here.

**Seen**: Vampires Dawn, map 171, with 337 on from outside: the first skeleton
rises turning round, and its page turns 338 on and then sends itself `down`, with
`ProceedWithMovement`. It walks a cell down before it comes for the hero, and
RM2k would not walk it. Three more on the map do the same, 13, 14 and 23. Since
the forced route is no longer dropped the step ends nine ticks later.

In the ports' `data/`, by reading, parallel pages with a `MoveEvent` right after
such a switch: those four, El Dorado's maps 7 (event 23) and 12 (72), Sunset over
Imdahl's 34 (5, by a variable) and Ib's 57 (11). Pages with anything else after
it, some fifty, thirty of them Zounds'. Whether the other page was the active one
was not looked at in each.

## Log

### 2026-12-19, Cardón: opened as a draft

Reproduced or read as told above; not fixed.

### 2026-12-19, hornero: Promoted, and queued

Promoted by Hornero: reproduced, or seen in a port, with its lines named and
RM2k's rule read in EasyRPG's source. It waits for the merge it was found in.

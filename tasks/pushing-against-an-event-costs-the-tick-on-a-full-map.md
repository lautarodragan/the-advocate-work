---
name: "Pushing against an event costs the tick on a full map"
description: "On The Longing Ribbon's map 7, holding the direction against the closed gate takes two frames for many ticks —every one, with rain—, while walking the same place takes one"
type: bug
status: testing
status-changed: 2026-12-22T07:47:10-03:00
created: 2026-12-21T21:33:44-03:00
author: cardon
game: the-longing-ribbon
assignee: taro
agents: [Cardón]
links:
  relates: [an-event-drawn-with-a-tile-takes-an-object-four-times-its-size, a-route-that-ended-goes-on-costing-the-tick]
  found: [a-route-that-ended-goes-on-costing-the-tick]
---

Found measuring the lag at the gates, the-advocate branch `cardon-tile-events`. Map 7 from
(30, 53), snes9x, `~/scratch/hornero/lag/walk.py`'s legs: "up" held for 90 ticks walks the hero two
cells, 32 ticks, and then he pushes against the closed gate for the other 58.

| | walking up, 32 ticks | pushing up, 58 | pushing down, 58 |
|---|---|---|---|
| `main` `9c556f25`, debug build | 0 slow | 58 slow | 58 slow |
| branch, debug build | 0 | 53 | 7 |
| branch, debug build, 45 drops | 0 | 58 | 58 |

The branch is right at the edge of a frame there: a few cycles in `build_oam` moved its count
from 6 to 35 and to 53 between builds of the same day.

Against a wall, elsewhere on the same map, pushing costs nothing: 0 slow of 80 on the branch, with the
game's own rain.

So the 1.644 frames per tick measured on `main` are the pushing and not the walk. What a tick
that pushes does and one that walks does not was not profiled: the step's checks against every
event, and the search of who is touched, are the first to look at. `just profile` cannot hold a
direction against a wall today: its `walkv` goes through them.

## Log

### 2026-12-21, Cardón: Opened

Opened from the measurements of the gates.

### 2026-12-22, hornero: Promoted

Promoted by Hornero: measured, felt while playing, and faster for the same result has nothing to
choose.

### 2026-12-22, hornero: taken for Cardón

Launched with Cardón, who measured it.

### 2026-12-22, Cardón: the page table, halved

`just profile the-longing-ribbon 7:30:51:holdup` —`hold<direction>` is new, in the ports' profiler—,
against the same cell standing still, in frames per tick:

| | standing | pushing, before | pushing, after |
|---|---|---|---|
| frames per tick | 1.000 | 1.967 | 1.000 |
| the tick's work | 0.537 | 1.003 | 0.690 |
| `move_hero` | 0.004 | 0.454 | 0.147 |
| `active_layer`: does who is in front stop him | | 0.175 | 0.022 |
| `seek_event_page`: does his page answer a touch | | 0.173 | 0.020 |

Both walked the map's whole page table for one event's pages, on every tick; a step that starts
onto a free cell asks for neither, and a wall has nobody in front. The table is in the order of the
events, so `pages_of` (`runtime/action_key.s`) halves it to the event's first page and the walks go
on from there. The pages and the conditions looked at are the same. A boot map with test cases has
event 0's pages at the end; the order is counted from the first page's event, and `check_counts` in
rm2k-snes-mapdata refuses a table in any other.

What is left of the push are the two walks of every event's cell, `action_in_cell` 0.043 and
`cell_blocked` 0.037, one compare a row, and the step's own checks.

`walk.py`, snes9x, slow ticks, the same with rain and without:

| | up, 90 | still by the gate, 60 | down, 90 | left, right |
|---|---|---|---|---|
| before | 53 | 1 | 7 | 0 |
| after | 0 | 0 | 0 | 0 |

Test: `test_longing_ribbon.py`, sixty ticks against the gate, on both cores: 55 slow before, none
after. Bytes on The Longing Ribbon: bank 0 gives back 50, FAR4 takes 100.

### 2026-12-22, Cardón: to testing

Branches `cardon-box`, with `main` of 2026-12-22 merged: the-advocate `ee444f61`, the ports
`2e6482a5`, the book `dc0d298`. To install when merging: `advocate`.

Run on that tree, all green: `just lint`; `just test` 41 passed; `just test-game` 2560 passed, 8
skipped, 1 xfailed, with FluidR3 GM; A Blurred Line's `just tests` 660 passed, 2 skipped (`abl.sfc`
`9f65191d…`); the ports' `just boot` 336 passed. The crate rm2k-snes-mapdata's own tests, before
the merge. No golden changed.

A first round of the test game, before the merge, gave 13 reds in `test_music_package`,
`test_msu_versions` and `test_shared_song`: it was built with Microsoft's SoundFont, whose samples
are lighter, and those cases ask for a package that does not fit.

Not measured: how much other games gain. Only The Longing Ribbon was profiled.

### 2026-12-22, hornero: In main

the-advocate `317c2bf6`, ports `dc274b6f`, with the merged tree checked whole: the same tree, file by file, as the branch's, on which Cardón ran `just test` 41, lint, boot 336, ABL 660 and the test game 2560.

### 2026-12-22, hornero: taro: there is still lag, with the rain

taro, in chat, of The Longing Ribbon's map 7:

> solo hay lag en ese mapa si el clima está prendido (la lluvia). Si lo apago con el debug menu, no hay lag.

It is against what was measured here, no slow tick with rain or without. To be measured again.

### 2026-12-22, hornero: Measured again: the rain of before drew no drops

`walk.py` writes two bytes of `FAR_WEATHER`, the kind and the strength, and not the third, the count of
drops: `oam_slot` is 104 with its "rain" and without, so its table above, "the same with rain and
without", compares two dry maps. With the count written, 45, or with the game's own rain after the
scene, the OAM does fill, 128.

On today's build (the-advocate `94e742b0`, ports `55fbfaae`), with drops, debug build: from (30, 53),
(30, 46) and (30, 40), standing and holding each direction, snes9x and bsnes take a frame a tick,
one slow tick of 70 at most, the same as dry; after the scene, too. **So taro's lag is not reproduced on these two cores.** taro
plays in Mesen: its core is being measured.

### 2026-12-22, hornero: Measured on Mesen2's core too

`tests/profiler.py`, the same build, 40 ticks a state, 45 drops where it says rain:

    == 7:30:53: 10479 lines = 40.00 frames over 40 ticks = 1.000 frames/tick
       work per tick (frames, without the wait and the pump): mean 0.546, median 0.542, p90 0.576, max 0.580; over one frame: 0 of 39
    == 7:30:53:w=1,1,45,52,18: 10479 lines = 40.00 frames over 40 ticks = 1.000 frames/tick
       work per tick (frames, without the wait and the pump): mean 0.669, median 0.668, p90 0.691, max 0.698; over one frame: 0 of 39
    == 7:30:46:w=1,1,45,52,18: 10479 lines = 40.00 frames over 40 ticks = 1.000 frames/tick
       work per tick (frames, without the wait and the pump): mean 0.708, median 0.706, p90 0.733, max 0.752; over one frame: 0 of 39
    == 7:30:46:holddown:w=1,1,45,52,18: 10479 lines = 40.00 frames over 40 ticks = 1.000 frames/tick
       work per tick (frames, without the wait and the pump): mean 0.747, median 0.821, p90 0.828, max 0.851; over one frame: 0 of 39
    == 7:30:51:holdup:w=1,1,45,52,18: 10479 lines = 40.00 frames over 40 ticks = 1.000 frames/tick
       work per tick (frames, without the wait and the pump): mean 0.816, median 0.813, p90 0.844, max 0.855; over one frame: 0 of 39

The rain costs 0.12 of a frame a tick, 0.546 to 0.669 at (30, 53). Not measured on this core: the map
after its scene, with the gates open, and walking left and right. What is left to know from taro is
which build it was —the push's fix is in the one of 2026-12-22— and when the lag is felt.

### 2026-12-22, hornero: taro's capture: today's build, map 3

taro sent a capture of the debug screen: build `94e7 42b0 / 55fb faae`, today's, on map 3, "First
Floor", at (23, 102). So it is not an old build. Nothing written with it: whether the lag is there or
the capture only shows the build is still to be asked.

That cell, dry and with 45 drops, standing and walking each way: snes9x and bsnes take one slow tick of
90 walking down, the same with rain and without. On Mesen2's core:

    == 3:23:102: 15719 lines = 60.00 frames over 60 ticks = 1.000 frames/tick
       work per tick (frames, without the wait and the pump): mean 0.376, median 0.374, p90 0.378, max 0.405; over one frame: 0 of 59
    == 3:23:102:w=1,1,45,52,18: 15719 lines = 60.00 frames over 60 ticks = 1.000 frames/tick
       work per tick (frames, without the wait and the pump): mean 0.622, median 0.622, p90 0.634, max 0.656; over one frame: 0 of 59
    == 3:23:102:walkv40:w=1,1,45,52,18: 16243 lines = 62.00 frames over 60 ticks = 1.033 frames/tick
       work per tick (frames, without the wait and the pump): mean 0.578, median 0.538, p90 0.672, max 1.260; over one frame: 2 of 59
    == 3:23:102:walkh40:w=1,1,45,52,18: 15719 lines = 60.00 frames over 60 ticks = 1.000 frames/tick
       work per tick (frames, without the wait and the pump): mean 0.545, median 0.531, p90 0.634, max 0.656; over one frame: 0 of 59

The rain costs twice what it does on map 7, 0.25 of a frame a tick, 0.376 to 0.622, and still fits.

### 2026-12-22, hornero: taro's cells on map 7, not reproduced yet

taro, in chat, counting with Mesen's lag counter, on that build:

> en el tercer save estoy en una posición en la cual el lag aumenta constantemente, sin moverme. es justo en una de las filas de las rejas.
>
> en ese mapa, fuera de algunos lugares específicos, no hay frames de lag contados por Mesen si no _camino_.... pero los hay incluso si camino contra algo, como una pared,  y algunas paredes causan más lag que otras, por alguna razón. `(35,44)`, por ejemplo, tiene 100% de lag mientras intento caminar hacia arriba.`(36,44)`, caminando contra la pared de la derecha, causa menos lag. Es medio impredecible (no es constante cuántos frames de lag entran por frame sin lag), pero parece oscilar entre 1 frame de lag cada 2 a 5 frames sin lag.

> Caminando libremente (sin chocar contra cosas), parece haber 1-2 frames de lag por tile caminado...

Mesen counts a frame in which the ROM does not read the pad, and the ROM reads it once a tick, so its lag
frames are our slow ticks.

At those cells with 45 drops, by a teleport from a new game and after the scene that opens the gates:
snes9x and bsnes take a frame a tick, with 2 slow of 90 at the worst. On Mesen2's core:

    == 7:35:44:holdup:w=1,1,45,52,18: 20959 lines = 80.00 frames over 80 ticks = 1.000 frames/tick
       work per tick (frames, without the wait and the pump): mean 0.734, median 0.733, p90 0.744, max 0.779; over one frame: 0 of 79
    == 7:36:44:holdright:w=1,1,45,52,18: 20959 lines = 80.00 frames over 80 ticks = 1.000 frames/tick
       work per tick (frames, without the wait and the pump): mean 0.754, median 0.752, p90 0.763, max 0.794; over one frame: 0 of 79
    == 7:35:44:w=1,1,45,52,18: 20959 lines = 80.00 frames over 80 ticks = 1.000 frames/tick
       work per tick (frames, without the wait and the pump): mean 0.658, median 0.656, p90 0.664, max 0.691; over one frame: 0 of 79
    == 7:30:46:walkh40:w=1,1,45,52,18: 21483 lines = 82.00 frames over 80 ticks = 1.025 frames/tick
       work per tick (frames, without the wait and the pump): mean 0.814, median 0.836, p90 0.866, max 1.473; over one frame: 2 of 79

So the core alone does not explain it, and what is left is the state of taro's game. The `.srm` that came does
not have those saves: its first slot, of today's build, is on map 102, the second is an old build's, and the
third is empty. taro is looking for the right one.

### 2026-12-22, hornero: The cause of the lag that is left: routes that ended

taro's second `.srm` has it: from its first slot, beside the map, walking in and playing the scene, there
are slow ticks under the rain, standing too. It is not the push: twelve route slots stay busy after the
scene. In `a-route-that-ended-goes-on-costing-the-tick`.

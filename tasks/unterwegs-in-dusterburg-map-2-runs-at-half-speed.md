---
name: "Unterwegs in Düsterburg: map 2 runs at half speed"
description: "At (44, 24) taro sees one lag frame for every two; a tick's work there is right at one frame, and nine hundredths of it is the 28 automatic common events' switches read twice every tick"
type: bug
game: unterwegs-in-dusterburg
status: testing
status-changed: 2026-12-26T03:40:32-03:00
created: 2026-12-25T23:16:33-03:00
author: hornero
assignee: taro
agents: [Calandria]
---

taro, 2026-12-25, playing the build delivered that day (`7efd9a08a` / `2840877f`), in chat:

> pequeño reporte: acá tengo 100% de lag (según mesen, 2 frames de juego = 1 frame de lag, consistentemente)

![The debug screen: map 2, hero at (44, 24)](images/unterwegs-in-dusterburg-map-2-runs-at-half-speed/debug.png)

**Measured by Hornero**, with the ports' `just profile` on `carpintero-dusterburg` (`7e4b7e2c`), jumping there from a new game:

| state | frames per tick | work, median | p90 | ticks past a frame |
|---|---|---|---|---|
| standing at (44, 24) | 1.29 | 0.94 | 1.11 | 55 of 199 |
| pushing up from there | 1.70 | 1.04 | 1.89 | 137 of 199 |
| standing, switch 3460 on, as the intro leaves it | 1.33 | 0.95 | 1.12 | 37 of 119 |
| standing at (20, 15) | 1.18 | 0.87 | 1.08 | 21 of 119 |

**The work is right at one frame**, and a tick past it costs two. taro's 2.0 is not reproduced: something of a real game —the
tint, the party, a switch— adds what is missing. The rain is not it: without it, the same.

**Where a tick goes**, standing, in frames: `move_events` 0.36 (12 walkers), `build_oam_of_tick` 0.33 (23 rows), the automatic common
events 0.09, the effects streamed from the `.msu` 0.06, the hero 0.05, the rain 0.07 in all.

**The clear one**: `common_start` and `common_waiting`, in `runtime/common_events.s`, each read the switch of every automatic common
event on every tick; this game has 28 or 29, so 56 `switch_of` calls, 0.09 frames, on every map of the game. Their answer only changes when a
switch does, or the map.

**Not explained**: the ticks of 1.88, about one in eight, twice the median; and what pushing a wall costs, 0.09 more in the hero and 0.15 in the effects.

## Log

### 2026-12-25, hornero: taro: the tint is much of it

taro, in chat:

> Respecto al save del lag: justo estaba revisando, y pude observar que el lag es menor... y luego incrementó notoriamente... durante un tint.
>
> hay lag constantemente, igualmente. eliminé a un monstruo que se me acercó, unos cerdos, y el lag luego parece haber bajado.
>
> `Map 0002 "Krötenwald", event 0006 "EV0006" at (37, 23), page 2, line 1: Tint Screen: (R40,G40,B40,S90), 2.0s`
>
> sin embargo, hay bastante lag incluso sin el tint. probé apagar el clima y no parece haber cambiado el lag. probé apagar el tint via debug menu y eso sí disminuyó mucho el lag.

Passed to Calandria.

### 2026-12-25, Calandria: the steady 2.0, reproduced

**Two things give the steady 2.0, and neither is in a jump that stands still:**

* **A tint on its way.** `event_tint` is 0.585 frames a tick while it moves, and every tick passes the frame: 2.034 frames a
  tick, 117 ticks of 117. taro's cell is beside one: event 27, at (45, 24), starts the 100,100,100,100 fade when stepped on.
* **Pushing.** 1.92 frames a tick held against the wall at (44, 24), over 900 ticks. Standing there, 1.51, not 1.29: 200 ticks are too few,
  the walkers bunch.

**A tint that has arrived costs nothing**: at (38, 24), with `tint_r`..`tint_s` read as 40, 40, 40, 90, the work is the same as at neutral to the
thousandth, 0.749. So forcing it off helps while it moves. The switches written before a jump did take: the tint had arrived before the measure began.

**The ticks of 1.88 were the profiler's**: it did not watch the `LOOSE_*` segments, so a call into one never popped and the end-of-tick
pump, which streams the effects in what is left of the frame, counted as work. Fixed, with `on<n>` to turn a switch on once settled.

### 2026-12-26, Calandria: the cuts in the runtime

the-advocate, branch `calandria-half-speed`, in commits apart; `just profile` on the whole game, 600 or 900 ticks from the jump, frames per tick and, in brackets, the mean work of a tick:

| | standing (44, 24) | pushing up from there |
|---|---|---|
| before | 1.51 (1.01) | 1.92 (1.20) |
| who imposes on a cell, only among the lowest layer's rows; the common events' switches, only when something changed | 1.14 (0.88) | 1.59 (1.04) |
| who stands on a cell, eight events a turn | 1.10 (0.86) | 1.46 (1.00) |
| the OAM's walk asks the X first | 1.05 (0.84) | 1.42 (0.98) |
| a walker on its cell is not sorted; tiles across an edge | 1.04 (0.83) | 1.32 (0.95) |
| a moving row refreshed without copying its slot | 1.03 (0.80) | 1.23 (0.93) |
| who imposes, four rows a turn | 1.02 (0.80) | 1.17 (0.92) |
| a character that keeps its slot of the sprite cache is told so at once; the objects hidden without a loop | **1.02 (0.76)** | **1.08 (0.86)** |

Walking up and down there, 1.02 (0.75). Of 300 ticks, 5 pass the frame standing, 5 walking and 21 pushing.

**The game's twenty maps with the most walkers**, one place each: fourteen lost ticks. The ones that lost the most, in frames a tick, 150 ticks before and 300 after:

| map | before | after | |
|---|---|---|---|
| 337 | 1.64 | 1.28 | a picture's wave, 0.58 of the frame: [a draft](a-big-picture-s-wave-costs-more-than-half-the-frame.md) |
| 207 | 1.23 | 1.03 | |
| 348 | 2.02 | 2.00 | fifty characters on one screen: [a draft](fifty-characters-on-one-screen-go-at-half-speed.md) |
| 122 | 1.21 | 1.02 | |
| 108 | 1.17 | 1.01 | |
| 141 | 1.62 | 1.20 | the rain at half strength, 0.2 of the frame |
| 321 | 1.30 | 1.07 | |
| 124 | 2.00 | 1.12 | |
| 123 | 1.64 | 1.02 | |
| 109 | 1.09 | 1.01 | |

**The common events' switches.** `common_none` says that the last look found none on; a refresh asked for, or taken, has them read again. Whoever writes a switch
already asks for a refresh, the tests that write RAM too, so nobody has to remember it. The byte comes out of the six `refresh_npc` gave back.

**What is left** pushing against a wall: the OAM, the twelve walkers, a third of the frame each. No one routine is large any more.

**Shorter ticks found a trap.** On a map with next to nothing to do the tick now ends in the vblank it began in, and `pump_room` took that for a tick that had overrun: the sound effects
that go up in the idle end of the ticks waited for ever, and the page that played one uploaded it whole, in three frames. A Blurred Line's `scene-311` golden caught it; it is fixed and the golden stays.

**The tint on its way still takes the map to 2.03**, and that is not for the runtime to decide: [`a-tint-on-its-way-halves-the-speed-of-a-map-with-many-colours`](a-tint-on-its-way-halves-the-speed-of-a-map-with-many-colours.md), with a question for taro.

**The test**: `test_automatic_commons.py`, on the test game, the Sexton. Seen red in its four cases on both cores with the refresh left out.

### 2026-12-26, Calandria: what the suites caught, and what no test covers

Two things of this branch were wrong and the suites said so: the slot of the cache told at once left out the measure of how far each drawn character is, so the one beside the hero waited for ever (the throng and
the pageant, on both cores), and the short tick above. The Frozen World's turn audio asked for its effect on the very tick it went up; it may be the next one now, and the test looks at both.

**No test covers**: a tile event that walks or is planted by a `ChangeEventLocation` while others stand on the lowest layer, asked by a step on the same tick; and the short tick in the test game, where every map with effects has ticks too long for it: A Blurred Line's `scene-311` is the only guard.

**The same, tick by tick**: on six of the game's maps, eight ways —standing, walking in a square, pushing a wall—, 400 ticks each, `npc_buf` and every visible object of the OAM are the same with the
runtime of `main` and with this one, on Mesen2's core. Throwaway script, not committed.

**taro's own save was not tried**: the numbers are a jump to the cell in a new game.

### 2026-12-26, Calandria: coded

On the last commit of each branch: `just test` 41 passed, `just lint` green, the test game 2955 passed, 8 skipped, 1 xfailed, the ports built whole and `just boot` 670 passed, A Blurred Line's suite 666 passed, 2 skipped. No golden moved.
Vampires Dawn, the mean work of a tick: (50, 100) on 28, 0.51 to 0.46; (17, 10) on 15, 0.64 to 0.53; every tick on time before and after.

To install when merging: `just install advocate`. Branches: `calandria-half-speed` in the-advocate, the ports and the book. `calandria-dusterburg`, in the ports, has only the profiler's two commits over the game's branch, and is not to be merged.

### 2026-12-26, hornero: Merged

On `main`, the-advocate `072dbc52c`, ports `88d3040a`, the book `1b46dbd`: the two branches of the night merged together. On the merged tree, all green: `just test`, `rust-test`, `lint`, the test game (2966 passed), the ports' build and boot (670), A Blurred Line's suite (666). The runtime's diff read.

### 2026-12-26, hornero: delivered

In the builds to play: the-advocate 072dbc52c, the ports 04765986.

---
name: "A big picture's wave costs more than half the frame"
description: "big_wave_table works out each of the 224 lines with its own product, 0.58 frames a tick, where a frame's wave has only 32 different values: Unterwegs in Düsterburg's map 337 loses a tick in four"
type: optimization
game: unterwegs-in-dusterburg
status: testing
status-changed: 2026-12-26T09:28:34-03:00
created: 2026-12-26T01:13:22-03:00
author: calandria
assignee: taro
agents: [Calandria]
---

Found by Calandria on 2026-12-26 in [`unterwegs-in-dusterburg-map-2-runs-at-half-speed`](unterwegs-in-dusterburg-map-2-runs-at-half-speed.md), measuring
the game's maps with the most walkers, with the-advocate's branch `calandria-half-speed` and the ports' `just profile unterwegs-in-dusterburg 337:8:3`.

Map 337 shows a full-screen picture with a wave of strength 1 (event 109, a parallel page), and stands at 1.23 frames a tick, 39 ticks of 149 past the frame. `big_wave_table`
(`runtime/big_picture.s`) is 0.575 frames of each tick; the next one, 0.06.

The routine works out every line on its own: a phase, a look in the sine's table, a product with the CPU's multiplier and its sign. But the phase goes from line to line in steps of
8 out of 256, and the extra step every fourteen lines is another 8, so with one phase for the frame there are **32 different values** and not 224. Working those out once and copying them
to the lines gives the same table for a fraction of the work, and nothing seen changes.

Where it needs care: the value of each line is the same byte for byte, so the old and the new table can be compared whole; and the 32 need somewhere to be for as long as it lasts, with far RAM and `BSS` nearly full.

## Log

### 2026-12-26, hornero: Promoted by Hornero

Promoted by Hornero: measured, the same table byte for byte, and nothing to choose.

### 2026-12-26, Calandria: Done: the 32 scrolls worked out once

The-advocate's `calandria-waves`, `e2bdb63ab`. Sixteen products a frame and not 224 —half a turn on, the sine is the same negated—, into a ring of 32 scrolls and
the first sixteen again; the table is copied from it with `mvn`, fourteen lines at a time, each run starting fifteen after the last. The ring is in the 8 KB of
the ChipSet animation's drawings, beside the two tables: no far RAM nor `BSS`.

**The same table byte for byte**: 960 of them —the ten strengths, the 32 phases, three slides— compared whole with RM2k's arithmetic, green with the routine before and with the new
one, in snes9x and bsnes. `test_the_wave_s_table` keeps forty.

`just profile unterwegs-in-dusterburg 337:8:3`, whole game, ports `04765986`:

| | before | after |
|---|---|---|
| frames a tick | 1.200 | 1.000 |
| work a tick, mean | 0.969 | 0.505 |
| ticks past the frame | 27 of 119 | 0 |
| `big_wave_table` | 0.575 | 0.119 |

### 2026-12-26, hornero: delivered

In the builds to play: the-advocate 0716f6f2d, the ports 87575de9.

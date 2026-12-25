---
name: "What channel 7 draws goes out for a frame when a vblank runs past"
description: "The light in the dark, the hero's feet in a bush and a picture's shadow are HDMA on the channel the poses zero their tiles with; a vblank that ends past its end leaves it there"
type: bug
game: vampires-dawn
status: testing
status-changed: 2026-12-25T11:00:52-03:00
created: 2026-12-25T06:01:55-03:00
author: cardon
assignee: taro
---

Found reading, in the review
[`a-review-of-the-engine-s-new-code-messages-windows-events-and-the-screen`](a-review-of-the-engine-s-new-code-messages-windows-events-and-the-screen.md),
as a suspicion, and measured on 2026-12-25.

## What is seen

For one frame: whole feet in a bush, no light through a hole in the dark, or no
shadow.

## Why

`vram_drain` (`runtime/load_graphics.s`) zeroes a pose's empty tiles by DMA on
channel 7, from `pose_zero`. `hole_hdma`, `shadow_hdma` and `bush_window_hdma`
point the channel back at their tables at the end of the same vblank; one that
ran past its end skips them (`no_window` in `runtime/vblank.s`), HDMAEN keeps
the channel on, and the frame reads `pose_zero` as its table, whose first
byte ends it.

## Log

### 2026-12-25, Cardón: measured, and fixed

Counters in the runtime —the vblanks that run past `no_window`'s `HVBJOY`,
those of them with channel 7 at `pose_zero` and one of the three up, and
the times `hdma_on` came late—, one build a game and a script of the pad, in
snes9x and bsnes:

| | frames | with it up | past | reading `pose_zero` |
|---|---|---|---|---|
| Ib, map 122, the hole: standing, walking and with a box | 1716 | 1458 | 0 | 0 |
| Vampires Dawn, map 201, the bush | 1600 | 266 | 1, in bsnes | **1** |
| Vampires Dawn, map 1, the bush | 1600 | 37 | 0 | 0 |
| A Blurred Line, map 311, the shadow | 1500 | some 100 | 1, without the shadow | 0 |

On Ib's map the vblank asks on line 244 at the latest walking and 255 with a
box: no frame came out dark. So of the three it is the bush that is seen, a
frame of whole feet, and the same lines of code are behind the others.

**Fixed** in the-advocate, `cardon-review`, `18692d457`: `vram_drain` keeps the
channel's registers while it uses them, only in a cartridge with one of the
three and only while one is up. With it, Vampires Dawn's vblank still runs past
and its frame reads its table. It costs some 25 cycles in a vblank with poses
on a cartridge with one of the three, and some 80 while one is up.

Its case, `test_channel_7_kept.py` of the test game, makes every vblank run past
on a cartridge of its own, `test-channel-7`, in the bush and under the light: red before, every frame but
the first. A shadow has no scene there.

### 2026-12-25, hornero: On main: the-advocate 8018e7ac5, ports 15249b11, docs 8fbb97e

Every suite green on the merge: test game 2914, A Blurred Line 665, ports' boot 669, lint, just test and rust-test. It waits for the next delivery.

### 2026-12-25, hornero: delivered

In the builds to play: the-advocate 3baefc0e6, the ports 78c9753e.

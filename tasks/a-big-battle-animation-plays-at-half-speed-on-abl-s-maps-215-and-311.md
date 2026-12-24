---
name: "A big battle animation plays at half speed on ABL's maps 215 and 311"
description: "With every drawing on time by the animation's clock, the clock itself runs slow: the game's loop takes two console frames on the turns that build a row"
type: bug
game: abl
status: doing
status-changed: 2026-12-24T03:06:32-03:00
created: 2026-12-23T22:50:04-03:00
author: carpintero
assignee: carpintero
agents: [Carpintero]
---

Found while counting frames against the original for [`a-battle-animation-s-drawing-of-three-rows-shows-late`](a-battle-animation-s-drawing-of-three-rows-shows-late.md), and still there with the smooth default (the-advocate `25e34816`).

## What is seen

The fire of the burning town, animation 81 on map 215, lasts 96 console frames where RM2k's lasts 50; the bursts over the screen, 82 on map 311, 87 where RM2k's lasts 56. No frame is skipped: the whole animation is slow, with its sounds and flashes, which follow its clock. On map 212 the same kind of animation lasts 58 against 56.

## Measured

`/shared/captures/2026-12-23-abl-animations-rows-and-smooth/counts-smooth.txt`, and the videos beside the original in `/shared/captures/2026-12-23-abl-animations-at-speed/`: on those two maps the game's loop does not finish its turn in a console frame on most of the turns that build a row of the animation —31 of 87 console frames on 311, and with three rows 45 of 45 such turns on 215—. On map 212, 2 of 58.

## Not known

What the turn spends on those two maps: 82 is `global` there, the same drawing at each point of the grid the screen reaches, some twenty objects each; map 215 is the one whose vblank already ended four lines late on 18 of 46 frames. Whether it is the row's decompression, the objects, or the scene's own events is what a profile of the turn says; none was taken.

## Log

### 2026-12-24, hornero: Promoted by Hornero, and Carpintero takes it

Seen beside the original or measured by a probe, and the fix goes towards RM2k with nothing to choose. The four are on the same two scenes, so one agent takes them in a row, the speed first.

### 2026-12-24, Carpintero: The turn profiled, before changing anything

On Mesen2's core with the harness's line profiler, the debug build of the-advocate `b4922df1` and the ports `cc207f35`; the scenes are those of the count. A turn has 262 lines, its vblank included. What a turn that builds a row spends, in lines:

| | 82 on 311, ticks 1 to 34 | 82 on 311, from tick 35 | 81 on 215 |
|---|---|---|---|
| the whole turn | 105 to 339 | 280 to 674 | 325 to 488 |
| building the row (`anim_row_build`) | 33 to 168 | 69 to 252 | 110 to 238 |
| the animation's objects (`anim_rows_oam`) | 13 to 78 | 35 to 262 | 27 to 63 |
| the screen's flash (`flash_tick`) | 48 to 72, every tick | 48 to 72 | 70 to 88, every tick |
| the target's flash (`flashes_tick`) | 0 | 29 to 60 | 0 |
| `flush_video` | 12 to 25 | 8 to 26 | 25 to 30 |
| the events' routes (`move_events`) | 6 | 6 | 51 to 62 |

So it is not one thing, and none of them is the scene's events on 311:

* **The row**: a drawing's row draws some 40 of its 64 tiles, and its LZ2 stream has 80 to 220 commands. The decompression is some 100 lines, most of it what each command costs and not its bytes; copying the tiles to their place, some 45; erasing the row before, 20 to 35.
* **The objects**: a `global` drawing of 38 objects goes through all of them at each point of the grid that can reach the screen, some 150, and most are off it.
* **The screen's flash** is on in every one of these turns because of the red of the scene's `FlashScreen`, which RM2k does not show under an animation: see [`the-screen-stays-red-under-a-big-battle-animation-where-rm2k-flashes-it-briefly`](the-screen-stays-red-under-a-big-battle-animation-where-rm2k-flashes-it-briefly.md).

What the rows weigh in this cartridge: 494 rows, 290 KB in LZ2; uncompressed, from their first tile to the last they draw, 820 KB, which does not fit; 82's version for 311 goes from 28 to 69 KB and 81's from 37 to 83.

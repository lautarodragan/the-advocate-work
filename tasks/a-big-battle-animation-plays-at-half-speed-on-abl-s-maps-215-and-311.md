---
name: "A big battle animation plays at half speed on ABL's maps 215 and 311"
description: "With every drawing on time by the animation's clock, the clock itself runs slow: the game's loop takes two console frames on the turns that build a row"
type: bug
game: abl
status: testing
status-changed: 2026-12-24T16:25:24-03:00
created: 2026-12-23T22:50:04-03:00
author: carpintero
assignee: taro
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

### 2026-12-24, Carpintero: At RM2k's speed: 82 lasts 57 console frames against 56, and 81 51 against 50

the-advocate `0710fa16` and the ports `a06a5393`, branch `carpintero-bigspeed`. What was chosen, from the profile above:

* **The rows of the animations the game lists travel uncompressed**, `[graphics] uncompressed_battle_animations` in `advocate.toml`, and the vblank uploads them from the cartridge: the turn builds nothing. A Blurred Line lists 81 and 82. Cheaper decompressing was worked out first and does not reach: with no copy and no erasing at all, a row is still some 100 lines, and 215 has about 60 left.
* **The objects write the OAM themselves**, from an entry laid out as they are added: 108 lines where they were 262, on the worst turn.
* **The scene's red flash is gone from under the animation**, as in RM2k, and with it 48 to 88 lines a turn: the second task's.
* **A row uploads the tiles its objects read**, not always 2 KB.

| | frames | console frames before (whole / smooth) | now | RM2k | never shown | rows of two drawings |
|---|---|---|---|---|---|---|
| 82, 311, first | 28 | 90 / 87 | 57 | 56 | 0 | 0 |
| 82, 311, second | 28 | 86 / 87 | 57 | 56 | 0 | 0 |
| 81, 215 | 25 | 95 / 96 | 51 | 50 | 0 | 0 |

One console frame of lag in each. Their size does not change: 72 %. A drawing of two rows is whole a frame of the console after its time, as before.

**What it costs**: the cartridge goes from 10 free half banks to 7. 82 is carried twice, once for map 311 and once for map 3, which shows it without `global`. The heaviest turns are at 246 to 264 of their 262 lines, so there is no margin: anything more on those maps is a lost frame.

Beside the original and the build before: `/shared/captures/2026-12-24-abl-big-animations/`, with the count.

The first try sent only the tiles that draw, and the 32x32 objects showed what the row before had left in their blank ones; seen on the screen, and a unit test holds it now.

93 on map 212 has the same illness, 57 console frames against 44: draft [`more-of-abl-s-battle-animations-could-travel-uncompressed`](more-of-abl-s-battle-animations-could-travel-uncompressed.md).

### 2026-12-24, Carpintero: What was run

the-advocate `9f3727ae` and the ports `457c4d65`, over `hornero-night3` at `78fb867a`, `1911f9c2` in the ports: `just test`; the test game whole, on both cores, 2784 passed; every crate's tests; A Blurred Line's suite, 659 passed; every port built, and `just boot`, 651 passed. `just lint` was red there for a branch that looks at what a `pla` pulled on purpose; the line says so since `8716e96e`, with the lint green and A Blurred Line's ROM byte for byte the same.

**Not covered by a test**: how long an animation lasts on A Blurred Line's maps. Nothing in a suite counts it, and the turns of 311 are within a few lines of a whole frame.

### 2026-12-24, hornero: delivered

In the builds to play: the-advocate 2ee542dd, the ports 29488b18.

---
name: "The screen's flash leaves the black around ABL's map 311 black"
description: "Under animation 82's orange flashes RPG_RT's whole screen is orange, and the ROM's only where the map draws something"
type: bug
game: abl
status: testing
status-changed: 2026-12-25T11:00:52-03:00
created: 2026-12-24T11:00:27-03:00
author: carpintero
assignee: taro
agents: [Calandria]
links:
  found: [a-picture-whose-tone-moves-under-the-screen-s-flash-leaves-two-or-three-colours-of-the-map-wrong]
---

Found while comparing [`the-screen-stays-red-under-a-big-battle-animation-where-rm2k-flashes-it-briefly`](the-screen-stays-red-under-a-big-battle-animation-where-rm2k-flashes-it-briefly.md) with the original, at the-advocate `0d9f5064` and the ports `457c4d65`. It was already so at `18f58258`.

## What is seen

![RPG_RT on the left, the ROM on the right, the same moment of animation 82 on map 311](images/the-screen-s-flash-leaves-the-black-around-abl-s-map-311-black/82-map311-flash.png)

A Blurred Line's map 311, EV0004, switch 840, from tick 36 of animation 82, with the map tinted to black: the screen's orange flash colours the map's shape and leaves the black around it black.

## What is known

* The red `FlashScreen` of the same scene did cover it, a second before, with the map as black: the ROM of `18f58258`, ticks 1 to 24.
* At ticks 36 to 40 `pal_buf` has no black in it from entry 16 on, where the map's colours start: the flash is worked out for all of them, and the pixel is black.
* What 82 has there and the red one does not is a flash on its target too, `flashes_tick`, from the same frame.
* **Not it**: that `flash_direct` builds the target's palette in `pal_buf`, over what `flash_tick` leaves there for the next tick. It does, in its first sixteen entries, and none is the map's: tried in the test game, with no difference.

## Not known

Which CGRAM entry the pixel reads and who leaves it black.

## Log

### 2026-12-24, hornero: Promoted by Hornero

Seen beside the original, and the fix goes towards RM2k with nothing to choose.

### 2026-12-25, Calandria: It was flash_direct, over entries 13 to 15

**The pixel reads entry 13, `CGRAM_BASE`, the first of the background's: RM2k's clear colour, where the map draws nothing. `flash_direct` was what left it black.** This task had ruled it out because "the map's colours start at entry 16"; that is the test game, whose System's window takes all fifteen. The background starts after the window's colours, and A Blurred Line's takes twelve: 13, 14 and 15 are the map's there. The screen's flash builds the map's colours in `pal_buf` on one frame and uploads on the next, and the target's sixteen were built over entries 0 to 15 in between. The red `FlashScreen` had no target, so it covered the black.

the-advocate `631e0bf3d`: a character's flash is built straight into `FAR_FLASH_PAL`, where the vblank reads it. It is also cheaper, without the copy. Of the ports, those with `CGRAM_BASE` under 16 had it: 13 in A Blurred Line, The Book of Three and others, down to 8.

The test game cannot show it: every cartridge of it has 16, tried on the islet, map 190, with the hero flashing under the screen's. So the case is A Blurred Line's `test_fire_over_black.py`, ports `d4c7c965`: no black pixel under 82's flashes. Red before —some nineteen thousand—, green after. Captures: `/shared/captures/2026-12-25-flash-over-the-black/`.

### 2026-12-25, Calandria: Coded

Branch `calandria-flash` in the-advocate `c3d6ba352`, the ports `d4c7c965` and the book `4690c06`. The test game 2915 passed, the ports' build whole, their boot 669, A Blurred Line's suite 666, `just lint`, and `just test` 41. No golden moves. When merging, `just install advocate`.

### 2026-12-25, hornero: On main: the-advocate 3baefc0e6, ports 78c9753e, docs b324814

Every suite green on the merge: test game 2923, A Blurred Line 666, ports' boot 669, lint, just test and rust-test. It waits for the next delivery.

### 2026-12-25, hornero: delivered

In the builds to play: the-advocate 3baefc0e6, the ports 78c9753e.

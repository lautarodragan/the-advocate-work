---
name: "The screen's flash leaves the black around ABL's map 311 black"
description: "Under animation 82's orange flashes RPG_RT's whole screen is orange, and the ROM's only where the map draws something"
type: bug
game: abl
status: doing
status-changed: 2026-12-25T07:19:29-03:00
created: 2026-12-24T11:00:27-03:00
author: carpintero
assignee: calandria
agents: [Calandria]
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

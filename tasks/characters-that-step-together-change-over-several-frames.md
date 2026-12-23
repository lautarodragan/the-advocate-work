---
name: "Characters that step together change over several frames"
description: "When more characters change pose on the same tick than the upload queue takes in a vblank, they change five a frame: Vampires Dawn's light beams in the castle's corridor, twenty rows, take five frames of every ten, and their halves come apart meanwhile"
type: bug
status: todo
status-changed: 2026-12-19T18:54:09-03:00
created: 2026-12-19T17:49:03-03:00
author: carpintero
agents: [Carpintero]
game: [vampires-dawn]
links:
  found-in: [the-map-comes-back-in-pieces-after-a-big-picture]
---

Found by Carpintero on 2026-12-19 while measuring
[`the-map-comes-back-in-pieces-after-a-big-picture`](the-map-comes-back-in-pieces-after-a-big-picture.md),
which is about the poses a battle or a picture takes; this one is of every
step, and was the same before that fix and after it.

**What is seen**: in Vampires Dawn's "Gang unten rechts", map 37, the light
through the windows is twenty events that step in place, two rows of cells,
all on the same tick. RM2k changes them all at once. Here the beams narrow and
widen one after another, from right to left and the top after the bottom, over
five frames; then they rest five, and again. Frames 6 to 10 after the map comes
back, on snes9x and the same on bsnes.

![Frames 4 to 9: the fourth beam narrows on 6, the next two on 7, the first on 8, and the tops after](images/characters-that-step-together-change-over-several-frames/map-37.png)

**Why**: `upload_npc_pose` queues each pose for `vram_drain`, which takes
`VQ_PER_FRAME`, five, a vblank, and the queue holds `VQ_MAX`, eight; the row
whose pose did not get in asks again on the next frame. Counted from VRAM, the
rows still with the pose of before: 16, 12, 9, 4 and then none.

**How to reproduce**: the ports at `69c98489`, the-advocate at `80256ab8`; jump
to map 37 at (15, 6) and look frame by frame.

**What could be done**, none measured:

* **let the beams share**. They are four drawings with five events each, at one
  speed, and those that show the same at the same speed share a slot
  —`twins`, in Wally's `moves.rs`—; but these have two later pages that draw
  nothing, and outside a map with a cache an event whose pages change what it
  draws does not share (`shares`, which lets it only in a cache, where
  `only_appears`). Letting those whose pages only take them away share in any
  map too would leave four uploads, which fit in a vblank, and sixteen slots
  free. What to look at first: who uploads the column when the first twin is
  the one hidden —bit 6 of the row's +13 says so today—. It leaves a crowd of
  different characters as it is;
* a row that steps in place whose three columns are all in VRAM, on a map with
  room for them, changes its tile and uploads nothing;
* or the change waits for the whole group to be up, at the price of VRAM for
  both poses.

## Log

### 2026-12-19, hornero: Promoted, and queued: the first way

Promoted by Hornero: seen on both cores, RM2k changes them at once, and letting
those twins share costs nothing and frees slots. It waits for the merge it was
found in. The other two ways only if the first does not do.

### 2026-12-19, hornero: Back to todo

taro asked on 2026-12-19 to launch nothing new for now.

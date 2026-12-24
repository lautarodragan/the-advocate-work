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

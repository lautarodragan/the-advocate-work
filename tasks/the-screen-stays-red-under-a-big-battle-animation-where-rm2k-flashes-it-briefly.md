---
name: "The screen stays red under a big battle animation where RM2k flashes it briefly"
description: "ABL's maps 215 and 311: through the first frames of animations 81 and 82 the ROM's screen is solid red, and RPG_RT shows short orange flashes with the fire already drawn"
type: bug
game: abl
status: doing
status-changed: 2026-12-24T03:06:31-03:00
created: 2026-12-23T21:22:51-03:00
author: carpintero
assignee: carpintero
agents: [Carpintero]
---

Found while recording [`a-battle-animation-s-drawing-of-three-rows-shows-late`](a-battle-animation-s-drawing-of-three-rows-shows-late.md) against the original, at the-advocate `18f58258` and the ports `711a1546`. Not looked into: this is what is seen.

## What is seen

On map 215 (EV0014, on arriving: animation 81) and on map 311 (EV0004, switch 840: animation 82), the ROM's whole screen is a flat red through the animation's first frames, and nothing of the animation is drawn yet. RPG_RT, on the same frames, shows the map in its colours with the fire on it, and the red comes as short flashes.

![RPG_RT on the left, the ROM on the right, a third of a second into animation 81 on map 215](images/the-screen-stays-red-under-a-big-battle-animation-where-rm2k-flashes-it-briefly/81-map215-red.png)

The videos of both, side by side at real speed and six times slower: `/shared/captures/2026-12-23-abl-animations-at-speed/81-map215.mp4` and `82-map311.mp4`. The two sides are aligned by eye on the animation's first frame, to a frame or two.

## What is not known

Whether the red is the scene's `FlashScreen` or the animation's own screen flashes, and whether what differs is its strength, its length or when it starts. The animation's clock falls behind on these two —the game's loop takes two console frames on the turns that build a row of a big drawing, see the task above—, and a flash follows that clock: part of this may be that, and the drawing coming late makes the red look longer than it is.

## Log

### 2026-12-24, hornero: Promoted by Hornero, and Carpintero takes it

Seen beside the original or measured by a probe, and the fix goes towards RM2k with nothing to choose. The four are on the same two scenes, so one agent takes them in a row, the speed first.

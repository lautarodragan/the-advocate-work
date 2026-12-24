---
name: "A global battle animation of screen scope is cut at the screen's edge"
description: "ABL's 82 on map 311: its bursts are cut along a straight vertical edge, where a screen-scope drawing is cropped to one screen"
type: bug
game: abl
status: testing
status-changed: 2026-12-24T16:25:24-03:00
created: 2026-12-23T21:22:20-03:00
author: carpintero
assignee: taro
agents: [Carpintero]
---

Found while recording [`a-battle-animation-s-drawing-of-three-rows-shows-late`](a-battle-animation-s-drawing-of-three-rows-shows-late.md) against the original, at the-advocate `18f58258` and the ports `711a1546`.

## What is seen

A Blurred Line's animation 82 is shown `global` on map 311 —the same drawing at each point of a 320x160 grid fixed to the map—, and on some of its frames the bursts are cut along a straight vertical line, half of each missing, with loose slivers beside them. RPG_RT draws them whole.

![four frames of 82 on map 311: bursts cut along a vertical edge](images/a-global-battle-animation-of-screen-scope-is-cut-at-the-screen-s-edge/82-map311-cut-bursts.png)

The scene: map 311, EV0004, switch 840. The videos, side by side with the original: `/shared/captures/2026-12-23-abl-animations-at-speed/82-map311.mp4`.

## Why, read and not yet shown by a test

82's scope is `screen`. The converter drops from a screen-scope animation what a 256x224 screen cannot show when it is drawn once at the centre —`seen` in `version`, `rm2k-snes/images/src/animation.rs` of the-advocate—, which is right for that use and wrong for `global`: there the drawing goes at every point of the grid, and what was dropped at 128 pixels from its anchor is on the screen from the next point over. It is not the line's objects: some twenty are on the screen.

## What to decide when fixing

Whether an animation is shown `global` is the command's, not the animation's: 82 is also shown on map 3, not `global`. Either a version for each use —the room would say it—, or no crop for an animation some command of the cartridge shows `global`, which costs it rows on the maps that show it once.

## Log

### 2026-12-24, hornero: Promoted by Hornero, and Carpintero takes it

Seen beside the original or measured by a probe, and the fix goes towards RM2k with nothing to choose. The four are on the same two scenes, so one agent takes them in a row, the speed first.

### 2026-12-24, Carpintero: A version for each use: global keeps everything

the-advocate `36cd16a5`. Of the two ways, a version for each use: `global` ones have their own columns in `anim_battle`, past the others', and nothing is dropped from them. An animation whose two uses come out the same is carried once. So 82 on map 3, shown once, is pixel for pixel what it was, and on 311 its bursts are whole, both at 72 %: what was cut takes no more rows. 35 and 124, the other two A Blurred Line shows `global`, do not change.

The goldens, before and after: `/shared/captures/2026-12-24-abl-big-animations/goldens/`. The case, `animation-global-screen` in the test game: the Flare `global`.

### 2026-12-24, hornero: delivered

In the builds to play: the-advocate 2ee542dd, the ports 29488b18.

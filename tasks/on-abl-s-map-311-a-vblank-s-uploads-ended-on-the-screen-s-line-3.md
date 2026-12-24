---
name: "On ABL's map 311 a vblank's uploads ended on the screen's line 3"
description: "Measured with --vblank-probe: twice, during the second animation 77 of the scene, flush_video ended past the vblank, on line 3 of the next frame"
type: bug
game: abl
status: doing
status-changed: 2026-12-24T03:06:32-03:00
created: 2026-12-23T21:22:51-03:00
author: carpintero
assignee: carpintero
agents: [Carpintero]
---

Found while measuring the vblank for [`a-battle-animation-s-drawing-of-three-rows-shows-late`](a-battle-animation-s-drawing-of-three-rows-shows-late.md), at the-advocate `18f58258` and the ports `711a1546`. Not looked into.

## What was measured

A cartridge of ABL built with `--vblank-probe` leaves the line `flush_video` ended on in `VBLANK_END_LINE`. In the scene of map 311 —EV0004, switch 840: animation 82 twice, then 77 twice— it read **3** on two console frames, both during the second 77, an animation of one row of blocks: the vblank's writes ended on the third line of the picture. On the rest of the scene they end on line 236 without a row of an animation and by 253 with one.

No screen of those two frames was looked at, so what it does to the picture is not known; a write to VRAM past the vblank is dropped by the console, and one to the scroll or the palette shows on the lines after it.

## How to see it again

`~/scratch/carpintero/speed/test_zz_speed.py`, copied to `tests/abl/` of a ports checkout whose `abl/advocate.toml` has a cartridge `[cartridges.probe]` with `flags = ["--vblank-probe"]`: `ZZ_ON=probe ZZ_SCENE=map311 PROCESSES=0 just tests tests/abl/test_zz_speed.py -q`. The scratch folder is not kept: the scene is the one above, and the probe's two addresses are in the cartridge's symbols.

## Log

### 2026-12-24, hornero: Promoted by Hornero, and Carpintero takes it

Seen beside the original or measured by a probe, and the fix goes towards RM2k with nothing to choose. The four are on the same two scenes, so one agent takes them in a row, the speed first.

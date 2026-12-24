---
name: "On ABL's map 311 a vblank's uploads ended on the screen's line 3"
description: "Measured with --vblank-probe: twice, during the second animation 77 of the scene, flush_video ended past the vblank, on line 3 of the next frame"
type: bug
game: abl
status: testing
status-changed: 2026-12-24T16:25:24-03:00
created: 2026-12-23T21:22:51-03:00
author: carpintero
assignee: taro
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

### 2026-12-24, Carpintero: Two causes: the red flash's palettes, and a row in the vblank a finished box builds its tables in

The two frames, with the message's state logged beside the line:

* **Tick 5, the box opens**: its last line goes up and its HDMA tables are built, which alone end on line 260. The map's part was five lines late for the palettes of the scene's red `FlashScreen`. RM2k does not show that flash under an animation, and since `07307e3d` neither does the console.
* **Tick 23, the box is typed whole**: `flush_video` builds the window's tables again, with no line of the box to send, so `msg_upload`, which the animation's row looks at to give way, did not say it, and both went in the same vblank. **It was seen**: `hdma_on` found no room and left the HDMA for the next vblank, and the shadow of the tram, which goes by HDMA, was not there for that frame.

the-advocate `0d9f5064`: the row waits also while `msg_state` is 2. The case is `animation-typed`, in the test game, seen red without it.

Read again with `--vblank-probe` on maps 311 and 215 before that last change, with the other three in: no vblank ends past line 260, and the row of tick 23 ended on 258. On 215 the vblanks of 81 end on 254 to 258: in the vblank, and past the 253 the runtime leaves as margin, as before.

### 2026-12-24, Carpintero: The probe again, with everything in

the-advocate `8716e96e`: tick 23 of the second 77 ends on line 249, where it was the third line of the picture, and tick 5 on 260. No vblank of the two scenes goes past 260.

### 2026-12-24, hornero: delivered

In the builds to play: the-advocate 2ee542dd, the ports 29488b18.

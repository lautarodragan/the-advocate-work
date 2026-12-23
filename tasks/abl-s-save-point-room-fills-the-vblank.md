---
name: "ABL's save point room fills the vblank"
description: "Since the vblank yields poses to strips, the save point's glow in ABL comes out one frame late in every capture: its pose always goes up a vblank later, so something in that room fills the vblank, and nobody measured what"
type: bug
status: draft
status-changed: 2026-12-11T21:16:40-03:00
created: 2026-12-11T21:16:40-03:00
author: hornero
assignee: hornero
links:
  found-in: [a-vblank-s-poses-can-push-a-panorama-strip-past-it]
---

Seen by Hornero on 2026-12-11, merging Tijereta's
[`a-vblank-s-poses-can-push-a-panorama-strip-past-it`](a-vblank-s-poses-can-push-a-panorama-strip-past-it.md):
its fix gives the vblank's strips, flash palettes and scroll priority over
the poses, and a pose that does not fit whole goes up one frame later. ABL's
six save point goldens moved for it (the ports, `0fd3c119`): the glow is one
frame behind in every capture, so in that room the pose never fits the
vblank it was due in. Side by side in
`/shared/captures/2026-12-11-vblank-bands/abl-savepoint-*.png`.

One frame of a glow is not seen while playing; what is not known is **what
fills the vblank there**, which may be something else that is late. To
measure: `vblank_line` and what `vram_drain` uploads on those frames, with a
probe build of ABL.

## Log

### 2026-12-11, Hornero: opened as a draft

Found merging Tijereta's vblank fix; not measured yet.

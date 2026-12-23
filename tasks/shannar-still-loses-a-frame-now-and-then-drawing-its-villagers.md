---
name: "Shannar still loses a frame now and then, drawing its villagers"
description: "After the lag cuts, Vampires Dawn's Shannar (15, and 150) runs at 1.13 frames a tick standing near its centre and 1.18 walking: one tick in eight goes over a frame. What is left is drawing its 47 villagers —build_oam, the pose cache, emitting objects—, not their steps"
type: improvement
status: draft
status-changed: 2026-12-06T21:40:09-03:00
created: 2026-12-06T21:40:09-03:00
author: hornero
agents: [Hornero]
links:
  relates: [vampires-dawn-klennar-and-asgars-schloss-lag, walkers-off-screen-decide-their-steps-less-often, the-mesen2-profiler-could-sample-every-routine, a-row-of-the-map-window-costs-a-fifth-of-a-frame]
---

Seen by Hornero on 2026-12-06, merging Cardón's cuts (the-advocate
`17fe9bb1` on `ecc54b43`, ports `ead1047d`), from Cardón's numbers with
`just profile vampires-dawn`, `decorative_events` on as the game ships.

**What is seen**: Shannar, map 15, standing at (17,10): 1.130 frames a
tick, 0.91 of work; 37 of 299 ticks go over a frame. Walking, 1.18; on
150, 1.16. The original runs at full speed. It is in the port's Known
issues.

**Where the frame goes**: drawing. `build_oam` is 0.50 frames, `place_npc`
0.31 of it; then `cache_want` and `emit_object`. The steps are no longer
it: a step is decided once per step, and `refresh_npc` is 0.106 for the 8
walkers, 6.6 of them mid-step.

**Ideas measured** (Cardón, in
[`walkers-off-screen-decide-their-steps-less-often`](walkers-off-screen-decide-their-steps-less-often.md)):
keeping a villager's sprites from the last tick when it did not move or
change pose gives ~0.14 frames with the camera still and nothing walking,
since every row on screen moves with the camera. Not tried yet: a cheaper
`place_npc`, fewer calls to the pose cache for rows whose pose did not
change.

**What there is to do**: profile `build_oam` routine by routine on 15, and
a cut —or several— that brings the p90 tick under a frame, walking too.
Each cut that changes nothing seen is a pure-cycles one.

## Log

- 2026-12-06, Hornero: opened as a draft when merging Cardón's cuts; the
  fix is not known yet.

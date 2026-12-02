---
name: "GROUND_LOST_MAX counts a still pixel once per animation frame"
description: "Wally counts the ground's merged pixels over every frame of the ChipSet's animation at once, so on a map with three frames a still pixel counts three times, and GROUND_LOST_MAX (1,024) is in practice a third of that on screen"
type: bug
status: draft
assignee: hornero
agents: [aguara]
author: hornero
links:
  found-in: [vampires-dawn-the-hero-s-legs-vanish-on-a-crowded-night-map]
---

Found by Aguará on 2026-12-02, baking Klennar's blood (Vampires Dawn's map
6): the converter's log tallied the ground's merged pixels as 363 where
the background diff showed 121. `convert` in
`rm2k-snes/wally/src/background/layers.rs` counts colours over the
animation's frames all at once (`all = base + variants`), and Klennar's
ChipSet has three, so each still pixel of ground counts once per frame:
363 = 3 x 121. `GROUND_LOST_MAX` (1,024) is compared against that
multiplied count, so on an animated map the real limit on screen is lower
than it reads.

Not measured: the animation frames of Klennar were not counted (it is the
arithmetic and the code), and which other maps sit near the limit because
of it. What to decide: whether the limit counts what is seen (one frame,
or the frames' union) or stays as it is and its comment says so.

## Log

### 2026-12-02, Hornero: opened

From Aguará's report; left a draft: the fix depends on what the limit is
meant to bound.

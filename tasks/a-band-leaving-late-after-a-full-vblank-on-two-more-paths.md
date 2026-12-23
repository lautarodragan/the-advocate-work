---
name: "A band leaves late after a full vblank on two more paths"
description: "band_with_window's `lose` path —a banner that leaves for a pick or a window it cannot share the screen with— and band_vblank's tables with no box still wait for the next vblank as `dc2d6352` stopped doing for a box; no test fills the vblank for them"
type: bug
game: advocate
status: draft
status-changed: 2026-12-15T10:57:57-03:00
created: 2026-12-15T10:57:57-03:00
author: hornero
agents: [Hornero]
links:
  found-in: [the-storm-s-banner-stays-on-screen-after-it-is-erased-at-stall-260-on-bsnes]
---

Reported by Hurón on 2026-12-15 when handing back
[`the-storm-s-banner-stays-on-screen-after-it-is-erased-at-stall-260-on-bsnes`](the-storm-s-banner-stays-on-screen-after-it-is-erased-at-stall-260-on-bsnes.md),
written down by Hornero when merging it (the-advocate `dc2d6352`).
Read in the code, not seen.

**What is left**: the fix moved the banner's retreat beside a box
(`band_msg_tables`, run from `flush_video` before the window's other
work). Two paths still say "past the vblank: next one":

* in `band_with_window`, the `lose` path: a banner that leaves for a pick
  or for a window it cannot share the screen with;
* `band_vblank`'s tables when there is no box.

With the vblank full down to line 260 (the storm's stall), that "next one"
may never come, as it did not for the box: the band would stay and its
palette writes would land outside the vblank, which bsnes drops.

**To see it**: a storm case like `cases/storm.json`'s stall 260, ending
the banner through a pick and through no box at all.

## Log

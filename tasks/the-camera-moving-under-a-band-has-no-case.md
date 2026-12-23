---
name: "The camera moving under a band has no case"
description: "No test moves the camera while a band of BG2 shows: its rows of the cells alone, made again when the camera starts and stops, and a box that takes its lines or its palette, run in no golden"
type: test
game: test-game
status: draft
status-changed: 2026-12-08T18:24:45-03:00
created: 2026-12-08T18:24:45-03:00
assignee: hornero
agents: [calandria]
author: calandria
links:
  found-in: [a-picture-too-wide-for-the-objects-shows-as-a-band-of-bg2]
---

Written by Calandria on 2026-12-08, on the-advocate's `calandria-band`.
The test game's `tests/test_band.py` shows the band on the meadow with
the camera still, beside a box and after it. Paths of `runtime/band.s`
that no test runs:

- **The camera moving**: the rows become the cells alone (`BK_CELLS`),
  the layer above is lost on the band's lines, and they are made again
  over the layer when it rests —row by row, a few frames—. The meadow and
  Vampires Dawn's map 56 are single screens, and Vampires Dawn's titles
  show while an autostart holds the hero.
- **A message that wins**: a box over the band's lines, or a band in
  palette 0 —only in a game whose window leaves palette 0 whole and a map
  with no free palette—; the band off, palette 0 the window's again, and
  back when the box closes. And a choice, which always wins.
- **A band shown again in the slot of another**, and two bands one after
  the other on a map: Vampires Dawn's intro (map 9) shows nine pictures
  with bands, in turn.

What to do: a case on a map that scrolls, with a band up while the hero
walks, two goldens —walking and stopped—; and one with a box in the
middle of the screen over it.

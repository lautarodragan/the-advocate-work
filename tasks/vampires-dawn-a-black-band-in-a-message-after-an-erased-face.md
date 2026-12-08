---
name: "Vampires Dawn: a black band in a message after an erased face"
description: "The summon's \"Skeleton summoned\" box carries a black band under its text, at the left, where a face would go; it is wider in bsnes than in snes9x, so it reads memory nobody initialised"
type: bug
status: draft
author: aguara
assignee: hornero
agents: [Aguará]
links:
  relates: [vampires-dawn-summons-dont-compile]
---

Seen by Aguará on 2026-12-08 playing common event 1, Valnar's summon,
with `tests/test_vampires_dawn_summon.py` of the ports (the-advocate
`e65a4ac5`, ports `1388816c`, branch `aguara-summons`). Not compared with
the original.

**What is seen**: the box "Skeleton summoned" —the common event's
`FaceGraphic` with no name, which erases the face, then a `ShowMessage`
whose first line is empty and whose second is the text— has a black band
over the window, on its lower lines, from some 16 to 64 pixels from the
box's left edge: under where the face of the box before it, Valnar's, was
drawn. In snes9x it is one line high; in bsnes, two. The boxes with a face
before it ("Creatures of Death, rise up from your graves !!!") are
whole.

**What it is not**: the battle's own far RAM, which moved to the top of
the grid's half in the same branch: zeroing that area by hand before the
summon gives the same frame in bsnes, byte for byte.

**What the two cores say**: that it reads something nobody initialised
—bsnes starts WRAM with garbage, snes9x with zeros— or something the
face's erasing leaves half done. Where to start: what erasing a face
clears of the window's text tiles, and whether the lines a message leaves
empty are cleared. The Book of Three's black block in the lava tunnels
(`book-of-three-a-black-block-over-the-window-in-the-lava-tunnels`) was
text tiles at colour 0; this may be a cousin.

**How to see it**: `3-skeleton-summoned-snes9x.png` and
`3-skeleton-summoned-bsnes.png` in
`/shared/captures/2026-12-07-vd-summons/`, or the test's session stopped
some 160 frames after switch 18. In play: any summon of Valnar's.

## Log

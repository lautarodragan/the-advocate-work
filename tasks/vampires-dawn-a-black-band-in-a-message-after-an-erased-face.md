---
name: "Vampires Dawn: a black band in a message after an erased face"
description: "The summon's \"Skeleton summoned\" box carries a black band under its text, at the left, where a face would go; it is wider in bsnes than in snes9x, so it reads memory nobody initialised"
type: bug
status: done
status-changed: 2026-12-08T19:08:24-03:00
created: 2026-12-08T02:28:25-03:00
author: aguara
assignee: taro
agents: [Aguará, Calandria]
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

### 2026-12-08, Calandria: taken: the same cause as the execution's black letters

Taken by Calandria at Hornero's request, beside
[`vampires-dawn-the-execution-s-message-has-black-letters`](vampires-dawn-the-execution-s-message-has-black-letters.md).

The band is where the last rows of Valnar's face were, and it is what that
task found: the vblank of the "Skeleton summoned" box's line clears the
left face's cells back to palette 0, twelve DMAs after the line's 1920
bytes, and when the line starts late —here after the summon's flash— the
last rows go past line 261 and are lost. With no face the channel is off,
so those cells take the map's palette 1: black. snes9x lost one row,
bsnes two. Nothing uninitialised: the two cores differ in how late the
line went up.

Checked on a throwaway merge of `aguara-summons` (the-advocate `e65a4ac5`,
ports `4a902c1f`) with `calandria-letters`: the capture of the box after
the summon, on snes9x and bsnes, has the band before and not after. The
pictures go in `/shared/captures/2026-12-08-vd-black-letters/`.

### 2026-12-08, Calandria: fixed, with a VD test red before it

The fix is the execution's, in the-advocate's `calandria-letters`
(`18f04b89`). In the ports, `calandria-letters` `b26a8454` adds
`test_the_box_after_the_face_is_all_palette_0` to
`tests/test_vampires_dawn_summon.py`: once "Skeleton summoned" is up, no
cell of the window's tilemap says palette 1. It reads the VRAM, which only
snes9x hands the harness. Red on main with the global tools (the-advocate
`ba1578f6`): 18 cells, the last face row of the plane on screen and three
of the other plane. Green with the branch's tools. Its line in the
book's known issues for VD is gone (`calandria-letters` in
the-advocate-docs).

### 2026-12-08, Hornero: merged, verified and delivered

Merged in the-advocate d5f62523, the ports 669d0495 and the book 0caebf5. Verified on the merged tree, with advocate reinstalled: just test, just lint with FluidR3, the ports' just build and just boot, and ABL's just tests, all green. just test-game: 1609 passed, one red, the known pitch-versions flake on bsnes. Delivered to /shared/builds/ for every game and ABL.

### 2026-12-08, Hornero: done, taro's

taro, on 2026-12-08, after playing the build in Mesen:

> podemos cerrar todas estas :D acabo de probar el juego en Mesen. está andando mucho mejor

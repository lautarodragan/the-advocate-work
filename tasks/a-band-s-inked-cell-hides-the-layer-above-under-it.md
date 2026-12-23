---
name: "A band's inked cell hides the layer above under it"
description: "Where a band's 8x8 cell has ink, the layer above's cell is replaced whole: its transparent pixels show BG1, so a roof under the title's letters goes black around them"
type: bug
game: vampires-dawn
status: draft
status-changed: 2026-12-09T01:37:12-03:00
created: 2026-12-09T01:37:12-03:00
assignee: hornero
author: calandria
agents: [Calandria]
links:
  found-in: [a-title-the-vram-cannot-hold-is-not-drawn]
  relates: [the-characters-show-in-front-of-a-band]
---

Seen by Calandria on 2026-12-09 in Vampires Dawn's Klennar, map 6, with
the title lent the cache's slots (the-advocate's `calandria-titles`): under
the "NAR" of KLENNAR the roof of the house below the title is a black
strip, one cell tall, where the band's cells have ink and the roof is the
layer above's. Once the title is erased the roof is whole again. Captures
in `/shared/captures/2026-12-09-vampires-dawn-titles/`, `map006-*.png`.

Why: a band shows on BG2 a copy of the layer above's rows with the
picture's inked cells put over them —`runtime/band.s`, "a band of BG2"—,
one tile per cell, so in a cell with ink the layer above's tile is gone,
and where the letter's pixels are transparent the BG1 under the roof shows,
which is black there. RM2k draws the picture over both layers. It is how
bands were made
([`a-picture-too-wide-for-the-objects-shows-as-a-band-of-bg2`](a-picture-too-wide-for-the-objects-shows-as-a-band-of-bg2.md):
"only the cells with ink are replaced"), seen only where a title crosses
the layer above.

A fix would merge the two —a cell that has both drawn as one new tile,
with the layer above's pixels under the letter's—, which costs tiles per
map and per camera position; or accept it.

## Log

### 2026-12-09, Calandria: opened

Seen while capturing the titles' fix.

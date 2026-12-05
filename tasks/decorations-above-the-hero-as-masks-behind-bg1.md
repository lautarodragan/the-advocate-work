---
name: "Decorations above the hero as masks behind BG1"
description: "On a flattened or veiled map, paint each opaque decorative event above the hero into BG1 below him and keep it as an object at priority 0, before the hero in OAM: it hides him to the pixel where the piece is opaque, and the piece keeps the background's colours. Instead of cardon-introhaus's rule, which leaves them objects in sprite colours"
type: feature
game: vampires-dawn
status: doing
assignee: cardon
author: cardon
agents: [Cardón]
links:
  found-in: [what-a-map-does-when-its-planes-do-not-fit]
  relates: [vampires-dawn-introhaus-the-boy-in-bed-is-drawn-wrong, masks-for-the-chipsets-tiles-above-the-hero]
---

Found by Cardón on 2026-12-04, prototyped for
[`what-a-map-does-when-its-planes-do-not-fit`](what-a-map-does-when-its-planes-do-not-fit.md)
at the-advocate `f3247938` and the ports `8ea6b97f`. The research:
[What a map does when its planes do not fit](https://lautarodragan.github.io/the-advocate-docs/research/2026-12-04-what-a-map-does-when-its-planes-do-not-fit.html).

**What it is**: between objects the PPU keeps, at each pixel, the opaque
one with the lowest OAM index *with its priority*, and only then compares
it with the backgrounds (bsnes's `PPU::Object::run`, snes9x's
`DrawOBJS`). So, on a map whose layer above shares BG1 with the ground:

1. the decoration is painted into the lower layer, BG1 at priority 0, as
   a decoration below the hero is;
2. its event stays a row, with its own poses, at OBJ priority 0
   (`npc_bytes` in mapdata), sorted where an event above the hero is:
   before the hero.

Nobody under it, OBJ 0 is behind BG1 and the mask is never seen. Someone
under it, the mask wins the object pixel where the piece is opaque, and
BG1 shows the piece there.

**Measured on the prototype** (branches `cardon-planes`, throwaway): on
Introhaus's bed (map 27) the hero is hidden in the same pixels the
objects of `cardon-introhaus` hide, and the bed keeps its colours —with
nobody in bed, 27 pixels of the blanket's tone differ from the objects
build, 3 from the build of the day—; on Schauerwald (map 10), the same
with two decorations at (14, 47) and (14, 48). bsnes and snes9x give the
same frames to the bit on map 27. Captures in motion:
`/shared/captures/2026-12-04-planes/`. Rows: before, objects, mask, and
Introhaus's panorama baked.

![The hero walking down through Introhaus's bed: before, objects, mask, baked](images/decorations-above-the-hero-as-masks-behind-bg1/bed.png)

**What it costs**: what the event costs as an object today —its row, its
OAM entry, its sprite tiles, its palette—, and the piece in BG1 through
the CGRAM split check every decoration goes through. Converter only:
Wally, the answer, the converter and mapdata carry a `mask` flag; the
runtime is untouched.

**What it leaves**: translucent decorations as today (a mask would hide
the hero whole under a half-seen piece); the rain's drops and the
sandstorm's grains, written after the hero in OAM, vanish under a mask;
and it has not run on the console yet.

**What to do**: replace `cardon-introhaus`'s partition in Wally's
`map.rs` (those decorations kept as plain objects) with the mask; a Wally
test that the decoration is painted below and kept as a masked row;
mapdata's priority 0 for it; the Introhaus bed test of the ports against a
golden that keeps the bed's colours; Tradan's goldens move. The
prototype's commit is the-advocate `b7d3a964`.

## Log

### 2026-12-05, Hornero: promoted and taken for Cardón

taro chose 1 and 2 of the planes research, and 3 to weigh after.
It replaces `cardon-introhaus`'s rule, whose branches are closed without merging.

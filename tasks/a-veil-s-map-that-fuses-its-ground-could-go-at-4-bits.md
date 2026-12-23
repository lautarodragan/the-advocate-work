---
name: "A veil's map that fuses its ground could go at 4 bits"
description: "Twelve maps whose panorama or veil goes in BG2, in mode 3, fuse their ground's tiles to fit, up to 1235 on Vampires Dawn's 179: with the ground at 4 bits in mode 1 and BG2 as it is they would fuse few or none"
type: feature
status: todo
status-changed: 2026-12-22T07:48:56-03:00
created: 2026-12-22T01:09:45-03:00
author: carpintero
agents: [Carpintero]
game: vampires-dawn
links:
  found-in: [a-map-that-does-not-fit-vram-could-go-at-4-bits]
  relates: [a-map-that-does-not-fit-vram-could-go-at-4-bits]
---

Left out of
[`a-map-that-does-not-fit-vram-could-go-at-4-bits`](a-map-that-does-not-fit-vram-could-go-at-4-bits.md),
which is about maps with nothing on another layer. On 2026-12-21, with the-advocate at `33532998`,
fifteen of the sixty maps that fuse tiles have something there:

| | fused, and the tiles the layout leaves |
|---|---|
| Vampires Dawn, a veil or a panorama in BG2 | 1: 227 to 396; 161: 220 to 429; 166: 254 to 440; 170: 619 to 440; 179: 1235 to 421; 181: 995 to 422; 372: 366 to 440; 373: 123 to 440; 395: 390 to 440 |
| The Longing Ribbon, the same | 1: 175 to 440; 77: 462 to 384 |
| The Way, the same | 47: 139 to 440 |
| Vampires Dawn, shades in BG3, its ground at 4 bits already | 163: 333 to 448; 165: 431 to 384; 225: 263 to 544 |

**The first twelve** go in mode 3: the map in BG1 at 8 bits, flattened, and the panorama or the veil
in BG2 at 4. In mode 1 BG2 is 4 bits too, so only BG1 would change, and the 440 units would be 880
tiles. `LAYOUT_PANORAMA_VEIL` already draws a map so, with a veil in BG3 besides; the objects' step
up and the mode are what `ground4_ppu` in `runtime/pano.s` does now. Which maps go so would be the
project's list, `[graphics] four_bit_ground`, as for the others.

**The last three** have their ground at 4 bits already, in `LAYOUT_SHADE_SPRITE`, which holds 704 of
those tiles, and are fused to 448, 384 and 544 all the same: the conversion before the fusion passes
the layout, so it leaves the shades out and goes at 8 bits (`shaded` in
`rm2k-snes/wally/src/layers.rs`), and that one's room is what it is fused to (`fusable` in
`map.rs`); fused, the shades fit and the map goes at 4. Asking the shades' layout for its room first
would fuse fewer tiles, with nothing else changed. That part is a bug and needs no choice.

What a flattened map loses at 4 bits is not measured: its colours are the ground's and the layer
above's together, and the veil or the panorama takes some of the palettes.

## Log

### 2026-12-22, hornero: promoted by Hornero

The last three first: a bug, nothing to choose. The other twelve go by the project's list, the way taro chose for these decisions, each looked at both ways.

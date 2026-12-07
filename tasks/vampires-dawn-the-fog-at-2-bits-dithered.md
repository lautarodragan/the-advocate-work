---
name: "Vampires Dawn: the fog at 2 bits, dithered"
description: "The veil in BG3 at 2 bits has three colours a cell plus the backdrop, about thirteen for the whole fog, so Schauerwald's fog comes out in bands. Dithering the veil's texture between its own levels, when Adeleine reduces it, would trade the bands for a fine grain at no cost on the console"
type: improvement
game: vampires-dawn
status: doing
author: taro
assignee: cardon
agents: [Hornero, Cardón]
links:
  relates: [a-veil-over-mode-1-the-layer-above-in-bg2]
---

taro, on 2026-12-06, after closing
[`a-veil-over-mode-1-the-layer-above-in-bg2`](a-veil-over-mode-1-the-layer-above-in-bg2.md):
the fog in Schauerwald shows colour banding. BG3 in mode 1 is 2 bits a
pixel on every mode of the console, so the levels are what they are; the
bands can be made less visible.

What is asked: **dither the veil's texture** —between the fog's own
colour levels, where a gradient falls between two of them— when its
colours are reduced, so a band's edge becomes a fine grain. **Not** a
checkerboard to fake transparency: the veil keeps blending at half as
`veil.s` does. Nothing changes at run time: no cycle, no VRAM, no
noticeable ROM.

Who decides colours is Adeleine (AGENTS.md, "`snes/voodoo/` does not
decide colours"), so the dithering goes where the veil's colours are
reduced, not in Voodoo.

Done means: captures of Schauerwald and the other veiled maps, before and
after, in motion, for taro to judge by eye; and, if they want it, per map
or for every veil, as taro chooses.

## Log

### 2026-12-06, Hornero: opened and given to Cardón

At taro's request ("Probemos el dithering. Lanzalo, directamente"), after
Hornero listed three ways to soften the bands: dithering, weighing the
gradients when grouping the veil's cells, and HDMA on its palettes.
Dithering first, as the cheapest and the only one that attacks the bands
themselves.

### 2026-12-06, Cardón: started

From the-advocate `ed71788a` and the ports `e71f7c11`, branches
`cardon-fog-dither` in both. The plan:

* **Adeleine** gets `dither`: a tile drawn with its palette's colours
  alone, dithered between them where its colours fell between two —an
  ordered (Bayer 8x8) and an error-diffusion (Floyd–Steinberg) way—, never
  across the tile's edge, so that the same tile dithers the same.
* **Wally** calls it for a veil in BG3 at 2 bits —`panorama::veil`, the
  `veiled` way, and `panorama::mode1` for a veil over mode 1,
  Schauerwald—, after the palettes are chosen and in place of sending
  each colour to the nearest kept one. Each cell is dithered the way of
  turning it that comes first, so mirrored cells stay one tile.
* **The project asks**: `[graphics] veil_dither = "off" | "ordered" |
  "diffused"`, off when missing, and the request carries it only when on.

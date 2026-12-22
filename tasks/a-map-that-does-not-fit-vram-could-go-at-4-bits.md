---
name: "A map that does not fit VRAM could go at 4 bits"
description: "A map without a panorama has its ground at 8 bits, 64 bytes a tile, whatever its colours; at 4 bits, in mode 1, it takes half. Unterwegs in Düsterburg's maps 2 and 4 pass the 64 KB by less than that, and maps of other ports fuse hundreds of tiles for room"
type: feature
status: queued
assignee: hornero
author: hornero
agents: [Hornero]
links:
  relates: [unterwegs-in-dusterburg-fifteen-maps-do-not-fit-vram]
---

taro, in chat, 2026-12-21, on Unterwegs in Düsterburg's fifteen maps:

> Me interesa atacar de lleno los límites de VRAM. Por qué están limitados esos mapas? Tiles horneados? CharSets? ShowPicture? O el mismo tileset? Panorama?

The fifteen, by what passes the limit, from the numbers of
[`unterwegs-in-dusterburg-fifteen-maps-do-not-fit-vram`](unterwegs-in-dusterburg-fifteen-maps-do-not-fit-vram.md):

* **The characters, on all fifteen but map 4**: 414 to 5662 sprite tiles, where the PPU names 512.
  Events drawn with a tile of the ChipSet are among them (map 2's log names nine), and each takes
  sixteen tiles for four: `cardon-tile-events` mends that part.
* **The ground at 8 bits**: map 2's 625 tiles are 39 KB of the 64, map 4's 529 are 33 KB.
* **The layer above**: 273 tiles on map 4 and up to 319, where the layouts leave 128 or 256.
* **The panorama**: four maps, 564 to 752 tiles, already in mode 1; there it is the sprites too.
* **Not the pictures**: they are the first to be left out.

**What this would do**: a map that fits no layout, or that fuses tiles to fit, tried with its ground
at 4 bits in mode 1, as the maps with a panorama on a third layer already go. Half of the ground's
VRAM is free: some 19 KB on map 2, 16 KB on map 4. The price is colour: fifteen a cell of 8x8, out of
the palettes the background has, where today they are 95 for the whole map. The pieces are there:
`adeleine::thin_tiles` and the grouping of the panoramas and the painted maps.

**To measure first**: the fifteen, and the maps of the thirteen ports that say "distinct background
tiles were fused" (The Longing Ribbon's map 7 fuses 379): which fit, what the colours lose, seen in
NTSC, and which layout each asks for. Then the rule: only where the map does not fit, or also where
it draws the ground worse today.

## Log

### 2026-12-21, Hornero: opened, queued

Behind Cardón's tile events, which change how many sprite tiles these maps ask for.

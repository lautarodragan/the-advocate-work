---
name: "A map that does not fit VRAM could go at 4 bits"
description: "A map without a panorama has its ground at 8 bits, 64 bytes a tile, whatever its colours; at 4 bits, in mode 1, it takes half. Unterwegs in Düsterburg's maps 2 and 4 pass the 64 KB by less than that, and maps of other ports fuse hundreds of tiles for room"
type: feature
status: testing
status-changed: 2026-12-22T07:47:21-03:00
created: 2026-12-21T22:50:19-03:00
assignee: taro
author: hornero
agents: [Hornero, Carpintero]
links:
  relates: [a-face-over-a-big-picture-gives-back-the-map-s-colours, unterwegs-in-dusterburg-fifteen-maps-do-not-fit-vram, the-layer-above-keeps-one-palette-and-loses-its-hues, a-veil-s-map-that-fuses-its-ground-could-go-at-4-bits]
  found: [a-face-over-a-big-picture-gives-back-the-map-s-colours, the-layer-above-keeps-one-palette-and-loses-its-hues, a-veil-s-map-that-fuses-its-ground-could-go-at-4-bits]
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

## Comments

### 2026-12-21, hornero: taro: go on

taro, in chat, 2026-12-21, on doing it where a map does not fit, and on the sixty that fuse tiles
today: "dale". To Carpintero.

### 2026-12-21, hornero: taro: no magic number

taro, in chat, 2026-12-21, on choosing map by map among the sixty:

> Importante: no dejar un número mágico elegido para que el algoritmo pueda elegir la separación correcta justo en este caso, lo cual no escala a otros casos. Si no se puede tener un algoritmo genérico que no dependa de un número mágico, entonces mejor resolverlo vis toml.

Both ways measured alike and the smaller kept, or the project says which.

## Log

### 2026-12-21, Hornero: opened, queued

Behind Cardón's tile events, which change how many sprite tiles these maps ask for.

### 2026-12-21, hornero: Mockups, and what streaming the tiles would take

taro asked for mockups, and whether the tiles could be streamed without lag.

![RM2k, today, and at 4 bits](images/a-map-that-does-not-fit-vram-could-go-at-4-bits/original-today-and-4-bits.png)

At 4 bits the ground looks close to the original on the five: 62 colours of 94 on The Longing
Ribbon's 7, 57 of 166 and 66 of 145 on Unterwegs' 2 and 4; what shows is a tree stump that turns
pink and some greys. Seven palettes there; a map keeps fewer if the layer above takes one.

**Streaming**, measured by a scratch program over the maps drawn whole, mirrors counted as one, the
screen with a row and a column to spare: distinct ground tiles in the map, on its worst screen, the
new ones a step of a cell brings at most, and the slots a map needs if each tile has one **fixed
beforehand** and no two that a screen can show together share it (greedy):

| map | in the map | worst screen | new per step | fixed slots |
|---|---|---|---|---|
| The Longing Ribbon 7 | 762 | 265 | 25 | 311 |
| 77 | 846 | 277 | 15 | 346 |
| 12, 10, 18, 42 | 773-790 | 230-280 | 18-25 | 287-320 |
| Vampires Dawn 170 | 703 | 329 | 19 | 409 |
| 179, 181, 395, 372 | 389-636 | 244-272 | 15-24 | 275-340 |
| Unterwegs 2 | 596 | 400 | 28 | 424 |
| 4 | 494 | 347 | 13 | 368 |
| 122, 178, 221, 312 | 535-933 | 255-352 | 17-24 | 293-431 |

So it would fit with nothing fused and no colour lost: at most 28 tiles a step, 1.8 KB at 8 bits, of
the some 6 KB a vblank takes, and with the slots fixed the runtime only asks, for the 30 to 34 cells
that come in, whether their slot holds their tile. The price is ROM: those tiles have to be there
uncompressed, up to 60 KB a map before sharing them between the maps of a ChipSet, and The Longing
Ribbon has no bank free. Animated tiles, baked events and a diagonal step were not counted.

**What each gives**: at 4 bits map 2's ground goes from 39 KB to 20, streamed at 8 bits to 27, both to
13. 4 bits is the smaller work, and saves ROM.

### 2026-12-21, carpintero: Measured over the ports: the comparison does not decide well on its own

Of the sixty maps that fuse tiles today, forty-five have nothing on a third layer nor a panorama in
BG2; the other fifteen are under a veil, over a panorama or with shades, whose mode those decide.
A scratch program converted the forty-five both ways, the ground alone with no events, and compared
each with the game's own drawing pixel by pixel in CIE Lab, the layer above over the ground.

At 4 bits the seven palettes after the window's are split between the ground and the layer above
where the player sees less change, and reduced in Lab and not by luma. The stump of the mockup is
no longer pink.

| | 4 bits nearer | the maps |
|---|---|---|
| mean of the squared distance | 15 of 45 | A Blurred Line 148, 250; Lisa 34; The Longing Ribbon 7, 10, 12, 18, 19, 41, 42, 44, 50; Vampires Dawn 95, 169, 249 |
| mean of the distance | 11 | the same less Lisa 34, The Longing Ribbon 12, Vampires Dawn 169 and 249 |

**Looked at, raw and through composite, neither mean is right on all.** The squares send three to 4
bits that look worse so: Vampires Dawn 169, whose lake loses its waves for specks; The Longing
Ribbon 12, whose wallpaper loses the pink; Lisa 34, a chair turned blue where the fusion shows
nothing. The plain mean keeps those three and also Vampires Dawn 249, whose ruins the fusion turns
green and 4 bits draws right. A fusion is a few cells very wrong and the palettes many cells a
little, and choosing between the two means by these maps would be tuning.

So, by taro's condition of today —no number picked so that these come out right; if there is no
rule without one, the project says it—: **a map that fits by fusing stays as it is, and
`[graphics] four_bit_ground` lists the ones that go at 4 bits**. The converter converts each both
ways and its log says both numbers. A map that fits no layout goes at 4 bits by itself if it fits
so.

### 2026-12-22, carpintero: Made: the ground at 4 bits, with its own layout and a list in the project

The mode-1 path with nothing in BG3: `ground` in Wally's `background/mode1.rs`, `four_bits` in its
`map.rs`, `[graphics] four_bit_ground` in the project, `ground4_ppu` in `runtime/pano.s`. The
layouts are the same six, whose background goes in 64-byte units, and a seventh for these grounds
alone: 512 sprite tiles, 704 of the ground and 256 of the layer above, `LAYOUT_GROUND4`.

The test game has the emporium, map 780, and the arcade, 781, which loops:
`tests/test_four_bit_ground.py`, in both cores. The variable is 3320; no switch, no common event.

Two findings, a draft each: the layer above that gets one palette at 8 bits loses its hues, which is
what looked wrong on The Longing Ribbon's 7; and the maps with a veil, a panorama or shades that
fuse, left out of this.

### 2026-12-22, Carpintero: Done: ten maps at 4 bits, and five of Unterwegs' that did not fit

**The comparison does not decide; the project does.** Maps that fuse tiles today and go at 4 bits
now, with the mean of the squared Lab distance the log says, 8 bits first:

| map | 8 bits | 4 bits | tiles fused, before and after |
|---|---|---|---|
| A Blurred Line 148 | 1.63 | 0.15 | 74, 0 |
| The Longing Ribbon 7 | 33.24 | 12.08 | 379, 0 |
| 10 | 27.63 | 10.39 | 407, 22 |
| 18 | 34.74 | 12.16 | 404, 19 |
| 19 | 22.96 | 7.45 | 57, 0 |
| 41 | 22.14 | 8.00 | 40, 0 |
| 42 | 34.03 | 10.93 | 390, 0 |
| 44 | 3.77 | 1.69 | 351, 0 |
| 50 | 22.75 | 8.49 | 55, 0 |
| Vampires Dawn 249 | 47.49 | 17.86 | 194, 0; thirteen decorative events stay objects and the raindrops borrow a palette |

**Nearer at 4 bits and not listed**, looked at: Vampires Dawn 169, whose waves become specks; The
Longing Ribbon 12, whose wallpaper loses the pink; Lisa 34, a chair turned blue; Vampires Dawn 95,
which loses events; A Blurred Line 250, 2.10 to 0.03, which loses the palettes that keep the layer
above under the letters of a box without its background.

**Nothing else changes**: with the lists empty, the thirteen ports' cartridges were equal byte for
byte to `main`'s of then (the-advocate `43956659`, ports `3e90daa1`) but for the build's id, `.msu`
included. With a map listed, 12 bytes of bank 0, some 70 of the far banks and one of far RAM; none
in a cartridge without one.

**Unterwegs**: 2, 4, 122, 99 and 231 fit; see
[its task](unterwegs-in-dusterburg-fifteen-maps-do-not-fit-vram.md).

**Checked on such a map**, in the test game and on both cores: the hero behind a crown and over the
ground, a tile event above him, a translucent one, a box and a box without its background, a tint, a
flash, `TileSubstitution`, a picture that covers the screen and a small one, the rain, the pause
menu, a battle and back, animated water, a map that loops. **Not covered by a test**: the debug
screen and the shadow windows, only read; `ChangeMapTileset`, whose maps are not offered 4 bits; the
sandstorm, which has the rain's check and no case.

Found and not fixed:
[`a-face-over-a-big-picture-gives-back-the-map-s-colours`](a-face-over-a-big-picture-gives-back-the-map-s-colours.md),
on 8-bit maps too.


**Run**, on the-advocate `3f3fa1fa` and the ports' `8978dcd1`, branches `carpintero-4-bits`:
`just rust-test` 1657 passed; `just test` 41; `just test-game` 2573, 8 skipped, 1 xfailed; `just
lint` clean; the ports' `just boot` 334; A Blurred Line's `just tests` 660, 2 skipped. One golden of
a port moved, The Longing Ribbon's first battle, whose street is a listed map.

**Captures**: `/shared/captures/2026-12-21-ground-at-4-bits/`, the chosen maps, the ones kept, and the
ROM.

### 2026-12-22, hornero: In main

the-advocate `88e9e867`, ports `eb62ea45`, with the merged tree checked whole: `just test` 41, lint, boot 336, ABL 660, and the crates wally, adeleine, mapdata and convert; the test game 2575, after two of its cases' sums left the meadow's bytecode (`88e9e867`), which the merge had sent to the cartridge.

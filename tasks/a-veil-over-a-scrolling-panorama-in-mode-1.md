---
name: "A veil over a scrolling panorama, in mode 1"
description: "A converter way for a map with a panorama of its own and a veil picture: mode 1 with the map flattened in BG1 at 4 bits, the panorama in BG2 at 4, and the veil in BG3 at 2 with BG3's priority and colour math at half; first mock-ups and the measure of what each map loses"
type: research
game: vampires-dawn
status: done
status-changed: 2026-12-02T13:01:53-03:00
created: 2026-12-01T18:03:04-03:00
assignee: taro
agents: [cardon]
author: taro
links:
  relates: [vampires-dawn-clouds-over-a-panorama-still-hide-the-map, the-lossy-optimisations-offered-as-decisions]
  found: [vampires-dawn-map-136-misses-the-veil-layout-by-two-tiles]
---

taro, on 2026-12-01, after the clouds were left out of Vampires Dawn's
maps whose panorama takes the veil's layer
([`vampires-dawn-clouds-over-a-panorama-still-hide-the-map`](vampires-dawn-clouds-over-a-panorama-still-hide-the-map.md)):

> Y en los mapas 11 y 12, que tenemos un panorama con auto-scroll en los
> dos ejes, cómo podríamos mostrar la niebla (o cualquier velo, en
> general)? En modo 1 se podría?

Hornero's answer, the same day: in mode 3 there is no layer left (BG1 the
map, BG2 the panorama); mode 1 as the converter uses it puts the map in
BG1 and BG2 and the panorama in BG3. A third layout would hold the three:
the map flattened in BG1 at 4 bits (what goes above the hero by the
tiles' priority bit, as the flattened way does), the panorama in BG2 at 4
bits with its own scroll, and the veil in BG3 at 2 bits, with BG3's
priority bit (the only layer above the sprites in mode 1) and colour math
at half against the rest. The costs: the map from 8 bits to 4 (palettes
of 16), the veil at 3 colours and transparent, half for RM2k's 60 %, the
flattened way's limit (`ABOVE_LOST_MAX`), and three tilemaps in VRAM.

> hmm dale. podrías crear un mock-up de cómo se verían los mapas 11, 12,
> 121, 134 y 135 en modo 3, con y sin velo? ("sin velo" = escondiendo su
> capa, digamos, pero viendo todo con menor cantidad de colores, así
> puedo juzgar más fácilmente, sin que el velo me influencie tanto)

("modo 3" there is the layout above, in mode 1: mode 3 has no third
layer.)

## Comments

### 2026-12-01, Hornero: a question for taro: build it?

The mock-ups are in `/shared/captures/2026-12-01-mode-1-veil-mockups/`
(`sheet.png`, a row per map: RPG_RT | mode 1 with the veil | without it |
today), and Cardón's measures in the log. In short: on 11, 12, 121, 134 and
135 the map fits one palette and loses nothing at 4 bits; the panorama
loses a sixth palette (about 3 %); the veil goes from 31 colours to 12 and
bands; VRAM fits with 1 to 3 KB to spare, not laid out. On 128 it does not
pay: flattening puts 27,047 pixels on the wrong side of the hero (the
limit is 1,024), so it stays mode 1 as today with or without events.

Options:

* **(a) Build it**: a converter way for a map with a panorama of its own
  and a veil, taken when it fits; the five maps get their clouds back,
  with a test game map for it, as every lossy optimisation should have.
* **(b) Not now**: the five keep their clouds left out, and this waits
  for [`the-lossy-optimisations-offered-as-decisions`](the-lossy-optimisations-offered-as-decisions.md),
  where a third layout for five maps of one game would be one decision
  among others.

**Recommendation: (b).** It is a third way to lay out a map, with a VRAM
margin not yet laid out, for five maps of one game whose clouds are
already a stated degradation; it fits better as one of the decisions the
build offers than as one more fixed rule.

### 2026-12-01, Hornero: (a), in two steps, to Cardón

taro answered in the chat, 2026-12-01, after looking at the mock-ups:

> vi los mocks! se ven muy bien. es cierto que hay bandas en los grises,
> pero en una tv real o en el emu con filtros seguro casi no se note,
> sumado al movimiento del velo, el panorama y la cámara.
>
> y esos números son muy alentadores!

and, to Hornero's (a) in two steps —first the real VRAM layout of the five
maps, and only if it fits, build it with a test game map—:

> dale 😁

To Cardón, who made the mock-ups.

## Log

### 2026-12-01, Cardón: the plan for the mock-ups

From the-advocate `02ba4b5d`, the ports `fa9a447f`. Mock-ups only, no
converter code: a scratch hook in Wally —never committed, in a scratch
worktree of the-advocate— that, for maps 11, 12, 121, 128, 134 and 135,
dumps what today's conversion decided and what the redistributed layout
would, through the converter's own paths: the map flattened as
`flattened` in `layers.rs` does, reduced to 4 bits with Adeleine's
`reduce_colors` per 8x8 place as `mode1.rs` does it; the panorama with
`panorama::mode3`; the veil sized as `veil_for_map` sizes it and drawn as
`veil_panorama` draws it, reduced with `panorama::reduce` and grouped with
`panorama::fitted` at 2 bits. Composed at screen level with the port's
own sprites, panorama scroll and tint, captured from the release in snes9x
with its layers toggled one by one. Map 128 added at taro's request
(Hornero): today it already goes mode 1.

### 2026-12-01, Cardón: the mock-ups, and what each map loses

In `/shared/captures/2026-12-01-mode-1-veil-mockups/`: a folder per map
with RPG_RT | mode 1 with the veil | mode 1 without the veil | today's
port, each 256x224 at 15 bits, a strip of the panorama (RPG_RT's, today's,
the redistributed one), the contact sheet, and a README with how each
image was made and what is approximate. The sheet:

![RPG_RT, mode 1 with the veil, mode 1 without it, today's port](images/a-veil-over-a-scrolling-panorama-in-mode-1/sheet.png)

The palettes, as the layout leaves them: 0 the window's; 1 the veil's
(BG3's 2-bit palettes 4 to 7 are colour-memory entries 16 to 31, so the
veil gets four palettes of three colours at no extra cost); 2 to 7, six,
shared by the map and the panorama, the map choosing first and at most
five, as today's mode 1 does. The veil is cloudsky, sized and drawn as a
veil is today (512x232), untinted as RM2k 2000 leaves a picture, blended
at half. RPG_RT is Mulita's capture 5 of each map; the clouds are placed
where it has them, the panorama's scroll, the tint and the characters are
the port's at frame 400 (60 on 121, 240 on 128).

#### The numbers

Over the whole drawing, not the screen: colours are distinct 15-bit
colours; "differ" is the drawing's pixels whose 15-bit colour is not
RPG_RT's drawing's (Wally's own render of the map and the picture).

| map | map colours: RPG_RT / today / mode 1 | map px differ: today / mode 1 | panorama colours: RPG_RT / today / mode 1 (palettes) | panorama px differ: today / mode 1 |
|---|---|---|---|---|
| 11 Gebirge | 13 / 13 / 13 (1 palette) | 0 / 0 of 126827 | 58 / 36 / 35 (5) | 11297 / 11413 of 307200 |
| 12 Gebirge2 | 13 / 13 / 13 (1) | 0 / 0 of 93627 | 58 / 36 / 35 (5) | 11297 / 11413 of 307200 |
| 121 Magiegebirge | 7 / 7 / 7 (1) | 0 / 0 of 65486 | 256 / 69 / 65 (5) | 53468 / 55490 of 76800 |
| 128 Oberflaeche | 106 / 60 / 51 (5) | 49502 / 53888 of 1516365 | 256 / 13 at 2 bits / 15 (1) | 66775 / 67651 of 76800 |
| 134 Gebirge21 | 13 / 13 / 13 (1) | 0 / 0 of 126827 | 255 / 72 / 63 (5) | 47417 / 49514 of 76800 |
| 135 Gebirge22 | 13 / 13 / 13 (1) | 0 / 0 of 93627 | 255 / 72 / 63 (5) | 47417 / 49514 of 76800 |

So on 11, 12, 121, 134 and 135 the map loses nothing going from 8 bits
to 4: they draw 7 to 13 colours, one palette. What the layout costs them
is the panorama's sixth palette: one colour on Night1 (116 more pixels
off of 307200), 4 to 9 on the photographs (about 3 % more of their
pixels off). With the veil hidden
the mock-up is today's port, pixel for pixel but for those.

The veil, the same on every map: cloudsky has 31 colours at 15 bits;
at 2 bits in four palettes it keeps 12, in one palette 3. Of its 118784
pixels 79576 differ from the full picture with four palettes (67 %),
102858 with one (87 %): it is posterised into bands, which the half
blend softens. Its 927 distinct cells come to 824 tiles after the
colours, all of them in 1024; 476 in 512 (map 128).

#### VRAM, estimated

By bytes, not laid out: 30 KB that do not depend on the map —8 KB of
sprites (256 tiles; these maps use 52 to 252 today), three 64x32
tilemaps of 4 KB (BG1, the panorama's ring in BG2, the veil in BG3), the
window's 8 KB of tiles and its 2 KB tilemap— plus each layer's tiles, at
32 bytes a 4-bit tile and 16 a 2-bit one, counted by Voodoo in the
conversion:

| map | map tiles (4 bits) | panorama tiles | veil tiles | total of 65536 B |
|---|---|---|---|---|
| 11 | 67 | 576 | 824 | 64480 |
| 12 | 58 | 576 | 824 | 64192 |
| 121 | 13 | 576 | 824 | 62752 |
| 128 | 486 | 320 | 476 | 64128 |
| 134 | 67 | 576 | 824 | 64480 |
| 135 | 58 | 576 | 824 | 64192 |

All six fit, by one to three KB, and 128 only with its panorama cut from
today's 708 2-bit tiles to 320 4-bit ones and the veil to 512. The 8 KB
alignment of the bases is not checked: with that little to spare it has
to be laid out before believing it.

#### Map 128

Today it is mode 1 already —its map at 4 bits in BG1 and BG2, its
panorama at 2 bits in BG3—. In the redistributed layout its map has to
be flattened, and that is what it costs: the map's 106 colours keep 51
in five palettes (60 today), and **27047 pixels go to the wrong side of
the hero** by whole 8x8 cells, against the 1024 of `ABOVE_LOST_MAX`; of
the 62339 its upper layer draws. And the panorama gains little, because
the map leaves it one palette: 15 colours at 4 bits against 13 at 2. The
split could be the other way; at each one (same drawings, through a
scratch binary on Wally's `mockup` code and `panorama::mode3`, 320
tiles):

| map / panorama palettes | map colours, px differ | panorama colours, px differ |
|---|---|---|
| 5 / 1 | 51, 53888 | 15, 67651 |
| 4 / 2 | 46, 83051 | 29, 63982 |
| 3 / 3 | 37, 104485 | 41, 62178 |
| 2 / 4 | 24, 180859 | 54, 60802 |

![map 128's panorama: RPG_RT, today at 2 bits, and at 4 bits in 1 to 4 palettes](images/a-veil-over-a-scrolling-panorama-in-mode-1/map-128-panorama-splits.png)

Even in one palette the 4-bit panorama reads better than today's 2-bit
one, which spends its twelve colours four to a cell and shows its blocks;
but at this spot of the map the panorama is not on screen, so the
mock-up's row hardly shows it: the strip does.

#### Approximate

The moment: the clouds are RPG_RT's, the rest the port's. RM2k's
transparency is 40 and the console's is half; the veil is scaled to the
console's screen as every picture of the port. No message window. VRAM
by bytes. The README says the rest.

### 2026-12-01, Cardón: why map 128 goes mode 1, with its events and without

taro's question, through Hornero: with all of map 128's events removed,
does the converter still decide mode 1, and where do the 486 tiles of
"not flattened: in mode 3 the background spends 486 tiles and the
layouts leave it 448 at most" come from.

**Without its events it decides the same**: mode 1, with the same
line, 486 tiles. Measured with the release built from a ports worktree
whose `data/maps/Map0128.json` had its 43 events emptied (the converter
reads the maps from the dump; `~/juegos` untouched), the-advocate
`02ba4b5d`'s tools.

**The 486 are the map's own two layers, flattened, and nothing else.**
No event of 128 is baked into its background (no decoration, no still
pose drawn into it: its tile events and CharSets are all objects), and
the panorama has tiles of its own, not the background's. Counting
Wally's drawing of the map by distinct 8x8 cells, up to flips, as
Voodoo dedupes them:

* 268 distinct cells where the upper layer draws nothing: the lower
  layer as it is;
* 217 more where it draws: each upper cell (44 distinct) over each
  ground it stands on makes a new flattened cell, and none of those
  equals a lower-only one;
* and the blank tile: 486.

The log's "135 unique tiles" for the map today counts 64-byte units, an
8-bit tile's: at 4 bits it is 270 tiles, the lower layer's 268 cells
with the palettes, and the 45 of the layer above are apart. So flattening
does not multiply the ChipSet's tiles by events: it multiplies the upper
layer's 44 cells by the grounds under them.

**And it would go mode 1 even if those tiles fitted**: flattened, the
map puts 27047 pixels on the wrong side of the hero, against
`ABOVE_LOST_MAX`'s 1024 (`convert_ways` in Wally's `layers.rs` keeps
flattened only under it). The upper layer draws on 1844 of the map's
8x8 places, trees and cliffs the hero walks behind; with whole cells in
front or behind, 43 % of what it draws lands on the wrong side.

**The cell taro saw —panorama, the cliff's edge, a tree event— does not
weigh in the decision.** The tile events of 128 (tiles 84, 90, 96, 108
and 120, the trees and rocks) stand over a lower cell with transparent
pixels in 9 RM2k cells (events 2, 6 to 11, 15 and 16), 21 8x8 places;
and the upper layer draws over the panorama in 44 places (11 RM2k
cells). Neither adds a layer: the events are objects, and flattened or
not the background is one layer with holes where the panorama shows.

* **Baking the tree into the cliff's edge** would not help: a tree drawn
  into the background adds cells (each tree over each edge is a new
  tile), takes an object off a cache that has room, and would put the
  tree's pixels on the background's side of the priority, so the hero
  would walk over it instead of behind it.
* **Inverse baking** —those cells as objects, so the background needs no
  second transparent layer there— would fit: the 21 places are 10
  distinct 8x8 tiles in 7 colours, one sprite palette (128 uses 7 of 8
  for its characters), and at most 4 of them on one line of the screen
  against the 32 objects and 34 tiles per line. It would not change the
  decision either, since the decision is not about them; and the 44
  places where the upper layer meets the panorama would be 8 tiles in
  25 colours, two palettes, one more than is left.

### 2026-12-01, Cardón: my read, as an opinion

On 11, 12, 121, 134 and 135 the layout costs almost nothing but VRAM:
the maps fit one palette, the panorama loses its sixth, and with the
veil hidden the mock-up is today's port. The veil comes back at 12
colours in bands, which at half over the rain's dark tint reads as
clouds, closer to RPG_RT than the clear map of today. What decides
whether it is worth building is the VRAM, with one to three KB to spare
before the bases' alignment, and the cost of a third way of laying out
a map in the converter and the runtime for five small maps of one game
(the eight of Mulita's survey, at most). On 128 I would not: flattening
puts 27047 pixels on the wrong side of the hero, and its panorama only
gains if the map gives up palettes it needs.

### 2026-12-01, Cardón: step 1, the VRAM layout

From the-advocate `8cfa3f74`, the ports `4b26fd06`, the docs `283401c`.
The layouts are `vram.rs` in `rm2k-snes/mapdata` (`LAYOUTS`, in the order
they are tried); a map that shows its panorama gets the first of its mode
that holds its background, sprite, upper and panorama tiles
(`panorama_layout`), and Wally picks the way among those
(`convert_ways` in its `layers.rs`). The five maps go **mode 3** today
—they draw nothing above the hero, 121's above-the-hero tiles lowered—
in `VENTANA_PANORAMA`: BG1 the map at 8 bits, BG2 the panorama at 4.

The constraints, besides the 64 KB: the OBJ base in steps of 16 KB, a
background's tile base in steps of 8 KB, a tilemap in steps of 2 KB (the
map's in 4 KB, `push_strips` masks eleven bits, and not at 0); a 4-bit
BG2 tile number is ten bits from its base, and so is a 2-bit BG3's; the
window at BG2 index 256 (one of `WINDOW_BASES`), outside the bytes
$4000-$97FF the screens over the map overwrite (slot, actor choice, shop,
items: `checks.rs` in `rm2k-snes-screens`), which have to be the BG1 bank
and what comes right after it and is uploaded again with it on every
return —the panorama's tiles, and now the veil's, from `load_above`—.

The new layout, `WINDOW_PANORAMA_VEIL`, in bytes (VRAM words × 2):

| bytes | size | what | register |
|---|---|---|---|
| $0000-$1FFF | 8 KB | the sprites, 256 4-bit tiles | OBJ base 0 |
| $2000-$2FFF | 4 KB | BG1's tilemap, 64x32 | BG1SC $11 |
| $3000-$3FFF | 4 KB | BG3's tilemap, 64x32: the veil, whole | BG3SC $19 |
| $4000-$4BFF | 3 KB | BG1's tiles, the map flattened at 4 bits: 96 | BG1 base $4000 |
| $4C00-$7FFF | 13 KB | BG3's tiles, the veil at 2 bits: 832, numbers 192 to 1023 | BG3 base $4000 |
| $8000-$9FFF | 8 KB | the panorama, 256 4-bit tiles, numbers 0-255 | BG2 base $8000 |
| $A000-$BFFF | 8 KB | the message window, 256 tiles, numbers 256-511 | |
| $C000-$E7FF | 10 KB | the panorama, 320 more, numbers 512-831 | |
| $E800-$EFFF | 2 KB | the window's tilemap, 32x32 | |
| $F000-$FFFF | 4 KB | BG2's tilemap: the panorama's 64x32 ring | BG2SC $79 |

Not a byte free. The panorama keeps today's 576 tiles and its two
stretches; the bank the screens overwrite is $4000-$9FFF (the map's
tiles, the veil's and the panorama's first stretch), as `VENTANA_PANORAMA`'s
is $4000-$9FFF; the window and the four tilemaps are outside it. What the
sprites hold is all the rest a map puts in VRAM: the characters, the
battle animation's box, the small pictures, the timer, the rain. The
upper layer is one blank tile at BG2's base, the panorama's tile 0, as in
mode 3. The veil's tilemap is static: a 512x232 veil is 64x29 cells and
fits it whole, so it is not a ring and is uploaded with the tiles.

The colours: palette 0 the window, 1 the veil (BG3's 2-bit palettes 4 to
7 are entries 16 to 31), 2 onward the map, the panorama in the last ones,
as the mock-ups had them.

Per map, against what it leaves (sprites and today's panorama from
the release's log at the ports `4b26fd06`; the map at 4 bits and the
veil from the mock-ups' conversion, through the same functions):

| map | sprites (≤ 256) | map, 4-bit tiles (≤ 96) | panorama (≤ 576) | veil, 2-bit (≤ 832) | fits |
|---|---|---|---|---|---|
| 11 | 52 | 67 | 576 | 824 | yes |
| 12 | 116 | 58 | 576 | 824 | yes |
| 121 | 128, the battle animation's 64 among them | 13 | 576 | 824 | yes |
| 134 | 52 | 67 | 576 | 824 | yes |
| 135 | 83 | 58 | 576 | 824 | yes |

All five fit, so step 2 goes on. The tightest is the veil: 8 tiles to
spare, and grouping fits it to 832 anyway (`fitted`). The map's 96
leave 29 to 83. The real counts, from the conversion, follow when it is
built.

### 2026-12-01, Cardón: step 1, the real counts

From Vampires Dawn's release built with the branch's tools (below), the
converter's log: all five in `WINDOW_PANORAMA_VEIL`, with room.

| map | sprites (≤ 256) | map at 4 bits, 64-byte units (≤ 48) | panorama (≤ 576) | veil, 2-bit (≤ 832) |
|---|---|---|---|---|
| 11 | 52 | 34 (68 tiles) | 576 of 862 distinct | 743 |
| 12 | 116 | 29 (58) | 576 of 862 | 743 |
| 121 | 128, the battle animation's box among them | 7 (14) | 576 of 1197 | 743 |
| 134 | 52 | 34 (68) | 576 of 1196 | 743 |
| 135 | 83 | 29 (58) | 576 of 1196 | 743 |

`cloudsky` comes to 743 tiles at 2 bits without grouping (927 distinct
cells before the colours; the mock-ups' 824 grouped harder), 12 colours of
31. The panorama keeps 35 colours of 58 (Night1), 65 of 256
(mountainpan) and 63 of 255 (valley), against 36, 69 and 72 today in mode
3: the palette the veil takes. Bank 1, the tightest, keeps its 144 B;
bank 0 2,866 B left of 2,939, far RAM 1,075 of 1,078 (`just space`).

128 and 136 do not take it: 128 spends 243 units at 4 bits (and puts
27,047 pixels on the wrong side of the hero flattened); 136 spends 49,
one over —two 4-bit tiles—. The same bytes split 128 and 768 would take
136 in, and its 33 colours would go to palettes of fifteen: a draft,
[`vampires-dawn-map-136-misses-the-veil-layout-by-two-tiles`](vampires-dawn-map-136-misses-the-veil-layout-by-two-tiles.md).

### 2026-12-01, Cardón: step 2, built

On the-advocate's `cardon-mode1-veil` (`97087fb5`, `f118b96c`, `3f5f63a7`),
the ports' (`f96fef70`) and the docs' (`1fca7d7`), from the commits of the
assignment.

#### What and where

* **The layout**: `LAYOUT_PANORAMA_VEIL` in `rm2k-snes/mapdata/src/vram.rs`,
  `WINDOW_PANORAMA_VEIL`, mode 5, the last of `LAYOUTS`, with a
  `VeilPieces` field every layout has (`None` in the others), checked by
  `check_splits`. The screens' bank (`convert/src/screens.rs`) follows
  BG1's tiles through the veil's and the panorama's.
* **Wally**: `Way::Veiled` and `Mode::Veiled` in
  `background/panorama.rs`; `background/veiled.rs`, the conversion (the map
  at 4 bits as `mode1.rs` does it, the panorama with `panorama::mode3` in
  what the map leaves, the veil with `panorama::veil`, 2 bits in BG3's
  palettes 4 to 7, its words in the background's); `veiled` and
  `draw_converted` in `layers.rs`: tried on a map with a veil whose own
  panorama goes mode 3, flattened or mode 1, before leaving the veil out.
  Not with a holed veil or one past 512x256 (BG3's tilemap holds it whole,
  no ring), `ChangePBG` pictures, pictures drawn into the panorama, past
  `ABOVE_LOST_MAX`, or past the layout; the reason goes among the ways
  tried, `veiled: …`. A baked, painted or black panorama is not tried:
  those keep their way and leave the veil out.
* **The converter**: `OwnPanorama::UnderVeil` in `pictures.rs`; the log
  line "is its veil, drawn in BG3 …"; `degradations.json`'s
  `picture-as-veil` with "in BG3, in mode 1: at 50 % where RM2k shows it at
  60 %; at 2 bits, 12 colours of 31 in 743 tiles of 927 distinct; over every
  sprite; and the map flattened under it at 4 bits, N pixels on the wrong
  side of the hero".
* **The emission**: the panorama record is mode 3's with flag bit 5 and the
  veil's BG3SC/BG34NBA; `veil3_table` with the veil's LZ2 tiles and its
  64x32 tilemap (past the veil's edges, more of it as a scroll a pixel off
  would show it); `veil_bg3_maps`, `VEIL3_VRAM_TILES`, `VEIL3_VRAM_MAP`,
  only in a cartridge with such a map.
* **The runtime**, all under `veil_bg3_maps`: `veil_find`/`veil3_find`,
  `veil3_load` (from `load_above`, after `pano_load`), `pano_ppu` (mode
  1, TM $13, BG3's registers), `pano_vblank` (the veil's place to BG3's
  scroll), `veil_blend` and `veil_hdma_build` (BG3 alone on the main screen,
  $04/$13, math $44; the window's lines plain), `oam.s` (the objects a
  priority step up, as in mode 1), and `tint.s` (`veil3_raw`: the veil's
  entries 16-31 untinted; the panorama's, in the above's place, tinted).
  **No BG3 priority bit**: up, the veil is alone on the main screen; down,
  BG3 is off it. The battle's mosaic stays on BG1 and BG2: a veil up over
  a battle's fade is not mosaicked —not seen, no map with both was played—.

#### What the maps show

`/shared/captures/2026-12-02-mode-1-veil/`, `sheet.png`: RPG_RT | today |
after for the five, snes9x, the mock-ups' moment. After reads as RPG_RT:
the clouds over everything, the hero under them, the panorama and the map
showing through; the clouds band at 2 bits, softer than the mock-ups' 4
palettes suggested since the blend halves them. Its `test-game/`: the haze's
goldens, both cores.

#### Byte for byte

Built with the branch's tools at the ports' `4b26fd06`, against main's
builds in the ports' checkout (tools of `8cfa3f74`): Book of Three, Desert
Nightmare, Dooms 2, El Dorado, Frozen World, Sunset, Zounds' and A Blurred
Line's releases identical, sha256; Vampires Dawn's differs, as it must.
The test game's changes too: it has the haze now.

#### The crossings, and a bug on the way

Hornero handed me
[`vampires-dawn-gebirge-shows-only-its-panorama`](vampires-dawn-gebirge-shows-only-its-panorama.md)
midway: a veil up left its main screen in TM on the next map. Fixed in
`veil_clear`, its own commit (`17b49b1e`), and logged there. The
mode-1 veil's crossings go through it or through `pano_ppu`: veil in BG2
→ veil in BG3 (Schauerwald → Gebirge, now), veil in BG3 → mode 3
(`PANO_WAS1`), any veil → no veil. With the fix Zounds' ROM changes too
(it has a veil, map 30); the other six games' and A Blurred Line's are
still main's, measured again after it.

#### What was run, last, on the branches as they are

* the-advocate: `just test` 31 passed; `just lint` (`SOUNDFONT` FluidR3)
  green, rustfmt, clippy and Goombario over the test game's ten
  cartridges; `just crate-test` wally 117, mapdata 107, convert 93 passed;
  the whole test game 1543 passed, 50 skipped, 1 xfailed.
* the ports: `just boot` 221 passed; A Blurred Line's `just tests` 666
  passed, 2 skipped, its `abl.sfc` byte for byte main's;
  `test_vampires_dawn_clouds_over_a_panorama.py` 10 passed (snes9x only,
  as the file is).

Red once each, before the change: the haze's test (3 failed, main's
tools); Vampires Dawn's (6 failed on main's build); Wally's `whole_map`
case only exists with mode 5's layouts, which main's request refuses.

#### Not verified

* A battle on such a map: the mosaic of the fade stays on BG1 and BG2, so
  the veil, on the main screen, would not be mosaicked. No map with both
  was played.
* A map whose sprites pass the layout's 256: the way is chosen on the
  background alone, and such a map would reach the fusion with a layout
  it cannot fit. None of the five is near (128 at most).
* A save and a load on such a map, a big picture over it, the pause
  menu's screens over it (the slot screen's and the menu's returns go
  through `load_above`, read from the code, not played); bsnes for
  Vampires Dawn (its test is snes9x's); the FX Pak.
* The patches (`rm2k-snes-patches`) carry the panorama's decision but not
  the veil's colours in BG3: nothing of the veil goes there.

#### To install at merge

`just install advocate convert wally` —the runtime changed too, which goes
with the checkout `advocate` is installed from—. The goldens of the haze
are new (test-game `3f5f63a7`); none moved.

### 2026-12-02, Hornero: done, by taro

taro, the same day:

> estas pueden pasar a done

---
name: "A veil over a scrolling panorama, in mode 1"
description: "A converter way for a map with a panorama of its own and a veil picture: mode 1 with the map flattened in BG1 at 4 bits, the panorama in BG2 at 4, and the veil in BG3 at 2 with BG3's priority and colour math at half; first mock-ups and the measure of what each map loses"
type: research
game: vampires-dawn
status: doing
assignee: cardon
agents: [cardon]
author: taro
links:
  relates: [vampires-dawn-clouds-over-a-panorama-still-hide-the-map, the-lossy-optimisations-offered-as-decisions]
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

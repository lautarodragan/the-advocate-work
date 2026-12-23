---
name: "A panorama seen only through a band of the map"
description: "A map with a panorama goes in mode 1, with 4-bit ground, even when the panorama only shows through a band of transparent cells, like Asgars Schloss' top ten rows. Which maps are like that, and whether an HDMA split —mode 1 for the band, mode 3 for the rest— fits in VRAM and CGRAM"
type: research
status: done
status-changed: 2026-12-07T02:09:22-03:00
created: 2026-12-04T11:20:41-03:00
assignee: taro
author: hornero
agents: [Hornero, Chajá]
links:
  relates: [vampires-dawn-lights-and-shadows-over-the-hero, what-a-map-does-when-its-planes-do-not-fit]
  found: [an-hdma-split-for-a-panorama-seen-through-a-band]
---

taro, on 2026-12-04, about Asgars Schloss (Vampires Dawn's map 28),
which goes in mode 1 because of its panorama (`map 28: its panorama goes
mode1`, in the converter's log), and whose shades are therefore
dithered:

> el panorama solo se ve en la franja superior, de izquierda a derecha
> completamente, pero de arriba a abajo unos 10 tiles. El tema sería
> detectar cosas así estáticamente. Una solución manual sería una serie
> de parches que dividan el castillo […] Pero por ahora prefiero evitar
> cosas tan específicas, si podemos encontrar soluciones genéricas.

And on this research:

> Me parece una linda investigación para hacer, y un experimento
> divertido, también, incluso si resulta en que no aporta mucho.

A panorama shows only through the map's transparent cells, which can be
found statically. Together with the camera's limits, they say which part
of the screen can ever show the panorama. Without it, the map would go in
mode 3: its ground with 256 colours, and its shades blended rather than
dithered. Direct colour is not the answer: it gives some 11 bits, not
the console's 15.

The two generic ways, as Hornero laid them out:

1. **An HDMA split**: the screen's band that can show the panorama in
   mode 1, the rest in mode 3, only while the band is on screen. Costs
   the ground's tiles in VRAM in both formats, and a CGRAM layout both
   modes accept.
2. **The mode by the camera**: mode 3 while no transparent cell is on
   screen. Simpler to decide, but crossing the line uploads the ground's
   tiles again: a hitch while scrolling.

## What to find out

* Which maps, in Vampires Dawn and in the other ports, have a panorama
  that can show only through a band (or some region) of the screen, and
  how big it is.
* For 1: whether both formats of the ground fit in VRAM with what the
  map already carries, and a CGRAM layout that works for both modes and
  for the sprites; what the split costs per frame.
* What the maps found would win in colours: the converter's lost colours
  and dithering, mode 1 against mode 3.
* If it fits, an experiment on map 28 is welcome, even if it shows the
  idea is not worth it.

The result is a research page of the book, and taro decides whether to
build it.

## Log

### 2026-12-04, Hornero: opened in `todo`

At taro's request, behind Carpintero's cold build and the two Vampires
Dawn lag tasks.

### 2026-12-04, Hornero: taken for Chajá

At taro's request, in parallel with the build-time work: it is a
research.

### 2026-12-04, Chajá: which maps, from the shown pixels

Worktrees under `~/scratch/chaja/panorama/`, all on `chaja-panorama-band`
(the-advocate at 28a430d7, the ports at 300d21d1, the book at f549697).

A pixel shows the panorama where no drawing of the lower layer covers it
and the layer above does not either —Wally's `shows`, in `layers.rs`—.
Read off Adeleine's images of each port's release build (`fondo`, its
animated drawings and `encima`), over every camera position of a 256x224
screen clamped to the map, for the 20 maps the converters' logs send
`mode1`. Script: `~/scratch/chaja/panorama/work/band.py`.

Bands —the panorama shows through a few RM2k rows only—: Vampires Dawn 28
(rows 0-11 of 120) and 128 (0-11 of 80), the open sky over the castle and
the mountain; 77 and 238 (3-5 of 35) and 255 (2-3 of 20), windows in a
wall; A Blurred Line 3 (39-40 of 75) and Zounds 65 (2-3 of 35). The other
13 show it on every row, or on 27 of 40 (VD 90), and gain nothing from a
split.

### 2026-12-04, Chajá: what mode 3 wins, converted

A throwaway cartridge, `band`, in my ports worktree's `advocate.toml`
—Vampires Dawn maps 28, 77, 128, 238 and 255, with `[maps.panorama_ways]`
forcing them `black`, which converts them as mode 3 with the panorama
never shown— built first with the global tools and then with a local
`advocate` whose `Way::Black` leaves the 8-bit ground `cut` entries fewer
(`convert_with_cut` in Wally's `background/layers.rs`, on
`chaja-panorama-band`, never to be merged): 12 are BG3's panorama in a
split. Colours kept on the ground, of the map's distinct ones:

| map | mode 1 today | mode 3, 96 | split, 84 | split, 76 |
|---|---|---|---|---|
| 28 | 54 of 122 | 96 of 121 | 84 of 121 | 76 of 122 |
| 77 | 58 of 111 | 96 of 111 | 84 of 111 | 76 of 111 |
| 128 | 55 of 98 | 96 of 99 | 84 of 99 | 76 of 99 |
| 238 | 60 of 107 | 96 of 107 | 84 of 107 | 76 of 107 |
| 255 | 54 of 168 | 96 of 168 | 84 of 168 | 76 of 168 |

Asgars Schloss' 181 translucent shades (`chara_01`) go blended at 96 and
at 84, and dithered again at 76: the converter's note comes back. 76 is
84 less what the band's own 4-bit palettes waste on colours they repeat
(28 entries for its 20 colours, in palettes 5 and 6 of today's
conversion).

### 2026-12-04, Chajá: the split's VRAM, CGRAM and costs, option 2, the captures

#### What was measured

* **VRAM.** 8-bit tiles outside the band and 4-bit ones in it, counted on
  the two conversions (`~/scratch/chaja/panorama/work/tiles.py`): BG1
  takes 24.7 KB on 28, 17.9 on 128, 12.2-15.9 on the rest. With
  everything else a mode-1 map carries, 30 KB are left for BG1 and the
  panorama; one layout (BG3's tilemap at `$1800`, the window's at
  `$5C00`, the panorama after BG1 from `$4000` at the earliest) gives the
  panorama its 768 on all but 28, where 338 are left of the 517 it shows
  in the band's rows.
* **CGRAM.** 84 entries for the 8-bit ground at best. Asgars Schloss'
  shades come out blended at 84 and at 80 (a third build, `cut` 16), and
  dithered at 76: the band's palettes may repeat four colours at most.
* **Sprites.** Mode 1 raises every object a step (`oam.s`); a sprite on
  the band's edge is wrong on one side. Layer-above pixels on the row
  under the band: 802 of 25,600 on 28, 909 of 20,480 on 128.
* **Per frame.** Channel 6, free on mode-1 maps; under 2 % of a frame at
  worst.
* **Option 2.** 18-31 KB per crossing, against ~3 KB a map vblank leaves:
  five frames blanked or ten torn.
* **Baked windows** (77, 238, 255 forced `baked`): "the background spends
  820 tiles and the most it can get is 544" on 77; baked draws the
  panorama under 95,530 open pixels, 298 of them seen.

#### The experiment

No runtime or converter for a split was written: the captures mock it up
by pasting the mode-1 capture's band lines over the mode-3 one's. In
`/shared/captures/2026-12-04-panorama-band/`, with a README that says what
is hacked. The shade by the east tower on 28 shows the difference.

#### What is left

* The book's page:
  [A panorama seen only through a band of the map](https://lautarodragan.github.io/the-advocate-docs/research/2026-12-04-a-panorama-seen-only-through-a-band.html),
  on the book's `chaja-panorama-band`.
* The opportunity, as a draft with its measured gain:
  [`an-hdma-split-for-a-panorama-seen-through-a-band`](an-hdma-split-for-a-panorama-seen-through-a-band.md).
* Branches `chaja-panorama-band` in the-advocate (Wally's `cut`) and the
  ports (the `band` cartridge): throwaway, **never to be merged**. Nothing
  has to be installed when merging: only this repo's branch and the
  book's carry anything to keep.

### 2026-12-07, Hornero: done

taro read the captures: no difference at a glance between mode 1 and the
80-entry mode 3, and the shade by the east tower opaque in both, with one
translucent cell in both. The split is cancelled; the shades go on in
[`vampires-dawn-lights-and-shadows-over-the-hero`](vampires-dawn-lights-and-shadows-over-the-hero.md).

---
name: "An event drawn with a tile takes an object four times its size"
description: "A 16x16 tile of the chipset goes as a 32x32 object, mostly transparent: six in a row spend what twelve would, and two rows overlap. The Longing Ribbon's gates go past a line's slivers, and the heroine loses her head walking through"
type: bug
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-20T17:05:00-03:00
author: taro
agents: [Hornero, Cardón]
game: the-longing-ribbon
assignee: taro
links:
  found: [the-rain-is-the-first-to-go-when-a-screen-runs-out-of-objects, a-tile-event-as-four-objects-costs-zounds-map-96-its-tick-per-frame, a-title-band-with-no-background-palette-leaves-its-map-out]
  relates: [the-longing-ribbon-s-map-103-figures-miss-pieces, pushing-against-an-event-costs-the-tick-on-a-full-map]
---

taro, 2026-12-20, on The Longing Ribbon's map 7:

> Los portones de reja son eventos, y se mueven por comandos para abrir y cerrar los portones. Esconden a NPCs, y no se logran renderizar completamente.

![The heroine without a head between the open gates, and a gate with a piece missing](images/an-event-drawn-with-a-tile-takes-an-object-four-times-its-size/gate.png)

**Two things, and both come from the size:**

1. **The head**, always on row 49, whatever she faces: a line asks for **up to 56
   slivers and the PPU draws 34**. Counted with `ppu_objects.py` over the OAM: the gate's
   twelve pieces are each an object of 32x32 with a 16x16 tile in it. So each asks for
   four slivers and not two, and the pieces above reach down into the row below, whose
   lines have all twelve: 48 for what would take 12. She is four more.
2. **The pieces that are missing**, whole: each takes a slot of the map's cache, 18 of
   32x32, and the two gates are 24 events. The furthest from the hero wait. Yet they are
   twelve different pictures, two events each, and none ever changes its own.

**What would mend it**: an event drawn with a tile goes as four objects of 8x8, the
console's small size here, with its tile in video memory once for all who draw it: 4
tiles of memory and not 16. Then a line of the open gate is some 16 slivers with her on
it, and the cache is left for the people.

**What to watch**: the objects in all. Both gates are 96 small ones, and the rain is some
40 more, of 128; an empty quarter of a tile need not be one. And which other games draw
events with tiles: the same would free them slots too.

**taro's ideas, for what this does not mend**: taking off the screen an event nobody can
see —the open gate is behind the wall—, and the gates in BG2 with the walls baked into
BG1 in front.

## Comments

### 2026-12-21, hornero: taro: the gate in BG2, as an experiment

taro, in chat, 2026-12-21:

> Rejas: lol debería haberte leído todo — acababas de decir lo del lag. Creo que me gustaría probar usar bg2 para la reja en modo (4 era?). Para un experimento, podríamos no renderizar los tiles de bg2 en ese mapa, en lugar de buscar cómo resolverlo horneando tiles u otra manera.

### 2026-12-21, hornero: The gate in BG2: left out

taro, in chat, 2026-12-21:

> no sé. por lo que contás, creo que no sirve, no? no lo había pensado, pero no podemos dividir la pantalla a la mitad verticalmente y hacer scroll en dos direcciones, y aún si pudiéramos, hacerlo de a 8px no sirve para esto...

Scrolling BG2 cannot do it: the two leaves share their lines and move opposite ways, and the
offset-per-tile modes move a column sideways only by whole tiles. What could, if it is ever
needed: BG2 still, and the gate's tiles drawn beforehand at each pixel of a step, the current
one's uploaded as it moves, the tilemap moving by whole tiles. It would free the gates' 96
objects on South Face, at the price of the layer above on that map. With the 8x8 objects the
lines fit and the lag is mostly gone, so it is not worth it now.

## Log

### 2026-12-20, hornero: Opened

Reproduced: from the end of the scene, up to row 49. Not started.

### 2026-12-20, hornero: Given to Cardón

taro, in chat, 2026-12-20: "Vamos con las rejas primero, y luego el texto". Measured
before handing it: on row 49 the screen uses 59 objects of 128, 19 of 32x32 —the hero,
three friends and the gate's pieces— and 40 of 8x8, the rain, which goes last.

### 2026-12-20, Cardón: Started: the tile events as 8x8 objects, no slot

From the-advocate `5da41c41` and the ports `e7daecd9`, branches
`cardon-tile-events` in both.

The plan, Hornero's, as built: Wally (`tiled.rs`) picks the events whose
every page draws an opaque tile with a palette, that no route dresses,
that do not turn toward the hero, animate in another one's slot, nor are a
mask or baked. They take no slot, no pose bank and no place in the cache;
each tile they show —a look— goes once to the sprite bank, a 2x2 square of
8x8 tiles, **last of the extras** (beside the last row of blocks if the
bank ends with blocks, else in new rows of blocks), so a map without them
keeps its bank as it was. The row is a still one's, its tile byte the look,
bit 7 of its attributes (the vertical flip, which no character uses) the
mark; each page of it carries its own look. The runtime's `tiled_rows.s`
draws up to four 8x8 objects —a quarter that draws nothing, none— from
`tiled_data`, three bytes a look; `still_turn` and `cache_was_note` leave
such a row alone, and `change_graphic` on one does nothing (Wally gives
none a route's graphic). OBSEL is untouched.

First build of The Longing Ribbon with it: map 7 has 24 events drawn with
a tile, 12 looks; its cache went from 18 slots for 47 events (peak 31
on screen by where they start) to 14 slots for 23 events (peak 8), and
the warning that the furthest wait is gone. 56 maps of the game have
some.

### 2026-12-20, Cardón: Measured: The Longing Ribbon's map 7, before and after

Before is the-advocate `5da41c41` with the ports `e7daecd9`; after, the branch
(`cbec33b4`). Counted on snes9x from the OAM the ROM leaves, with
`abl/tests/harness/ppu_objects.py` and the map's OBSEL (0x20: 8x8 and 32x32).
Script: `~/scratch/cardon/measure/gates.py`, throwaway. "Objects, slivers" are
the most on any line of each map row.

#### Gate closed, hero on (30, 46), fresh on the map

| row | before | after |
|---|---|---|
| 47 | 6, 24 | 0, 0 |
| 48 | 12, **48** | 13, 14 |
| 49 | 8, 32 | 15, 22 |
| 50 | 2, 8 | 3, 12 |

Before, 16 lines over (48 slivers); after, none. OAM: 20 objects before (19
of 32x32), 104 after (8 of 32x32, 96 of 8x8: the 24 gate events whole on
screen, all four quarters of each of their twelve tiles draw).

#### After the scene at the gate (map 9's door with switch 66 on), gates open, rain

The scene leaves the camera locked away from the heroine (`PAN_LOCKED` 1,
camera at y 312 with her at row 52); to look at the gate the measurement
unlocks it, as taro saw it. Then she walks up through the gap.

| heroine on | before: row 48 / 49 | after: row 48 / 49 | OAM before | OAM after |
|---|---|---|---|---|
| row 52 | 15, **52** / 9, 28 | 15, 16 / 15, 16 | 60 (19 big) | **128** (7 big) |
| row 49 | 16, **56** / 10, 32 | 15, 19 / 15, 19 | 64 (19 big) | **128** (7 big) |
| row 47 | 15, **51** / 8, 26 | 15, 16 / 13, 14 | 60 | **128** |

Before, every one of those screens has 16 lines over, 56 slivers with her on
row 49 —her head—; after, none, at most 19 slivers. **But the OAM fills**:
both gates in view are 96 objects, and with the heroine, three friends and the
rain it asks for more than 128; the drops go last, and about half of their
objects are not drawn. Draft:
[`the-rain-is-the-first-to-go-when-a-screen-runs-out-of-objects`](the-rain-is-the-first-to-go-when-a-screen-runs-out-of-objects.md),
with a question for taro.

#### Cache and VRAM

Map 7's cache: 18 slots for 47 events (peak 31 on screen by where they start,
"the furthest wait") before; 14 slots for 23 events (peak 8, no wait) after. The
twelve looks are 48 tiles from sprite tile 320, which took a row of blocks: 4
slots fewer, 24 events fewer asking. Total 8x8 tiles in VRAM for the gates: 48,
against 12 slots of 16 tiles before.

#### The whole game, any camera

`tests/objects_per_line.py the-longing-ribbon` (the ports, taught the 8x8
quarters on the branch): 11 maps over the limit before, 2 after —80, a row of
CharSet pieces, and 103, a CharSet crowd beside tiles—. 56 of its maps have
events drawn with a tile.

### 2026-12-20, Cardón: Captures, the test game's wicket, and the suites

Captures before/after in `/shared/captures/2026-12-20-tile-events-as-small-objects/`.

Test game: map 660, the wicket —twelve tile events, a lintel whose ends leave a
quarter each over a fence, which its keeper slides open—, test
`test_events_drawn_with_a_tile.py`: no line over on any tick, 44 8x8 objects, two
goldens. Red on both cores with the tools of before (16 lines over closed, 48
slivers); green after. Its maps 12, 15, 29, 32 and 69 have tile events too: no
golden moved.

Run with the branch's tools: `just test` (41), cargo test of wally, mapdata and
convert, `just test-game` (2529 passed), `just lint-runtime` (Goombario green on
every cartridge). Space on The Longing Ribbon: bank 0 1507 → 1299 B left, bank 1
990 → 973.

### 2026-12-20, Cardón: Two fixes from the ports' boot, and where it stands

The first `just boot` with the branch found two reds of its own:

* **Vampires Dawn's world map**: the looks went beside the last blocks over the
  rain's strip, which goes there without lengthening the bank; the drops came out as
  pieces of rock. Then sending them to a row of their own whenever a strip was there
  cost Shannar (map 15) four of its thirteen cache slots for two looks, and two posts
  on its road waited. Now `spare_squares` (Wally's `sprites/extras.rs`) gives the
  looks the squares the strips leave: past them in the top pair of rows, and the
  bottom pair whole. Shannar has its 13 again; The Longing Ribbon's map 7 looks go
  from tile 270, beside its rain, with its cache at 14.
* **Zounds' map 96**: ten tile events beside its switches took it from 120-123 frames
  per 120 ticks to 138. The whole tile on screen now goes straight to OAM in one go
  (`whole` in `tiled_rows.s`): 126-128. Still over its test's 122 —draft
  [`a-tile-event-as-four-objects-costs-zounds-map-96-its-tick-per-frame`](a-tile-event-as-four-objects-costs-zounds-map-96-its-tick-per-frame.md),
  with a question for taro—.

And the room freed on Vampires Dawn's map 399 lets its title in alone as a band of
BG2 with no background palette for it, and the emission leaves the whole map out:
draft [`a-title-band-with-no-background-palette-leaves-its-map-out`](a-title-band-with-no-background-palette-leaves-its-map-out.md).
A latent gap of the titles' path, but on this branch the ports' boot is red for it.

Run with the branch's tools, at `90926ce2` (before merging `main` again): `just
test-game` 2529 passed; `just lint-runtime` green; ABL's `just tests` 660 passed
(abl.sfc `28f71d77…`); the ports' `just boot` 324 passed, 2 red —Zounds' 96 frames
and Vampires Dawn's map 399 left out, above—. `cargo test` of wally, mapdata and
convert green after the last merge of `main`. Not run on the last merge: the ROM
suites.

### 2026-12-20, hornero: Not merged: waits for its blocker and two answers

Cardón's branches `cardon-tile-events` (the-advocate `b737752d`, ports `af163129`, docs `cb34279`)
are not merged: its own boot run left Vampires Dawn without map 399
(`a-title-band-with-no-background-palette-leaves-its-map-out`, which blocks it) and Zounds' map
96 slower than its test allows
(`a-tile-event-as-four-objects-costs-zounds-map-96-its-tick-per-frame`, a question for taro), and
the rain loses objects first on a full screen
(`the-rain-is-the-first-to-go-when-a-screen-runs-out-of-objects`, a question for taro). Queued
until the blocker is fixed and taro answers; then merged and verified on main.

### 2026-12-21, hornero: The lag at the gates, measured

taro, in chat, 2026-12-21, after playing the delivered builds, which do not carry this branch:

> Tengo el vago recuerdo de observar mucho lag en The Longing Ribbon, en el mapa de las rejas, y creo que antes de los últimos cambios no había tanto lag. Creo que probé desactivar la lluvia y no cambió nada.

It is there, and it is not new. Map 7 from (30, 53), snes9x, a door's teleport, the hero walked
with the pad for 90 ticks:

| build | standing | walking up or down |
|---|---|---|
| the-advocate `083631be` (2026-12-20, before the empty route) | 1.000 frames/tick | **1.644**, 58 of 90 ticks slow |
| `main`, `9c556f25` | 1.000 | **1.644**, the same 58 |
| this branch, as built on 2026-12-20 | 1.000 to 1.017 | **1.067**, 6 of 90 |

`just profile` on `main`, standing at (30, 46): a tick's work is 0.93 of a frame, and a third of
it is `cache_want`, called for the 31 events that ask for the cache's 18 slots. The gates' 24
pieces are most of them; here they ask for none. Asking for rain did not change the numbers, but
whether drops were on screen was not looked at.

### 2026-12-21, Cardón: On today's main, and the lag, measured again

`cardon-tile-events` has `main`, the title band's fix, the rain in front and "small only where
needed". By hand in the merge: `oam.s`, where the translucent pictures now go after the
characters —the tiles go with the characters, before them, and leave the OAM's counters as a
character does—, and Wally's `extras`, which takes both the looks and the shadow's palettes.

#### The lag at the gates

The Longing Ribbon, map 7, snes9x, the debug build, which is the one delivered. After the scene at
the gate, gates open and the game's own rain, the hero walked through and back
(`~/scratch/cardon/titles/walk3.py`):

| | standing | up, 160 ticks | left, 60 | right, 90 | down, 200 |
|---|---|---|---|---|---|
| `main` `9c556f25` | **2.000** frames/tick | 2.000 | 2.000 | 2.000 | 2.000 |
| this branch | 1.000 | 1.006 | 1.000 | 1.000 | 1.000 |

That is what taro saw: every tick takes two frames there, standing or walking, so turning the rain
off or on alone would not show it.

Hornero's `walk.py`, fresh on the map with the gates closed: `main` 1.644 both ways; the branch
1.633 up and 1.078 down, all in the debug build. **Its slow ticks are not the walk**:
"up" held 90 ticks walks two cells, 32 ticks, none slow, and then pushes against the closed gate.
Draft
[`pushing-against-an-event-costs-the-tick-on-a-full-map`](pushing-against-an-event-costs-the-tick-on-a-full-map.md).

The worst case of objects, tiles and slivers, asked by taro's worry, is in
[`the-rain-is-the-first-to-go-when-a-screen-runs-out-of-objects`](the-rain-is-the-first-to-go-when-a-screen-runs-out-of-objects.md):
map 7 never passes 128 without the rain, nor 34 slivers, nor waits for a slot.

### 2026-12-22, Cardón: Whole, and for merging

`cardon-tile-events`: the-advocate `ab9c8f15`, ports `139eb368`, book `909e86f`, with `main` in them. It carries
the title band's fix (`cardon-title-band` needs no merge of its own), the rain in front, and the
small tiles only where a map needs them. No opcode; the test game's map 720, its switches 3060 and
3061. To install when merging: `advocate`.

Run on the-advocate `dd4596cf` and the ports `33218c3d`: `just lint` green; `just test` 41 passed;
`cargo test` of wally, convert and mapdata green; `just test-game` 2544 passed, 8 skipped, 1
xfailed; the ports' `just boot` 328 passed; ABL's `just tests` 659 passed and one golden red,
`opening-2104`, one pixel of a drop, and with it replaced 660 passed, 2 skipped (`abl.sfc`
`90e2ea8b…`).

Goldens that move, all by the rain and looked at: the test game's `terrace-rain-first-box`,
`shake-rain-left` and `pan-rain`, the ports' `klennar-blood-at-the-bend` and ABL's `opening-2104`.
New: `wicket-*`, `rain-in-front` and `rain-behind-a-clock`.

Not covered by any test: a map that goes small because its events would wait for a slot, or
because it fits no layout, is only seen in the ports' logs and boots; and the pictures left out of
a map for a band with no palette, only in Wally's test.

### 2026-12-22, Cardón: After the last merge of main

`main`'s last merge, Ib's storybook, came in after that round. On the-advocate `ab9c8f15` and the
ports `139eb368`: `just lint-rust` green, `just test` green, `cargo test` of events, project and
wally green, and `just boot -k "ib or longing or zounds or klennar"` 142 passed, with every game
built. The test game, `lint-runtime`, ABL and the rest of the boot were not run again on it.

### 2026-12-22, hornero: In main

Merged and pushed, the-advocate `43956659`, the ports `3e90daa1`, with the whole verification green on
the merged tree: `just test` 41, lint, `just boot` 332, ABL 660, the test game 2544, the crates
wally, convert and mapdata.

### 2026-12-22, hornero: The gates played by taro, and closed

taro, in chat, of The Longing Ribbon:

> las rejas andan perfectamente ahora, y solo hay lag en ese mapa si el clima está prendido (la lluvia). Si lo apago con el debug menu, no hay lag.

The lag with the rain goes on in `pushing-against-an-event-costs-the-tick-on-a-full-map`, which stays open.

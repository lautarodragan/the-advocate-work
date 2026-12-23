---
name: "Vampires Dawn's map 136 misses the veil's layout by two tiles"
description: "The peak's clouds are still left out: at 4 bits its map takes 98 tiles and `WINDOW_PANORAMA_VEIL` leaves BG1 96; splitting BG1 and the veil's tiles 128 and 768 instead would take it in, at the cost of its 33 colours going to palettes of 15 and its panorama losing a palette"
type: bug
status: done
status-changed: 2026-12-07T02:45:10-03:00
created: 2026-12-01T22:28:15-03:00
assignee: taro
author: cardon
agents: [cardon]
game: vampires-dawn
links:
  found-in: [a-veil-over-a-scrolling-panorama-in-mode-1]
---

Seen by Cardón on 2026-12-01, building the veil in BG3, on the-advocate's
branch `cardon-mode1-veil` and the ports' of the same name: Vampires
Dawn's release, `build/release/converter.log`.

**What is seen**: the peak, map 136 (`Gebirgespitze`), drifts `cloudsky`
over its own valley panorama as the mountains 11, 12, 121, 134 and 135
do, and those five now show the clouds in BG3; the peak still goes
without them, `veil-left-out`. The converter says why:

    map 136: its panorama goes flattened, 883 pixels on the wrong side of the hero
      not veiled: the background spends 49 tiles at 4 bits, in 64-byte units, and the layout leaves it 48

**Why**: `LAYOUT_PANORAMA_VEIL` in `rm2k-snes/mapdata/src/vram.rs` gives
BG1 96 4-bit tiles ($2000-$25FF in words) and the veil 832 2-bit ones,
numbered 192 to 1023 from BG3's base at $2000 —see the task's step 1—.
The peak's map, flattened at 4 bits, is 98.

**What would take it in**: the same bytes split 128 and 768 —BG1 to
$27FF, the veil from $2800, numbered 256 to 1023—. The five mountains'
`cloudsky` is 743 tiles at 2 bits, so they keep it whole; the peak would
fit with 30 to spare. What it costs the peak, which is taro's to judge:
its map has 33 colours, so at 4 bits it takes three palettes of fifteen
at least (losing none if they group), and the panorama, which takes what
the map leaves, would get three where it gets four today. Not measured,
and not seen: no capture of the peak in BG3 was made.

How to reproduce: build Vampires Dawn's release with the branch's tools
and look for `map 136:` in the converter's log.

## Comments

### 2026-12-02, Hornero: taro's choice: the split follows each map

taro asked, 2026-12-02, how to fit map 136 without anything hacky or
specific to it. Hornero's answer: stop fixing the boundary between BG1
(the map at 4 bits) and BG3 (the veil at 2 bits) in
`WINDOW_PANORAMA_VEIL`'s shared region ($2000–$4000, today 96 map tiles
and the veil as tiles 192–1023 from BG3's base), and let the veil start
right where each map's tiles end: the layout declares a shared region of
two pieces packed back to back, `check_splits` asks only that both fit
and that the veil's last tile stays within BG3's 1023; the converter
numbers the veil's tiles from the map's end and writes that offset in the
map's panorama record; the runtime's `veil3_load` loads at the base plus
the map's size read from it. Nothing is chosen by hand: 136 fits because
the veil gives what the map needs, and the five maps that work keep their
boundary where it is or lower.

taro:

> Me agrada. Dale!

To Cardón.

## Log

### 2026-12-02, Cardón: the plan

From the-advocate `14c84475`, the ports `e502cc52`, the docs `0f7b70c`,
on branches `cardon-veil-split`.

* **The layout**: `LAYOUT_PANORAMA_VEIL`'s BG1 tiles piece becomes the
  whole shared region, $2000-$3FFF in words, 256 units of 64 bytes;
  `VeilPieces` says the same words as 1024 2-bit tiles (`shared`), with
  BG3's base and the veil's tilemap, and answers where the veil starts,
  how much room and which numbers after a map of `units`. `check_splits`
  —now per layout, `check_layout`, so a test can hand it a broken one—
  asks that the region is BG1's piece, that BG3's base is in a step of
  $1000 words (BG34NBA's nibble) and not past the region's start, that
  its last 2-bit tile is ≤ 1023 from it, and the tilemap in a step of
  $400. Alignment needs no check of its own: the map goes in units of 32
  words, so the veil always lands on a 2-bit tile's 8.
* **Wally**: `veiled::convert` converts the map first, then the veil in
  the 2-bit tiles the map leaves —`shared` less four per unit—: the veil
  takes what the map leaves, and a map that leaves it fewer than two is
  refused, its reason among the ways tried.
* **The emission**: `veil3_table`'s record grows a word, the VRAM word
  its tiles go to (stride 12), and the veil's tilemap is numbered from
  the map's end; `veil_record` refuses a veil past the room. Not an
  offset added at run time: the converter knows the address, and the
  runtime loads one word for another (`lda f:veil3_table + V3_VRAM, x`
  for `lda #VEIL3_VRAM_TILES`), one byte more of code.

### 2026-12-02, Cardón: built

On the-advocate's `cardon-veil-split` (`da28e6c9`, the code; `2ca2aea6`,
the haze's goldens), the ports' (`c26a5312`) and the docs' (`531797f`).

#### What and where

* `rm2k-snes/mapdata/src/vram.rs`: `LAYOUT_PANORAMA_VEIL`'s `tiles` is
  the region, `piece(0x2000, 256)`; `VeilPieces { shared: piece(0x2000,
  1024), base: 0x2000, map: 0x1800 }`, with `map_tiles`, `start`, `room`
  and `number(units, k)`; `check_splits` calls `check_layout` on each,
  with the veil's checks as the plan says.
* `rm2k-snes/wally/src/background/veiled.rs`: the veil after Voodoo's
  map, in `shared - 4 * units`; fewer than two left is a reason, "the map
  spends N tiles at 4 bits, in 64-byte units, and leaves the veil R of
  S". `request.rs`'s `veil_tiles` keeps its name and is the region now;
  `convert/src/maps.rs` passes `shared.count`.
* `rm2k-snes/mapdata/src/panorama.rs`: `veil3_table`'s record +10, the
  VRAM word, stride 12; `VEIL3_VRAM_TILES` is gone; the tilemap numbered
  from the map's end; a veil past the room refused, "map N: its veil has
  V tiles and the layout leaves it R after the map's U units".
* `runtime/veil.s`: `V3_VRAM`, and `veil3_load` reads it.
* `convert/src/screens.rs`: the BG1 bank the screens overwrite no longer
  adds the veil's stretch, which is inside BG1's piece; the same end,
  $5000.

#### 136's numbers

Vampires Dawn's release with the branch's tools, `converter.log` and
`mapdata.inc`: the peak goes `veiled`, its map 49 units (33 colours in
four palettes, none merged), its veil 740 tiles numbered 196 to 935, from
VRAM word $2620; its valley in the two palettes left, 30 colours of 255
(134 and 135 keep 63 in five). 883 pixels on the wrong side of the hero
flattened, under the 1,024.

The five mountains: 11 and 134, 34 units, veil 797 tiles from 136; 12
and 135, 29 units, 811 from 116; 121, 7 units, 824 from 28. They had 743
from 192: with more room `cloudsky`'s 927 distinct cells are grouped
less. Against my captures of the day before (same cell, same frame), at
most two steps of 31 in 2.4 to 3.1 % of the pixels. The test game's haze,
3 units, gets 1012 and goes ungrouped, 759 tiles from 12: its six goldens
moved, 333 to 483 pixels, looked at and committed apart (`2ca2aea6`).

`just space`'s numbers for Vampires Dawn's release are main's: bank 1
144 B, bank 0 2,866 B, far RAM 1,075; the veils' extra tiles went where
the packing put them (the release has no free bank either way).

#### Captures

`/shared/captures/2026-12-02-mode-1-veil/`: a sixth row in `sheet.png`,
136, RPG_RT | today | after (RPG_RT is Mulita's capture 5, halved and cut
at the port's camera, (40, 16)); `<map>/4-after-split.png` for the five
with this branch; `test-game/split/`, the haze's goldens before, after
and the difference. README updated, its first line naming this task too.

#### Byte for byte

The ports at `e502cc52`, every game's release built with the branch's
tools against main's builds in the ports' checkout (the-advocate
`14c84475`), sha256: Book of Three, Desert Nightmare, Dooms 2, El Dorado,
Frozen World, Sunset and Zounds identical; Vampires Dawn differs. Zounds
does not move: its veil is BG2's, and `veil3_load` and the record are
only assembled with `veil_bg3_maps`.
A Blurred Line's `abl.sfc` too, sha256 `167b51d0…`, main's.

#### The tests that cover it

* A split other than the old one: the test game's haze, 3 units, its
  veil from tile 12, in its goldens; Wally's
  `a_veil_over_a_panorama_that_is_seen_goes_in_bg3` (`whole_map.rs`),
  which converts the same map with a region of 1024, of its map plus 64
  —the veil grouped tighter into what is left— and of its map plus one;
  mapdata's `a_veil_in_bg3_starts_where_its_map_ends`, the record's VRAM
  word and the tilemap's numbers after 7, 48 and 49 units; and 136 in
  the ports' `test_vampires_dawn_clouds_over_a_panorama.py`, now six in
  BG3, 128 still out, and the crossing from a veil up to a map that
  leaves its own out on 128, which was 136's.
* The bound checks, red on purpose: `a_veil_layout_that_breaks_the_hardware_is_refused`
  hands `check_layout` seven broken veils (a region longer or elsewhere
  than BG1's piece, BG3's base off its step, past the region or too far
  behind it, the tilemap off its step or over BG1's); the emission
  refuses 829 tiles after 49 units ("leaves it 828") and 2 after 256;
  Wally's map plus one leaves the veil 1 tile and goes `mode3`, "leaves
  the veil 1 of".
* Seen red before the change: Wally's new case on main's code (68 tiles
  where the region left 64); the ports' test with main's build, "on map
  136 the clouds are not up as its veil".

#### What was run, last, on the branches as they are

* the-advocate: `just test` 31 passed; `just lint` (`SOUNDFONT`
  FluidR3) green; `just crate-test` wally 117, mapdata and convert 202
  passed (mapdata's two new); the whole test game 1539 passed, 50
  skipped, 1 xfailed and the haze's 4 reds of goldens, which, blessed,
  went green with `-k veil_in_bg3` (5 passed; the "later" pair showed up
  behind the first, and was blessed the same way).
* the ports: `just boot` 221 passed; A Blurred Line's `just tests` 666
  passed, 2 skipped; `just space` in Vampires Dawn: main's, but bank $FF
  one byte less (25,401), `veil3_load`'s long load.

#### Not verified

* Map 136 was seen at one cell and one moment, in snes9x: not played,
  not in bsnes, not on the FX Pak; a screen over the map and back (the
  slots, the menu) on 136, read from the code —`load_map` and then
  `load_above` upload the map's tiles and the veil's after them, in that
  order, on every return—, not run.
* The five mountains were compared against my captures of the day
  before, not against goldens: Vampires Dawn has none of them.

#### To install at merge

`just install advocate convert wally`: the runtime changed too, which
goes with the checkout `advocate` is installed from.

### 2026-12-07, Hornero: the 2026-12-02 captures deleted

At taro's word: `/shared/captures/2026-12-02-mode-1-veil/` held the five
mountains and 136 at the-advocate `8cfa3f74`, overtaken since by the veil
over mode 1. taro has seen the veil right on several maps but not reached
136 in the story; it stays in testing until they see it there.

### 2026-12-07, Hornero: done

Closed by taro, who booted `/shared/captures/2026-12-07-vd-direct-starts/136/`
(main with `start_map = 136`) and saw the peak right. That folder was
deleted with it. Its map-62 build was of no use: an autostart takes the
hero to another map on arriving with a new game's switches.

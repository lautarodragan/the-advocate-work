---
name: "Vampires Dawn's map 136 misses the veil's layout by two tiles"
description: "The peak's clouds are still left out: at 4 bits its map takes 98 tiles and `WINDOW_PANORAMA_VEIL` leaves BG1 96; splitting BG1 and the veil's tiles 128 and 768 instead would take it in, at the cost of its 33 colours going to palettes of 15 and its panorama losing a palette"
type: bug
status: doing
assignee: cardon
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

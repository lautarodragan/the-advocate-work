---
name: "A painted map keeps its first painting"
description: "Sunset Over Imdahl's door that opens (26, 36) and its grass field (34) swap their painting with ChangePBG; a painted map carries only its first"
type: feature
status: testing
status-changed: 2026-12-18T00:15:00-03:00
created: 2026-10-19T04:28:37-03:00
author: aguara
agents: [Aguará]
assignee: taro
links:
  found-in: [what-is-missing-from-the-panoramas]
  found: [desert-nightmare-the-dream-keeps-its-first-light]
---

Seen by Aguará on 2026-10-19, carrying the pictures a map's `ChangePBG`s
name —[`what-is-missing-from-the-panoramas`](what-is-missing-from-the-panoramas.md)—,
with the-advocate's branch `aguara-panorama-change` (from `54ec3daf`).

Sunset Over Imdahl's maps 26 and 36 swap their painting for the same one
with the door open or shut (`PasswaySpringDoorOpen`, `PasswaySummer`), and
map 34 between `GrassField`, `GrassField2` and `GrassField3`. Those maps
go **painted** —the whole map a picture in BG1, a tile per cell, uploaded
as the camera moves: see "A painted map keeps only what the screen shows"
in the book's VRAM page—, and the other pictures travel only with a
panorama on a layer of its own, so they keep the first: the converter log
says "its panorama goes painted, which has no layer of its own to swap",
and the eight `ChangePBG`s stay as `panorama-not-changed`.

What it would take: a painted map's `paint_table` record per painting
—each painting is a whole map's worth of cells, 1,200 tiles for a 320x240
one— and swapping the record and refilling the visible slots, which is
what `paint_load` and the column streaming do on a load.

To see it: on map 26, the door that opens in RM2k stays shut.

## Defined

On 2026-10-20, by Tijereta.

Checked against Sunset Over Imdahl's release build of the ports
`68bf55b` (the-advocate `8f290c39`): still so —its `converter.log` says
"its panorama goes painted, which has no layer of its own to swap" for
maps 26, 34 and 36—. On map 26 it is a door that opens in RM2k and stays
shut on the console, which a player reads as the story's state. **Done**:
a painted map carries a `paint_table` record per painting its
`ChangePBG`s name, and a swap changes the record and refills the visible
slots as `paint_load` and the column streaming do on a load; those three
maps no longer list `panorama-not-changed`, and a case on map 26 shows
the door open, with its golden. **First step**: what one more painting
costs in ROM and in the paint table for each of the three maps, and
whether the refill fits in a frame or needs the screen off, as
`pano_image` does.

## Log

### 2026-12-17, Hornero: Queued by taro, and taken

Checked in the converter.log of today's release builds: Sunset Over Imdahl's 26, 34 and 36 as told, and Desert Nightmare's 34 and 82 too, which go painted today and are no longer the other task's.

### 2026-12-17, Aguará: the first step: what a painting costs

Measured with the converter and the runtime of the branch `aguara-paintings`
(from the-advocate `ab6edc01`), as a first version was the shortest way to
measure it. **Nothing to stop for: no black, no bank short, no change of how
painted maps are laid out.**

**The swap changes tiles and nothing else.** Wally converts a map's paintings
together: the same seven palettes, and each cell in the same palette in all of
them. So no colour memory and no tilemap changes on a swap, and the screen is
right at every step of it, part one painting and part the other.

| map | paintings | cells that differ | what the others cost in ROM | colours kept, before and with them |
|---|---|---|---|---|
| Sunset 26 | 2 | 70 of 1,200 | 4,288 B | 82, 85 of 520 |
| Sunset 34 | 3 | 1,369 of 1,680 | 37,568 and 35,264 B | 86, 88 of 892 |
| Sunset 36 | 2 | 54 of 1,200 | 3,584 B | 88, 85 of 529 |
| Desert Nightmare 34 | 2 | 52 of 1,200 | 2,976 B | 41, 41 of 57 |
| Desert Nightmare 82 | 2 | 12 of 1,200 | 2,752 B | 65, 63 of 159 |

What each brings is its cells the ones before do not have, 32 bytes each, and
a word a cell. In the paint table, a record of 24 bytes a painting —18 on a
cartridge whose maps do not swap, which stays as it was— and six bytes for
each stretch of a column that differs.

**The refill**: the whole screen is 990 slots, 31 KB, five vblanks of nothing
else, so it is not done at once. `paint_swap` changes the record, and
`paint_refresh`, from each frame's tick, sends the stretches that differ and
are in view, in what the columns and rows coming in leave of four poses' worth
of vblank. Measured on both cores: the door of 26, two frames; the field of
34, where up to 838 visible cells change, 15 frames from left to right, and
no tick lost in either. bsnes with the display audit counts no VRAM access
out of the vblank in 400 ticks walking on 34, with 22 swaps.

**Map 34 swaps every 18 frames for as long as one is there**: it is the
grass moving in the wind. A swap that stopped the game or went black, as the
panoramas with a layer of their own do, would have made it unplayable; the 15
frames fit, and the grass changes as a gust that crosses the screen.

### 2026-12-18, Aguará: done, and what was run

**The swap skips what does not change between its two paintings.** The list
of stretches is one for all of a map's paintings; with three of them, a door
that only one opens waited behind the third's whole screen. So each stretch
says which paintings have the same cells there, and one that is the same in
the painting before and the new one costs a look and no upload. A swap that
comes over another one still going up sends them all.

**Kept through**: the menu, a battle, a saved game —`PANO_IMG`, which it
already carried—, a scroll, a tint and a pan in the same page, a teleport on
the next command (the map comes back with its own), and a swap behind the
black, which goes up whole before the screen comes back. The columns and rows
that come in while a swap is going up are the new painting's.

**The colours**: the passage against the original, mean error per channel of
255: 3.73 before, 3.76 now.

**What it costs in time**: no tick lost walking on 34. In its fight, with
battle animations over the grass, 3 ticks of 420 took two frames, on the
frames where the fight's pages start something; 0 with the still grass. Not
chased. bsnes with the display audit, on both: no access refused.

**`just space`**, free banks before and after: Sunset 35 and 32; Desert
Nightmare 27 and 27, and its tightest bank, `$C0`, from 102 to 64 bytes: the
code `pano.s` gained. The other games' ROMs are the ones of `main` byte for
byte but for the id (`advocate compare`), LISA's aside, which `main` changed.

**Tests**: the test game's `test_mural.py`, maps 230 and 231, on both cores,
seen red with the runtime's swap taken out; Wally's `swapped_panoramas.rs`;
the ports' `test_painted_swaps.py`. On the tree with `main` merged: `just
test`, 38; `rust-test`, 1,460; `just lint`; the test game, 2,011 passed, 7
skipped, 1 xfailed; the ports' `just build` and `just boot`, 288; ABL's `just
tests`, 660 passed, 2 skipped. After it, one commit: a borrow clippy asked to
drop, with `just lint` and Wally's tests again.

Desert Nightmare's 82 was looked at by hand, on snes9x: `Apartment2` and then
its own behind the black, every slot in view the right one. Sunset's 36 was
only looked at with a capture before and after.

Captures beside the original under EasyRPG:
`/shared/captures/2026-12-17-painted-swaps/`. Found and not fixed:
[`desert-nightmare-the-dream-keeps-its-first-light`](desert-nightmare-the-dream-keeps-its-first-light.md).

**To install when merging**: `advocate`. Branches `aguara-paintings` in
the-advocate, the ports and the docs.

### 2026-12-18, Hornero: Merged and verified

Merged into main and pushed: the-advocate 79600fe2, ports 389345e7, docs a64509e6. The merged trees are Aguará's branches', so the runs of the report hold. The goldens and the captures looked at by Hornero beside the original: the door, the grass and the tutorial are the original's.

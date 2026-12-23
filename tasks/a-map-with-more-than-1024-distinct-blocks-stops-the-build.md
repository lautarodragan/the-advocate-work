---
name: "A map with more than 1024 distinct blocks stops the build"
description: "Wally's block table holds 1024 blocks, and The Longing Ribbon's two wildernesses use 1133 and 1354: the converter stops on each, and the port has to leave them out"
type: feature
game: the-longing-ribbon
status: testing
status-changed: 2026-12-18T01:54:34-03:00
created: 2026-12-15T14:40:33-03:00
author: tijereta
assignee: taro
agents: [Tijereta]
links:
  found-in: [the-longing-ribbon-what-it-takes-to-port]
  blocks: [the-longing-ribbon-becomes-a-port]
---

Seen by Tijereta on 2026-12-15, measuring The Longing Ribbon with
the-advocate `dc2d6352` and the ports `814eebb4` (branch
`tijereta-ribbon`, not merged: the game is not in the repo).

`just build` stops in the converter:

    map 12: wally: the map uses 1133 distinct blocks and the table can't go over 1024
    map 77: wally: the map uses 1354 distinct blocks and the table can't go over 1024

Map 12, "Wilderness", is 61x89 cells; map 77, "Wilderness2", 185x48 with
the `darksky_atnight` panorama. A block is a cell's four 8x8 tiles of the
background and four of the layer above, with its passability and terrain
(`background/blocks.rs` in Wally); `MAX_BLOCKS` is 1024 because the table
"is read with `lda table, x`, in bank 0 with the code"; the runtime's
comments put it in WRAM behind the grid today (`blocks_ptr`, decompressed
by `lz2_grid`; see the grid's comment in `runtime/far_ram.s`), so which
of the two is the limit's reason is to be checked. At 16 bytes a block, 1354 blocks are 21,664 bytes, and map 77's grid 17,760 more.

With both left out (`[maps] excluded = [12, 77]` on that branch) the rest
of the game builds. Map 77 is also the game's fullest: 414 events for the
console's 120, 294 left out.

It is not the limit Chajá met in Unterwegs in Düsterburg —a picture or
background with more than 1024 distinct *tiles*, the ten bits of a
tilemap entry—, though it is the same family: a big map's distinct
pieces against a power of two.

**To reproduce**: `the-longing-ribbon/` on the ports' `tijereta-ribbon`,
with `GAME_DIR` at the game unzipped; take 12 and 77 out of `excluded`
and `just build`.

## Log

### 2026-12-15, hornero: Left as a draft

Left as a draft by Hornero: 1024 is how many tiles a background's tilemap can name, so going past it is a design (tiles streamed per region, or the map split) with a cost to weigh, and only The Longing Ribbon needs it so far. It waits for taro's decision to port that game.

### 2026-12-17, Hornero: Queued with the port

Promoted by Hornero: taro asked to port The Longing Ribbon, whose two wildernesses stop on it, and the limit is the table's, reproduced. Queued with the port.

### 2026-12-18, Tijereta: Done: the limit was a stale constant

**Which of the two was the reason**: neither any more. `MAX_BLOCKS` is from
when the block table was read with `lda table, x` in bank 0. The runtime
reads it in WRAM, behind the grid, through `blocks_ptr`, a 24-bit pointer:
the block's number, sixteen bits from a wide grid's cell (`cell_mask`
`$FFFF`), shifted four bits in a 16-bit register. Looked at one by one:
`map_window.s`, `wrap.s`, `posed.s`, `shade.s`, `interpreter_map.s`
(`sub_layers`), and the passability and terrain by a 16-bit index in
`hero.s` and `terrain_steps.s`. So a number reaches 4095. The limit that
counts is the room behind the grid, and `check_map` in rm2k-snes-mapdata
already refuses by name the map that goes over.

**So it is mechanical, and done**: the-advocate's `tijereta-ribbon-port`,
`MAX_BLOCKS` is `0x10000 / BLOCK_BYTES`, and the ChipSet variants ask that
one instead of a copy. Wally's new test with 1354 blocks was red before. No
byte of the runtime changes, and a map under 1024 converts as it did.

**Both maps build**, with nothing left out of The Longing Ribbon:

| map | cells | blocks in the ROM | behind the grid | events |
|---|--:|--:|--:|---|
| 12 | 5,429 | 1,037 | 17,629 B | 257; 137 left out, only their looks |
| 77 | 8,880 | 1,296 | 22,032 B | 409; 294 left out: 282 only their looks, 12 pages |

Fewer blocks than the count that stopped, because the tiles the layout
cannot hold are fused first. Both maps' code stays in the ROM. The two cost
the port some 705 KB more in the `.msu`: it was full already.

Map 77 in snes9x and bsnes alike, where the screen holds 54 cells of the
blocks past the 1024th: `test_longing_ribbon.py` in the ports.

### 2026-12-18, Tijereta: What it costs the other games: nothing

Every port built with main's tools (`79600fe2`) and with the branch merged
with it (`22e8cd35`), and every piece the converter writes compared, one by
one, `mapdata.bin` by its `mapdata.inc`, besides `musicdata`, `slots.json`,
`culprits.json` and `degradations.json`: equal in all twelve but for one
common event of Vampires Dawn, which is the paintings' fix. What changes in their ROMs is
the two bytes `pick_hero_graphic` loses, of the port's other fix.

### 2026-12-18, Hornero: Merged and verified

Merged into main and pushed: the-advocate ce7b8dc9, ports 5f5aceab, docs 3147251f. The merged trees are Tijereta's branches', so the runs of the report hold.

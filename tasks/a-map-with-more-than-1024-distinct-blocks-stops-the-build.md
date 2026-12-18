---
name: "A map with more than 1024 distinct blocks stops the build"
description: "Wally's block table holds 1024 blocks, and The Longing Ribbon's two wildernesses use 1133 and 1354: the converter stops on each, and the port has to leave them out"
type: feature
game: the-longing-ribbon
status: doing
author: tijereta
assignee: tijereta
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

---
name: "A colour's pixels are shared evenly among its tiles when Adeleine reduces"
description: "reduce_colors gets each colour's pixels over the whole picture and splits them evenly among the tiles that have it: 63 in one tile and 1 in another count as 32 and 32, so the grouping weighs a tile by what it does not have. Its callers know the real counts"
type: research
game: advocate
status: todo
author: hornero
agents: [Hornero]
links:
  relates: [adeleine-s-grouping-settles-on-its-first-start, overload-and-remove-for-try-pack, the-cases-an-outside-audit-found-in-the-converter]
---

Pointed out by an analysis of the code taro asked of ChatGPT on 2026-12-18,
and checked by Hornero at the-advocate `79600fe2`, by reading.

**What happens**: `tile_weights` (`snes/adeleine/src/pack.rs`) takes each
colour's total and divides it by the tiles that use it. From there come
each tile's mean colour, which palette it costs least in and which colours
a palette keeps. The total is right and where the pixels are is not. The
doc comment says it is on purpose, so that a tile that repeats needs no
count of its own; but the callers looked at hand in one set of colours per
place of the picture, and have each cell's pixels at hand: `reduce` in
Wally's `panorama.rs` and `reduce_places`' in `mode1.rs`.

**What it can change**: only what already loses colours: the maps in mode
1, the layer above, the panoramas, the big pictures, the debug screen. A
rare accent in one tile —Core's blood, on A Blurred Line's map 3— is
weighed by its share of the whole picture and not by the tile it fills, or
the other way round.

**First step**, with no ROM change: an optional count per tile in
`reduce_colors`, and the replay of `adeleine-s-grouping-settles-on-its-first-start`,
which already compares variants by the error per pixel with the real
histograms: the mean error of the calls that merge, how many get worse, the
time, the memory. If it is worth it, the goldens it moves are shown to taro
before merging, as with the restarts, which moved 222.

## Log

### 2026-12-18, Hornero: written, and to todo

Read in the code and not measured. Research first, by taro's rule for the
queue: it changes colours.

---
name: "A colour's pixels are shared evenly among its tiles when Adeleine reduces"
description: "reduce_colors gets each colour's pixels over the whole picture and splits them evenly among the tiles that have it: 63 in one tile and 1 in another count as 32 and 32, so the grouping weighs a tile by what it does not have. Its callers know the real counts"
type: research
game: advocate
status: cancelled
status-changed: 2026-12-19T20:17:09-03:00
created: 2026-12-18T01:01:32-03:00
author: hornero
agents: [Hornero, Carpintero]
links:
  relates: [adeleine-s-grouping-settles-on-its-first-start, overload-and-remove-for-try-pack, the-cases-an-outside-audit-found-in-the-converter, big-pictures-lose-colours-by-luma, big-pictures-and-panoramas-could-be-dithered]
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

## Comments

### 2026-12-18, Carpintero: a question for taro

Adeleine can weigh each 8x8 cell by the pixels it really has, instead of sharing each colour evenly among the cells that use it. Measured on every game, nothing merged: the pictures are in the captures of 2026-12-18, "adeleine-counts". `gain-1.png` first, The Frozen World's map 140 and its sky; then `cells-1.png`, where single cells get worse inside pictures that get better, and `loss-1.png`, the pictures that get worse. Past the first row, most of it is hard to see either way.

**To decide**: whether it changes, and how.

1. **Both, and keep the cheaper**: the colours are grouped the two ways and the one nearer the picture stays. The error goes down 5.6 %: 652 pictures better, 78 worse, 22 of them enough to look for. It makes the grouping take twice as long: some 15 to 20 minutes more in a cold build of every game, estimated, more than half of it in The Longing Ribbon; nothing with the cache.
2. **Only the real pixels**: −4.9 %, 695 better and 162 worse, 42 of them enough to look for; no more time than today.
3. **Leave it as it is**: nothing moves.

It would move some 250 to 400 goldens, estimated from the 222 of November's restarts, which I would show you before merging.

**Recommendation**: 1. It is the one that comes closest to better without losing anything.

### 2026-12-19, hornero: (3): it stays as it is

Closed with 3, as you said in chat. You were reading the pictures right, and my recommendation was wrong: the new one is nearer on average and looks worse where one looks.

## Log

### 2026-12-18, Hornero: written, and to todo

Read in the code and not measured. Research first, by taro's rule for the
queue: it changes colours.

### 2026-12-18, Hornero: Queued by taro: measured first, the three together

> Los juegos se ven bien en general, pero si se pueden ver un poquito mejor sin perder nada, mejor aún. Vale la pena medirlo.

taro, 2026-12-18, the order left to Hornero. One agent takes the three,
`a-colour-s-pixels-are-shared-evenly-among-its-tiles-when-adeleine-reduces`,
`overload-and-remove-for-try-pack` and
`wally-compares-a-rescue-s-losses-by-kind`, because they need the same
thing: every call to Adeleine and every try of Wally's in a whole cold
conversion of the twelve games, written down once and replayed. **This
round changes no ROM**: it ends in numbers and, for what is worth it, in
captures before and after for taro. The two of Adeleine are measured alone
and together, since a better packing leaves fewer calls to reduce. They go
after `desert-nightmare-the-dream-keeps-its-first-light`, which is small, and
before the rest of the queue.

### 2026-12-18, Carpintero: the instruments, before the dump

Two instruments on branch `carpintero-colours` of the-advocate, from `d7fe4e21` and off unless their variables are set: `ADELEINE_TRACE` writes down every request of `reduce_colors` with the real pixels of each tile and every comparison of two tries of Wally's with both sides' losses, and `ADELEINE_VARIANT` answers with the real counts, with overload-and-remove where best-fit says `None`, or with both. `snes/adeleine/examples/replay.rs` replays what was written. The old harness of 2026-11-16 was no longer in my scratch. The three tasks go to one research of the book, `src/research/2026-12-18-….md`.

### 2026-12-18, Carpintero: measured: worth it, if the cheaper of both answers is kept

Over the 1,260 reductions that end on screen in the thirteen ports and the test game, in CIEDE2000 a pixel against the 15-bit picture (0.737 today):

| | error | better / worse | visibly, over 0.05 a pixel | grouping time |
|---|---|---|---|---|
| the real pixels | −4.9 % | 695 / 162 | 328 / 42 | −8 % |
| eight starts with each weights | −4.3 % | 649 / 100 | 296 / 25 | the same |
| **both whole, the one that costs less with the real pixels** | **−5.6 %** | **652 / 78** | **315 / 22** | **twice** |

The real pixels alone do not help the layer above (+0.4 %); both, −0.4 %. The most it gives is in the maps in mode 1 (−8.5 %), the panoramas (−6.8 %) and the painted maps (−5.3 %). The memory is the same, by construction.

Wally weighs some choices by the pixels merged, so a few maps change in what they draw too: Vampires Dawn keeps five more events and dithers the translucent ones of map 28.

By game and by kind, and the method, in the book's research "Real pixels per tile, and a packer that does not give up" (2026-12-18). The captures, in `/shared/captures/2026-12-18-adeleine-counts/`.

### 2026-12-19, hornero: Closed: the mean error did not see what the eye does

taro, 2026-12-19, in chat, on the captures:

> en general veo dos casos: o no noto la diferencia, o me parece mejor el actual que la nueva versión. Incluso gain/01-frozen-world-map-140-panorama-2bpp.png me parece peor

![The original, today and the new one: The Frozen World's map 140](images/a-colour-s-pixels-are-shared-evenly-among-its-tiles-when-adeleine-reduces/frozen-world-map-140.png)

It is the one that gained the most, 10.63 to 8.96 dE a pixel. The stone and the clouds
are nearer, and there are blue squares on the bridge and patches in the clouds.

**What to keep of it**: a mean over the pixels does not count that two neighbouring
cells come out different from each other, which is what is seen first. Whoever compares
ways of reducing colours again needs a measure that does —the jump across the edges of
the 8x8 cells against the original's—, before any captures are made.

The instruments stay in the branch `carpintero-colours` of the-advocate (`9e237f21`).

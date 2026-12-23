---
name: "Overload-and-remove for try_pack"
description: "try_pack is best-fit decreasing; overload-and-remove, the pagination heuristic SuperFamiconv and rgbgfx use, finds packings best-fit misses. Measure how many layers fall into reduce_colors only because of that, and adopt it if any do"
type: feature
status: done
status-changed: 2026-12-20T22:43:26-03:00
created: 2026-11-09T23:40:12-03:00
author: hornero
agents: [Carpintero]
assignee: taro
links:
  relates: [superfamiconv-as-an-oracle-for-palette-packing, try-pack-picks-the-smallest-group, try-pack-tie-break, a-colour-s-pixels-are-shared-evenly-among-its-tiles-when-adeleine-reduces]
---

# What

Measure whether `try_pack`, in `snes/adeleine/src/pack.rs` in the-advocate,
answers `None` for tiles that do fit in the palettes it is given, and if it
does, replace its best-fit decreasing with **overload-and-remove**.

Every such `None` sends the caller to `reduce_colors`, which merges colours:
a lossy step taken where a lossless answer existed. That is what makes it
worth measuring: the gain, if there is one, changes no pixel that had to
change.

# Why this algorithm

Packing tiles into palettes is the *pagination* problem —bin packing where
items that share colours share space—, and overload-and-remove is the
heuristic of Grange, Kacem and Martin, "Algorithms for the Pagination
Problem, a Bin Packing with Overlapping Items" (<https://arxiv.org/abs/1605.00558>).
It places a tile in the page where it takes the least *relative* space,
lets the page go over capacity, and then removes from it the tiles that fit
worst, which go back to the queue and are forbidden from that page. Best-fit
never undoes a placement, so an early tile can close a packing a later one
needed.

It is not new to tile converters: SuperFamiconv uses it since its Rust
rewrite (`src/binpack/overload_and_remove.rs`, MIT, read at
<https://github.com/Optiroc/SuperFamiconv> `56652220`), citing ISSOtm's
`pagination-rs`, and rgbgfx, RGBDS's converter, uses it too. SuperFamiconv
keeps first-fit decreasing next to it (`first_fit_decreasing.rs`), which is
a ready comparison.

Found on 2026-11-09, while looking at whether SuperFamiconv fits the
toolchain. It does not fit as a tool —it decides colours inside its
conversion, which is what Voodoo was designed not to do, and its `-Q`
invents colours and dithers—, but this algorithm is the part worth taking.

# How

1. **Measure first, with no ROM change.** Run both packers over every
   `try_pack` call of a `NO_CACHE=1 just cartridges` of every port —the
   layer above, mode 1, panoramas, the pictures, the debug screen— and count
   the calls where best-fit says `None` and overload-and-remove fits. Also
   the calls where both fit but with fewer palettes, which on the layer
   above frees palettes the background split does not use today. If the
   first count is zero in every game, the task closes with the number and
   nothing changes.
2. **Determinism is a requirement, not a detail**: what came out of
   [`try-pack-tie-break`](try-pack-tie-break.md). Overload-and-remove has to
   order equal-sized tiles by their colours, as `try_pack` does today, with
   no seed and no shuffle: the answer depends on which tiles there are,
   never on the order they were handed in.
3. **If `try_pack` already fits, the answer must stay the same where
   possible**: `reduce_colors` documents that it returns exactly
   `try_pack`'s palettes when they fit, and the layer above's tilemaps move
   with any change in palette assignment. Expect goldens to move with no
   pixel different, as in `3a8e381f`; the ones with different pixels are
   the maps that stopped merging, and those are what taro looks at.
4. The sprite split, `drawable_npcs` in `rm2k-snes/wally/src/sprites/split.rs`,
   is the same problem with priorities —leaders, weights—, and is **out of
   scope** here: it packs whole graphics in an order the game decides, not
   tiles. Noted only so that whoever measures does not take it for
   forgotten.

## Log

### 2026-11-22, Hurón: measured from outside, with SuperFamiconv

From [`superfamiconv-as-an-oracle-for-palette-packing`](superfamiconv-as-an-oracle-for-palette-packing.md).
Its test, `tests/superfamiconv.rs` in `snes/adeleine/` (the-advocate),
builds pictures from seeds. Over 500 of them with no limit on palettes,
SuperFamiconv needs fewer palettes than `try_pack` in 361 pictures, the
same in 133 and more in 6. Most of that is not best fit against
overload-and-remove. `try_pack` puts each tile in the group whose union
ends smallest, not in the one that grows least, as its comment says:
[`try-pack-picks-the-smallest-group`](try-pack-picks-the-smallest-group.md).
A copy that minimises growth still loses to SuperFamiconv in 90 of the 500
and wins in 46. Those 90 are what this task would gain on these pictures,
and they are the second group in the test's `KNOWN`. Step 1 should measure
both changes separately on the real layers.

The smallest of those cut down from seed 1: nine tiles and 30 colours,
numbered in colour order. `try_pack` needs 4 palettes and so does the copy
that minimises growth. SuperFamiconv needs 3:

    [7, 8, 9, 10, 17, 23]  [5, 9, 11, 12, 14, 16, 18, 21, 27]
    [1, 8, 10, 15, 19, 22, 24, 28]  [4, 7, 8, 10, 17, 23, 25]
    [8, 10, 15, 24, 26, 28]  [4, 7, 10, 17, 18]  [0, 20, 29]
    [3, 4, 8, 15, 24, 28]  [0, 2, 6, 12, 13, 21, 22, 25, 29]

SuperFamiconv's three palettes:

    [4, 5, 7, 8, 9, 10, 11, 12, 14, 16, 17, 18, 21, 23, 27]
    [0, 2, 4, 6, 7, 8, 10, 12, 13, 17, 21, 22, 23, 25, 29]
    [0, 1, 3, 4, 8, 10, 15, 19, 20, 22, 24, 26, 28, 29]

### 2026-11-22, Hurón: growth first leaves one case for this task

[`try-pack-picks-the-smallest-group`](try-pack-picks-the-smallest-group.md)
made `try_pack` put each tile in the group that grows the least. Over the
500 pictures of the oracle that needs one more palette than before in a
single one, seed 198 (11 against 10): an early placement that best fit
never undoes. Cut down, the 17 tiles are in that task's log, 6 palettes
with the old key and 7 with the new one. Whatever replaces best fit here
should fit them in 6 or fewer. The `KNOWN` seeds of this task's reason
are the same ten after the change.

The same shows in the games, in the layer above the hero of three maps,
measured with each `release`'s `converter.log`: Vampires Dawn 378 merged
nothing and now merges 1 colour, Vampires Dawn 391 merged nothing and now
merges 2, and Frozen World 62 takes 4 palettes instead of 3 with nothing
merged either way. They are the real cases for this task's step 1: with
the old key they fitted, so a packer that can undo a placement should
too.

### 2026-12-18, Hornero: A case of four tiles

From the analysis taro asked of ChatGPT (`the-cases-an-outside-audit-found-in-the-converter`),
and run by Hornero against `79600fe2`: two palettes of four and the tiles
{A,B}, {A,C}, {D,E}, {C,F,G} fit exactly, as {A,B,D,E} and {A,C,F,G}, and
`try_pack` answers `None`. The same with eleven colours common to the four
and palettes of fifteen. It depends on how the colours sort: of the 5,040
ways to give the seven letters seven colours, 1,008 fail. Smaller than the
nine tiles of `KNOWN`, so it is the one for the regression test; how often
it happens in the games is still step 1. `wally-compares-a-rescue-s-losses-by-kind`
asks for the same whole conversion: one run serves both.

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

### 2026-12-18, Carpintero: step 1: eleven calls of 4,700, and an exact search finds them all

Every call of one cold conversion of the thirteen ports and the test game, replayed. Best-fit says `None` 2,126 times. In 1,522 a single cell has more colours than a palette, and in 496 more there are more colours than entries: no packer helps those. **Of all 2,126, a packing exists in 11.** Overload-and-remove finds 9 of them —it misses A Blurred Line's map 6, twice—; an exact search finds the 11 and proves there is none for the rest.

| map | layer | palettes | pixels moved today |
|---|---|---|---|
| A Blurred Line 6 | map, mode 1 | 5 | 147, in each of its three drawings |
| The Frozen World 32, 46, 58 | above | 2 | 6, 12, 18 |
| Vampires Dawn 84 | above | 3 | 16 |
| LISA the First 32 | map, mode 1 | 5 | 996, in a try thrown away |
| Vampires Dawn 378, 391 | above | 3 | 0: `reduce_colors` lands on the packing |

Where best-fit fits, 2,574 calls, overload-and-remove takes fewer palettes in 19 and the exact search in 28; never more.

**The exact search is cheap here**: places the cell with fewest palettes left to go to, cut when the colours still without a palette do not fit in what is free. 2,505 steps and 11 ms the worst call; overload-and-remove, 4 ms. So what this task should adopt is the search, with a limit of steps, behind best-fit, and not overload-and-remove.

### 2026-12-18, Carpintero: what to do: the exact search, behind best-fit

On screen it is five maps and 199 pixels that go back to the original's colour: A Blurred Line 6, The Frozen World 32, 46 and 58, Vampires Dawn 84. Built with overload-and-remove behind best-fit, those of The Frozen World and Vampires Dawn change and no other picture of any game does. Small, but it loses nothing and there is nothing to choose, so it meets the four conditions to go to `todo` without asking: Hornero's to say.

**What to do**: `search` in `snes/adeleine/src/overload.rs`, on the branch `carpintero-colours` of the-advocate, some 130 lines with its tests on the four tiles of this task and the nine of `KNOWN`, called in `reduce_colors` where `try_pack` answers `None`, with a limit of 100,000 steps. Without `overload_and_remove`, which it makes unnecessary. `try_pack` stays as it is. Moving the few goldens of those five maps, if any shows the pixels. `packing.png`, in `/shared/captures/2026-12-18-adeleine-counts/`, shows the places. With the real pixels it adds nothing to the error: each can go alone.

The fewer palettes it finds where best-fit fits, 28 requests, go to nobody today.

### 2026-12-18, Hornero: Promoted, and queued: the exact search

Promoted by Hornero: measured and lossless, with nothing to choose. The
exact search answers where best-fit says `None`, and stays `None` where it
proves there is no packing: 11 requests of 2,126, five maps, 199 pixels that
get their own colour back. Hardly seen, and it costs milliseconds. It starts
from `overload.rs` on the branch `carpintero-colours` (`9e237f21`), without
the instrumentation, and brings the comment on `losses` in Wally's `map.rs`
from `f9f0bfe7`, which also touches the replay example: only the comment.

### 2026-12-18, Hornero: Taken

By Carpintero, who measured it and has the search written.

### 2026-12-18, Carpintero: the search in, its tests green

On `carpintero-packer` of the-advocate, from `1cdec818`. `search` in `snes/adeleine/src/search.rs`, asked by `try_pack` only when best-fit answers `None`, with 100,000 steps. The tests were seen red with `try_pack` on best-fit alone. Seeds 84 and 104 left `KNOWN`; the other eight stay, since best-fit fits them in the limit with a palette more and the search is not asked. A new test asks `try_pack` for as many palettes as SuperFamiconv needed, and it fits every seed, those eight too, also over 500.

Next: every cartridge built with the tools of before and of after, compared.

### 2026-12-18, Carpintero: five maps lose no colour; nothing else changes

All thirteen games and the test game, built from no stage in the cache with the tools of before and of after, and `advocate compare` on each: eleven equal, and A Blurred Line, The Frozen World and Vampires Dawn different, in the maps expected.

| map | colours merged, before and after | pixels of the picture | what else |
|---|---|---|---|
| A Blurred Line 6 | 7 to 0 | 147, in the map and in its two other water frames | the event that did not fit in the background goes into it: a character, a slot and 64 tiles less |
| The Frozen World 32, 46, 58 | 1 to 0 | 6, 12, 18 | 3, 3 and 4 more colours no longer merged, below |
| Vampires Dawn 84 | 3 to 0 | 16 | |
| Vampires Dawn 378, 391 | 0 | 0 | other palettes, the same picture |

**Not foreseen this morning**: on the three maps of The Frozen World the converter then merged 3 or 4 colours more to leave room for the letters of a message without its background (`layer_text.rs`). With other palettes those merges would take a tint away, so it does not do them. On screen that gives back more than the packing does, 52 to 126 pixels a screen instead of 6 to 18, on the palms' trunks. In exchange, a message without its background there would be drawn with nothing of the layer above behind its letters. By the game's data none is: the two `MessageOptions` of each map ask for the background, as read in `data/maps/`, not played. A message shown there before the map's own `MessageOptions` with the option left on by another map would be the case.

`/shared/captures/2026-12-18-the-exact-packer/` has the five maps in the emulator, before, after and what changed, and a contact sheet.

**Run**, with the tools of the branch: `just lint` and `just test`, green; `crate-test` of `adeleine` and `wally`, green; `just boot`, 302 passed. A Blurred Line's `just tests`: 659 passed, 2 skipped and 1 red, `test_patches.py`, which asked for the written decisions of map 6; with them committed that file passes, and the whole suite was not run again. **No golden moved**, so no test looks at those pixels. `just test-game` was not run: its cartridge is equal. After merging main, which brought no change, only the patches' and the crates' tests were run.

**The time**: between 8 and 1,170 s a game before and 8 and 1,028 after. Not a fair comparison, since the first round also had the songs' measurements and ca65 to do and a busier machine; nothing says the search costs anything that shows.

When merging, `just install advocate`.

### 2026-12-18, hornero: Merged

In main: the-advocate `bcf3e762`, ports `ddc61b14`, docs `c205913`. The
whole verification runs on the merged tree.

The case left open in The Frozen World, a message without its frame on maps
32, 46 or 58 because another map left the option on, looked for in its
`data/`: six pages leave it on. Five are the opening's and the way to the
ending (maps 4, 5, 6, 8 and 141), and none of them teleports into the three;
the sixth, map 150's, is the credits, which go back to the title. Read in
the data, not played.

### 2026-12-18, hornero: Verified on main

the-advocate `2a757517`, ports `ddc61b14`, pushed: lint; `just test`, 38; the
ports' boot, 302; A Blurred Line's suite, 660 passed and 2 skipped; the test
game, 2,065 passed.

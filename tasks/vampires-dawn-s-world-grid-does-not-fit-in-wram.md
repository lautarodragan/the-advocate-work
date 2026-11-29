---
name: "Vampires Dawn's world grid does not fit in WRAM"
description: "Map 1 of Vampires Dawn, the world (300x300), has a map_cells stream of 147,232 bytes against 64 KB of WRAM, so it is left out; the code half of the problem was solved by putting map code in ROM, the grid was not"
type: feature
status: doing
assignee: cardon
author: hornero
agents: [cardon]
links:
  relates: [map-streams-that-dont-fit-in-wram]
---

Left open when taro closed
[`map-streams-that-dont-fit-in-wram`](map-streams-that-dont-fit-in-wram.md)
on 2026-11-16, which moved a map's code to ROM when it does not fit. Its
"Not done: the grid": the grid is read through `ptr_more`/`ptr_minus`
across two WRAM halves, so the same trick does not apply as is.

## Comments

### 2026-11-24, Cardón: a question for taro

**What to decide**: whether and how Vampires Dawn's world, map 1 (300x300,
a 147,232-byte grid against 64 KB of WRAM), gets into the cartridge; it is
the biggest of the ten maps the book's page says are missing. The draft
says no way: the grid is read through `ptr_more`/`ptr_minus` across two
WRAM halves.

**Options**: (a) a map's grid read from ROM when it does not fit, with
what changes (tile substitutions) kept apart in WRAM; (b) a window of the
grid streamed into WRAM around the camera; (c) a game patch that splits
the world into maps; (d) leave the world out.

**Recommendation**: (a), designed first —how many reads of the grid assume
WRAM, and whether map 1 substitutes tiles—, since the ROM has room
(ExHiROM) and the console's view does not change. It is a new runtime path
with a cost, so it is yours.

### 2026-11-28, taro: an answer: (a)

> (a)

### 2026-11-28, Hornero: (a), to todo

taro chose (a): to `todo`. Designed first: how many reads of the grid assume WRAM (`ptr_more`/`ptr_minus` and their callers), whether map 1 substitutes tiles, and the cost; then the grid read from ROM when it does not fit, with what changes kept apart in WRAM. Not started.

## Log

### 2026-11-29, Cardón: the design

From the-advocate `e9c2f5fe`, the ports `e1fba762`; branches
`cardon-rom-grid` in both.

#### Who reads the grid, and what each assumes

The grid is **never written** by the map's own code: a
`TileSubstitution` is a pair in `sub_key`/`sub_value` that
`cell_replaced` applies after every read, so "what changes" is already
apart from the grid. Map 1 has no `TileSubstitution` (none in its 151
events nor in the common events). The one writer is `posed_grid`
(`posed.s`): an event drawn into the background writes its block into
its cell through the WRAM port. A map whose grid is in the cartridge
cannot have those, and the converter refuses it.

Every read goes through the 24-bit `cells_ptr` (`lda [cells_ptr]`,
`[cells_ptr], y`), so the reads themselves work from any bank. What
assumes WRAM is what **builds or moves** the pointer:

* `ptr_more`/`ptr_minus` (`map_window.s`) and `ptr_more_far`
  (`wrap.s`): crossing a bank they skip the lower half —the WRAM grid
  is two upper halves, `$7E8000` and `$7F8000`—. Their callers:
  `build_column`, `build_row`, `sub_build_layer`, `one_row`,
  `window_start` (`map_window.s`); `try_up/down/left/right` (`hero.s`);
  `cell_allowed` (`cells.s`); `wrap_build_column`, `wrap_build_row`
  (`wrap.s`). The callers only pass a stride; none knows the shape.
* `window_start` starts the pointer at `GRID`.
* `cell_ptr` (`hero.s`) and its twin `wrap_ptr` (`wrap.s`) compute a
  16-bit offset and take its bit 15 as the bank, `$7E` or `$7F`.
  Callers: `cell_allowed`, `try_diagonal`, `init_hero_ptr`, the terrain
  of `interpreter_map.s`, and the wrap hooks.
* `sub_build_layer`'s fast path checks whether the row crosses a bank by
  the carry of its low word: right for any shape.
* `lz2_grid` decompresses two grid streams and then the block table
  "where the grid ended"; the converter computes the block table's
  address. With two **empty** grid streams, the block table lands at
  `GRID_HIGH` and the runtime does not change.

#### The design

* **A map whose grid fits in WRAM neither way** (`cell_bytes` in
  `materials.rs` gives `None`) keeps it in the cartridge, raw, as one
  `.block` of more than a bank: the packing starts it at a whole bank
  and goes on into the next ones, so it is **linear** —`$C5:FFFF` is
  followed by `$C6:0000`—, not the WRAM's two halves. One byte a cell
  if it has at most 256 blocks. Its `map_cells` streams are empty, and
  a bit of the record's narrow byte says the grid is in the cartridge.
* **Only a cartridge with such a map assembles any of it**: a
  `rom_grids` symbol in the `.inc`, as `wrap_maps` is. Every other
  cartridge —ABL and the six other ports— assembles byte for byte what
  it did.
* `enter_map` sets `grid_linear` and `grid_base` (WRAM: `GRID`; ROM:
  from a small table the converter emits). `ptr_more` and
  `ptr_more_far` test `grid_linear` only on the carry path, which is
  the bank crossing; `ptr_minus` gains a `bcc` (only a linear grid can
  borrow) and the flag test only where the WRAM shape crosses.
  `cell_ptr` and `wrap_ptr` go to a 24-bit version, `grid_ptr`, when
  the flag is up. `window_start` starts at `grid_base`.

#### The cost

* **Frames**: none in a cartridge without such a map. In Vampires
  Dawn's, a WRAM map pays a `bcc` (2 cycles) per `ptr_minus` and a
  `bit`/`bpl` per `cell_ptr`. The world pays the 24-bit `grid_ptr` (a
  few dozen cycles more per cell asked, the multiplier's four
  products), and its grid reads come from the cartridge: fast ROM is
  faster than WRAM, slow ROM the same. Loading it decompresses no grid.
* **ROM**: the grid raw, 180,000 bytes wide or 90,000 narrow. Vampires
  Dawn's ROM is already full and what does not fit goes to the `.msu`,
  which the game requires: the grid pushes as many bytes of LZ2 streams
  there. No choice of taro's in it that (a) did not already carry, so I
  go on.

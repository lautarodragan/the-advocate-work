---
name: "Vampires Dawn's world grid does not fit in WRAM"
description: "Map 1 of Vampires Dawn, the world (300x300), has a map_cells stream of 147,232 bytes against 64 KB of WRAM, so it is left out; the code half of the problem was solved by putting map code in ROM, the grid was not"
type: feature
status: done
status-changed: 2026-12-04T12:08:42-03:00
created: 2026-11-16T21:14:13-03:00
assignee: taro
author: hornero
agents: [cardon]
links:
  relates: [map-streams-that-dont-fit-in-wram, vampires-dawn-the-world-goes-black-under-its-night-clouds]
  found: [vampires-dawn-the-world-keeps-its-chipset-as-a-bat]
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

### 2026-11-29, Cardón: the grid read from the cartridge, and the world back

Branches `cardon-rom-grid` in the-advocate (`0a99aa02` the tools,
`ce89cfb4` and `23b7def7` the test game), the ports (`eeeff933`, and
`88ab127f` the goldens) and the docs (`1d1fcaa`), each with main merged.

#### What

* **The converter** (`rm2k-snes/mapdata`): `Map::grid_in_rom`, when
  `cell_bytes` fits neither way. Such a map's `map_cells` streams are
  empty, its grid goes raw as one `.block` of more than a bank
  (`rom_grid_N`), bit 1 of the record's narrow byte says so, and
  `rom_grid_table` plus `rom_grids = 1` go in the `.inc`. `code_behind_grid`
  counts no grid in WRAM for it, and `posed_table` refuses an event drawn
  into its background. `convert.rs` leaves a map out only when its block
  table does not fit behind an empty grid.
* **The runtime**: `runtime/rom_grid.s` (`grid_find`, `grid_ptr`, in
  `FAR4`), and the tests in `ptr_more`, `ptr_minus`, `ptr_more_far`,
  `window_start`, `cell_ptr`, `wrap_ptr` and `enter_map`, all under
  `.ifdef rom_grids`.
* **The test game**: the vast, 330x200, which was its left-out map, now
  carries its grid in the cartridge, one byte a cell from the start of a
  bank; flowers and three bushes around (196, 198), the first cell of the
  next bank, and the case `map-left-out` became `vast-map`.
  `test_big_maps.py` walks down, left, right and up across that cell, three
  goldens; `test_hub.py` stops expecting the box.
* **Vampires Dawn**: map 1 out of `excluded`;
  `tests/test_vampires_dawn_world.py` walks column 95 down across rows
  108/109, where the world's grid goes from bank `$D7` into `$D8`, to the
  lake at (95, 121) and back up to the coast at (95, 76), checking the
  hero's pointer goes through both banks, two goldens. Encounters held off
  by writing `ENC_BASE` every tick.
* **The book**: Maps' new section, the grid in WRAM's page, the
  converter's stages, and Vampires Dawn's known issues.

#### Measured

* **Every other cartridge is byte for byte what it was**: each port built
  with the tools of `e9c2f5fe` and with the branch's (before merging main),
  sha256 of every ROM: A Blurred Line's 11, the Book of Three, Desert
  Nightmare, Dooms 2, El Dorado, The Frozen World, Sunset over Imdahl and
  Zounds' 2, all equal. Only Vampires Dawn changes.
* **`just space`, Vampires Dawn** (before → after): bank 0 3,005 → 2,946 B,
  bank `$C1` 3,010 → 2,979, bank `$FF` 26,510 → 26,298, BSS 78 → 73, far
  RAM 1,104 → 1,097; the `.msu` 6,667,856 → 6,983,937 bytes (the world's
  grid and the rest of map 1 push that many bytes of streams out of the
  full ROM). The other ports, as before.
* Red before: the test game's vast test with the tools before ("the vast
  is not in the cartridge"), and Vampires Dawn's world test (map 1 left
  out: the jump finds no map).
* Green, before merging main: `just test`, `just lint-rust`,
  `just crate-test mapdata` and `convert`, with a unit test for the
  emission; the test game's `just lint` (Goombario over its three
  cartridges, which carry `rom_grid.s`).
* Green, with main merged (`2c8b1ca2`, ports `35eba305`): the test game's
  suite whole, snes9x and bsnes, 238 passed and one red in bsnes,
  `test_revived_conditions.py`, which then passed alone six times in a row
  —a draft, [`the-revived-conditions-test-missed-command-once-in-bsnes`](the-revived-conditions-test-missed-command-once-in-bsnes.md)—;
  the ports' `just boot -k vampires`, 11 passed, the world's among them;
  and the ports' whole `just boot`: 212 passed. With main merged, Vampires
  Dawn's `just space` gives bank 0 2,946 B, bank 1 450, `$C0` 1,909, `$C1`
  2,948, `$FF` 26,258, BSS 73.

#### Not covered, in so many words

* No test plays a **battle on the world and back**, nor **loading a save
  on it**: `grid_base` is set by `enter_map` and nothing else writes it,
  and `back_from_battle` decompresses only what lives behind the grid, but
  neither path ran.
* No test **walks across the world's seams**: they are sea. Its corner,
  (297, 296), was looked at once by hand, and drew whole.
* `ptr_more_far`'s cartridge path —a looping map's row that crosses a
  bank of its grid— may not run in the world's test: the test game's vast
  does not loop.
* Vampires Dawn's test runs in snes9x only, as its others; the test game's
  in both.
* The frames each path costs were not measured.
* A Blurred Line's suite was not run: its eleven ROMs are byte for byte
  the base's.

#### Found and not fixed

* [`vampires-dawn-the-world-keeps-its-chipset-as-a-bat`](vampires-dawn-the-world-keeps-its-chipset-as-a-bat.md):
  the converter still refuses the world's bat ChipSet for its grid; not
  seen when playing until the bat compiles.

Captures: `/shared/captures/2026-11-29-vampires-dawn-world/`, with a GIF of
the walk.

To install when merging: `advocate` (mapdata and convert are compiled
into it).

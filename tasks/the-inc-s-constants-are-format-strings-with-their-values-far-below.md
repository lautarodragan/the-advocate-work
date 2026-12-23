---
name: "The .inc's constants are format strings with their values far below"
description: "mapdata's emission writes ~480 `NAME = value` constants as format strings: 105 header arguments that only repeat a constant's name, ~250 positional `{}` whose value is twenty lines below, 77 geometry numbers passed through under their own name"
type: refactor
status: done
status-changed: 2026-12-06T00:17:28-03:00
created: 2026-11-23T19:02:25-03:00
assignee: taro
author: calandria
agents: [cardon, Carpintero]
links:
  found-in: [where-mapdata-and-convert-could-be-shorter]
  relates: [the-emission-reads-the-screens-answer-and-the-battle-model-by-name]
---

Seen by Calandria on 2026-11-23, reading `rm2k-snes/mapdata` at the-advocate
`25b2418c` for
[`where-mapdata-and-convert-could-be-shorter`](where-mapdata-and-convert-could-be-shorter.md).

**Where**: `rm2k-snes/mapdata/src/emit.rs` 701-924, the `format!(header!(),
…)` call, with its text in `emit/header.rs`; and every
`out.push_str(&format!("TI_PARTY_ACTORS   = {}\nTI_PARTY_TILE0    = {}\n…",
a, b, …))` in `Rest` (`MENU_*` at 3260, `TARGET_*` at 3510, `ITEM_*` at
4152, `TI_*` at 4636, `EQ_*` at 4677, `END_*`, `BA_WIN_*` and so on).

**What the code does**: three shapes, the same thing each time —a name and
its value into the `.inc`—:

* The header is a 400-line format string of named arguments, and `emit`
  fills it with 220 lines of `name = VALUE,`. **105 of those are
  `map_stride = MAP_STRIDE,`**: a constant handed under its own name,
  lowercased, because the format string comes from a macro and
  `format_args!` does not capture identifiers from a string a macro made.
* About 250 constants elsewhere go as positional `{}` in a string of
  several per line, with their values in the same order further down: the
  `TI_*` block has 21 names in seven lines and 21 values in the 21 lines
  after them. Telling which value is `TI_ARROW_SAME` means counting.
* 77 of those values are `t.n("MENU_OPTIONS")` for `MENU_OPTIONS = {}`: a
  number of the screens' geometry passed through under the name it already
  has.

**The shorter form**, a sketch:

* The header as a plain string literal in a function instead of a macro,
  so `{MAP_STRIDE}` captures the constant: the 105 pass-through arguments
  go, and what is left are the ones that compute something
  (`slot_hdr_row = …`).
* Elsewhere, a name next to its value, one per line:

  ```rust
  inc.consts(&[
      ("TI_PARTY_ACTORS", n_party_actors),
      ("TI_PARTY_TILE0", party_tile0),
      ("TI_PARTY_VRAM", hex4(t.n("TI_VRAM") + party_tile0 * 16)),
  ]);
  inc.geometry(t, &["TI_PARTY_MEMBERS", "TI_PARTY_X0", "TI_PARTY_Y0", "TI_PARTY_STEP"]);
  ```

  where `geometry` writes each name with `t.n(name)`.

**Estimated saving**: some 250 lines of emit.rs: the header's 105, and
about 150 from the positional blocks, where each constant now takes two
lines (its slot in the string, its value below) and would take one, or a
word in a list of names.

**What it risks**: nothing in the ROM; a constant written with another
value would be, and that is what the check below catches. The `.inc`'s
alignment of `=` changes unless `consts` pads to the same widths, which
does not matter to ca65.

**How to verify**: every port's ROM byte for byte equal before and after
(`NO_CACHE=1 just cartridges`, `cmp`); and the set of symbols the `.inc`
defines, with their values, equal —the `.dbg` or `ld65`'s map lists
them—, which catches a constant lost or renamed that the ROM does not
read.

## Log

### 2026-11-24, Cardón: to todo

Still so at the-advocate `8b069fc2`: `format!(header!(), …)` at `emit.rs` 682,
and the positional blocks of `Rest`; the writing-style task left "the
header's format string" as it was on purpose. Code debt with the fix written,
verified by ROMs byte for byte; it goes after phase B of
[`the-stages-speak-json-nobody-types`](the-stages-speak-json-nobody-types.md),
which rewrites most of `emit.rs`.

### 2026-12-04, Carpintero: one form of the data lines the build reads back

Since [`ca65-reads-the-cartridge-s-data-as-text`](ca65-reads-the-cartridge-s-data-as-text.md)
the assembling reads every generated `.inc` back before packing, and
takes the runs of lines of exactly `    .byte $XX,$XX,…` —four spaces,
uppercase hex, nothing else— into a `.bin` beside it (`incbin.rs` in
rm2k-snes-cartridge). Whatever this task does to the writer, a data
block's bytes have to keep coming out in that form: another spelling
assembles the same and stays text, and `ca65` is slow on it again
without a word. The constants and the lines with symbols are not
touched by it.

### 2026-12-04, Hornero: queued

For Carpintero, after `ca65-reads-the-cartridge-s-data-as-text` is merged: the same emission code. At taro's request.

### 2026-12-04, Hornero: taken for Carpintero

What it waited for is merged and pushed (the-advocate `f3247938`).

### 2026-12-04, Carpintero: each constant next to its value

Branch `carpintero-emission` in the-advocate, commit `e4de8a4e`, on top
of the other emission refactor.

* The header is `header()` in `emit/header.rs`: one plain literal where
  `{NAME}` captures the crate's constant, and a `let` above it for each
  value worked out from the request. The 105 pass-through arguments are
  gone, and `route_gfx_max` and `slot_text_max` live there now, the only
  thing they were for.
* Elsewhere, `Inc::constant(name, value)` writes one per line, `hex(digits,
  value)` the ones in hexadecimal, and `Geometry::consts(out, &[names])`
  the runs of screen geometry under the name they already have —the
  sketch's `geometry`—. The scene's head, the battle animations' section
  (the last `Vec<String>` the emission joined), the LZ2 caps and the
  single-constant `format!`s of record, panorama and posed went the same way.
* Left as format strings: what takes its name from data
  (`{prefix}_INK_{k}`, `SCREEN_{name}`, `FONT_LETTER_{:04X}`) and what is not
  a constant (`.define`, `.assert`).

The `=` alignment goes; ca65 does not read it. `tests/made_up.rs` read
`TROOPS_N` with its padding and was changed.

#### Checked

The same three builds as the other refactor's, with this commit's tools:
the 18 ports' `.sfc` and `.msu` and the test game's 20 are the same sha256
as main's, every `mapdata.bin` the same byte for byte, and each cartridge's
symbols in its `.dbg` —name and value, 19 cartridges— the same set as with
the previous commit's tools. `just crate-test mapdata`, `just lint-rust`
green.

### 2026-12-05, Carpintero: a stale exception

`just test`, which I had not run on `e4de8a4e`, found `tests/test_no_game_names.py` still allowing the header's Lashe City comment as a quoted string: the line is now bare inside the one literal. Fixed in `e34407b7`; the full verification is in
[`a-call-counts-as-erasing-a-still-event`](a-call-counts-as-erasing-a-still-event.md), on the same branch.

**2026-12-06, taro**: declared done on the review of 2026-12-05 by Carpintero, against the-advocate 206750ce and the ports 31bc8e74: what the log says holds on main, and its tests ran.

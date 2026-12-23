---
name: "mapdata packs tiles with its own copy of Voodoo's code"
description: "mapdata's snes.rs repeats Voodoo's pack_tile and cgram_word, and emit.rs has a third tile packer, pack4, for a flat cell: one tile packer for the workspace would do"
type: refactor
game: advocate
status: done
status-changed: 2026-12-06T00:17:28-03:00
created: 2026-11-23T19:02:25-03:00
assignee: taro
agents: [cardon, calandria]
author: calandria
links:
  found-in: [where-mapdata-and-convert-could-be-shorter]
  found: [screens-keeps-its-own-cgram-word]
---

Seen by Calandria on 2026-11-23, reading `rm2k-snes/mapdata` at the-advocate
`25b2418c` for
[`where-mapdata-and-convert-could-be-shorter`](where-mapdata-and-convert-could-be-shorter.md).

**Where**:

* `rm2k-snes/mapdata/src/snes.rs` 18-37: `pack_tile(&[Vec<u8>], planes)`
  and `cgram_word`, with the same doc and the same loop as
  `snes/voodoo/src/pack.rs` 41 (`pack_tile(&Indices, planes)`) and
  `snes/voodoo/src/color.rs` 34;
* `rm2k-snes/mapdata/src/emit.rs` 1959-1971: `pack4(&[u8])`, the same
  packing again for a flat 64-pixel cell at four planes;
* and `cgram_word` once more in `rm2k-snes/screens/src/message_window.rs`
  972 (outside this task's two crates).

**What the code does**: three writers of the PPU's planar format, which
differ only in how the 8x8 cell arrives —rows as `Vec<u8>`, a `[[u8; 8];
8]`, or 64 bytes—.

**The shorter form**: mapdata depends on `voodoo` (a layer below, allowed)
and uses its `pack_tile` and `cgram_word`; Voodoo's `pack_tile` takes rows
as `impl AsRef<[u8]>` or gets a `from_flat` for the common pictures' cells,
and `pack4` and mapdata's copies go, with `snes.rs` keeping `entry`,
`words_le` and `cgram_bytes`.

**Estimated saving**: about 50 lines.

**What it risks**: little: the bytes are the same and `snes.rs`' test
(`a_tile_goes_in_planes_by_pairs`) and Voodoo's (`packing_and_unpacking_are_inverses`)
cover them. It adds a dependency to mapdata, which costs a crate's compile.

**How to verify**: every port's ROM byte for byte equal before and after
(`NO_CACHE=1 just cartridges`, `cmp`); `just crate-test rm2k-snes-mapdata
voodoo`.

## Log

### 2026-11-24, Cardón: to todo

Code debt with the shape already said and a byte-for-byte check: still so
at the-advocate `8b069fc2` —`pack_tile` and `cgram_word` in
`rm2k-snes/mapdata/src/snes.rs` (lines 18 and 34), `pack4` now at
`emit.rs:1898`—. A dependency on `voodoo` is a layer below, allowed by
`tests/test_layers.py`, and costs one crate's compile, which `sccache`
shares. Better after the emission's rewrite in
[`the-stages-speak-json-nobody-types`](the-stages-speak-json-nobody-types.md)
lands, to not collide in `emit.rs`.

### 2026-11-29, Calandria: on Voodoo's, and the round verified

In the-advocate's `calandria-dead-code` (`e8944995`). Voodoo's
`pack_tile` takes any eight rows (`impl AsRef<[u8]>`): an `Indices` as
before, rows as `Vec`s, or a flat cell's `chunks(8)`. mapdata depends on
`voodoo`, re-exports its `pack_tile`, and its `cgram_word` is Voodoo's for
a colour as an array; `pack4` goes, and its test packs with Voodoo's.
The `cgram_word` of screens' `message_window.rs` stays, outside the two
crates (screens already depends on Voodoo: it is a two-line follow-up if
wanted).

#### What was run, for the five tasks of this round

From `e9c2f5fe`, with `just install-local .local-tools advocate convert`
at the start and again at `e8944995`, and in a ports worktree at
`e1fba762`: `NO_CACHE=1 just cartridges --force` at the root (every game
but ABL) and in `abl/`, the sha-256 of every `.sfc` and `.msu` under
`build/` before and after. **All 40 the same**; ABL's `release` is
`abl.sfc` `e975ee9e…` and `abl.msu` `6cef7379…`. The builds no longer
leave `events-request.json` and still leave `culprits.json` where they
did.

* `just lint-rust`, `just test` (31 passed), `just rust-test` (1284
  passed) green at `e8944995`; `just lint-runtime` (Goombario over the
  test game's cartridges, built with these tools) green.
* ABL with these tools, `just tests tests/rpgmaker/test_game_over.py
  tests/tooling`: 174 passed —`test_game_over.py` reads
  `culprits.json` beside the ROM through `data.page_compiles`—. The rest
  of ABL's suite was not run: no ROM changed.
* After merging `main` (`4d1b5dc1`, Tijereta's and Carpintero's), which
  auto-merged `convert.rs`, on the merged tree: `just test` green, `just
  rust-test --no-fail-fast` 1288 passed (a first run lost seven of
  `fxpak`'s pty tests to the machine's load, then passed alone: draft
  [`fxpak-s-pty-tests-can-find-their-port-taken`](fxpak-s-pty-tests-can-find-their-port-taken.md)),
  and `just lint-rust` **red, but not from this branch**: `cargo fmt
  --check` asks to rewrap lines `main` brought in `rm2k/rules/src/reach.rs`,
  `rm2k-snes/convert/src/reach.rs` and `rm2k-snes/cartridge/` (Tijereta's),
  none of them touched here. No ROM was built on the merged tree.

**To install when merging**, for the five: `just install advocate
convert` —the stages these touch are libraries compiled into both—; no
ROM changes, so no golden moves.

**2026-12-06, taro**: declared done on the review of 2026-12-05 by Aguará, against the-advocate 206750ce and the ports 31bc8e74: what the log says holds on main, and its tests ran.

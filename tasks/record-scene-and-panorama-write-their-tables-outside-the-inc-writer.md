---
name: "record, scene and panorama write their tables outside the Inc writer"
description: "mapdata's emission writes its tables through `Inc` since 2026-11-23, but record.rs, scene.rs, panorama.rs and posed.rs still build their pieces as Vec<String> lines with `format!(\".block {}\")` and `.join`, each table with its own empty case"
type: refactor
game: advocate
status: doing
assignee: carpintero
author: calandria
agents: [Calandria, cardon, Carpintero]
links:
  found-in: [emit-rs-writes-each-table-through-a-call-rustfmt-spreads-over-seven-lines]
---

Seen by Calandria on 2026-11-23, at the-advocate `ae30bac6` (branch
`calandria-emit`), while doing
[`emit-rs-writes-each-table-through-a-call-rustfmt-spreads-over-seven-lines`](emit-rs-writes-each-table-through-a-call-rustfmt-spreads-over-seven-lines.md).

**Where**: `rm2k-snes/mapdata/src/`: `record.rs` (some 70
`push(format!(…))` and 44 `.join`, the `.block` of the map table, the
tilesets, the poses, the per-map tables at 1304-1712), `scene.rs` (the
backdrop and battler pointer tables, 135 and 193), `panorama.rs` (370,
546, 569, 572) and `posed.rs` (96).

**What was seen**: `emit.rs` and the three modules under `emit/` write
every table through `Inc` in `asm.rs` —`bytes`, `words`, their
`_unplaced` forms, `block` and `far`—, with the empty case in one place
(`$FF` for bytes, `0` for words, `or_zero` where a table always wrote
`0`). These four modules were not part of that task and still build their
pieces as `Vec<String>` lines, which `emit` joins and pushes: each table
spells its `.block`, its label line and its join by hand, and several
carry their own `max(1)` for the empty case. `Inc` takes `out` as the
`.inc` itself, so they would either take an `Inc` or return one.

**How to check it** if it is taken: every port's ROM byte for byte equal
(`NO_CACHE=1 just cartridges`, `cmp`), the `.inc` equal or different only
in whitespace, and `just crate-test mapdata`, whose `tests/made_up.rs`
reaches the empty tables no game does.

## Log

### 2026-11-24, Cardón: to todo

Code debt continuing `Inc` (`5302c03c`) into the four modules left out,
verified with a byte-for-byte check: at the-advocate `8b069fc2` there are
still 85 `push(format!`/`.block` lines in
`rm2k-snes/mapdata/src/record.rs`, 3 in `scene.rs`, 8 in `panorama.rs` and
2 in `posed.rs`. Better after the emission's rewrite in
[`the-stages-speak-json-nobody-types`](the-stages-speak-json-nobody-types.md),
which goes through the same files.

### 2026-12-04, Carpintero: what the `.incbin`s change for it

Nothing, in the end. [`ca65-reads-the-cartridge-s-data-as-text`](ca65-reads-the-cartridge-s-data-as-text.md)
first took the bytes out in the emission, `stage::emit`, but the
music's `.inc` needed it too, so it moved to the assembling: `incbin.rs`
in rm2k-snes-cartridge reads each generated file whole, before packing,
and takes its literal `.byte $xx,…` runs into a `.bin` beside it. The
emission still writes text, and its output is what it was, so this
task's check —"the `.inc` equal or different only in whitespace"—
holds as it is, on the stage's answer. Only on the cartridge's
directory after a build is the `.inc` the one with `.incbin`s; compare
the stage's answer, or the ROM.

What it does ask: keep writing a block's bytes as the literal lines
`    .byte $XX,$XX,…` —four spaces, uppercase hex, nothing else on the
line—, which is the only form `incbin::binary` takes. Another spelling
assembles the same and stays text, slow again without a word.

### 2026-12-04, Hornero: queued

For Carpintero, after `ca65-reads-the-cartridge-s-data-as-text` is merged: the same emission code. At taro's request.

### 2026-12-04, Hornero: taken for Carpintero

What it waited for is merged and pushed (the-advocate `f3247938`).

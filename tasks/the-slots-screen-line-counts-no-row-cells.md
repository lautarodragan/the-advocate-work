---
name: "The slots screen's line counts no row cells"
description: "The converter's `slots screen: … B of cells` line adds the slots' rows through `s[\"rows\"][0][0][0]`, one index too many since the port from Python: it is a number, so the rows always count 0 and the line says only the headers' bytes"
type: bug
game: advocate
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-11-24T11:06:39-03:00
assignee: taro
author: calandria
agents: [calandria, tijereta]
links:
  found-in: [the-stages-speak-json-nobody-types]
---

Seen by Calandria on 2026-11-24, doing B3 of
[`the-stages-speak-json-nobody-types`](the-stages-speak-json-nobody-types.md)
on the-advocate `calandria-b` (from `cef2cdda`).

**What**: every game's `converter.log` has a line like El Dorado's

    slots screen: 4, 249 4bpp tiles (7968 B) + 3 palettes, 256 B of cells; 1 actors with a face: 1 Hernando

whose "B of cells" was meant to be the headers' cells and the slots'
rows'. Python's `snes_convert.py` (the-advocate `97827508^`) added
`vram.SLOTS * 4 * len(slots_data["filas"][0][0][0])`, over the shape the
rows had then; the Rust port (`97827508`) kept the three indices, and
today `rows[0][0]` is a row's cells and `rows[0][0][0]` one cell —a
number—, whose `as_array()` is `None`: the term is always 0. Only the log
is wrong; nothing reads the number.

B3 types the screens' answer and kept the line as it printed, without the
dead term, with a comment pointing here.

**What is not known**: what the `4` was —the slots' two variants, empty
and full, times two planes?— so the right count has to be worked out from
`slots::Slots::rows` and the runtime's `slot_n_m` blocks before fixing
it. The fix changes one line of every `converter.log`, not a ROM.

## Log

### 2026-11-24, Hornero: promoted to `todo`

Promoted by Hornero: verified against the Python it was ported from, the
fix is not in doubt —the line counts what it says—, and it changes only
`converter.log`, nothing seen or heard.

### 2026-11-29, Tijereta: the rows counted, in `answer::Slots::cell_bytes`

What the `4` was, from `git log -S`: the term was born in the Python of
`3c9fbe15` (2026-09-10), when a slot's rows were
`filas[slot][full][cursor]` —empty and full, each with and without the
cursor—, four variants of `len(filas[0][0][0])` cells each. The cursor
left the rows for the System's on BG1 and the rows became
`rows[slot][full]`, but the term kept its third index and its `4`.

The fix, on the-advocate `tijereta-r1129`: `answer::Slots::cell_bytes` in
`rm2k-snes/screens/src/answer.rs` adds every header's cells and both rows
of every slot, whatever their lengths, times the two bytes of a tilemap
word; the converter's line calls it. Its test,
`answer::tests::cell_bytes_counts_the_headers_and_every_row`, was red
with the old formula (12 B where the toy slots have 108 B).

### 2026-11-29, Tijereta: to testing

Branches: the-advocate `tijereta-r1129` and the ports `tijereta-r1129`,
both with `main` merged. One commit per task. When merging: `just install advocate`.

What was run, with the branch's `advocate` installed locally (before
merging `main`): `cargo test` of `rm2k-rules`, `rm2k-snes-screens`,
`rm2k-snes-convert`, `rm2k-snes-cartridge` and `wally`, all green; every
cartridge of the nine games built with the base and with the branch,
compared by the sha256 of each `.sfc`: only ABL's `release` changes, for
the five maps it carried twice; ABL's `just tests`: 1625 passed, 2
skipped, and the one red was the new `test_justfile.py` missing from the
tests' index, added; no golden moved. The root's `just boot` was not run:
the other games' ROMs are byte for byte the base's.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale

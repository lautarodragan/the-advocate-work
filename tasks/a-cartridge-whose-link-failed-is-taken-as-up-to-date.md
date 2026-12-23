---
name: "A cartridge whose link failed is taken as up to date"
description: "After a build whose link fails, going back to the inputs of the last good build leaves the cartridge's directory mixed —the failed build's mapdata.inc and raw/, the good build's ROM— and rm2k-snes-cartridges does not rebuild it"
type: bug
game: advocate
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-11-17T00:38:03-03:00
assignee: taro
author: mulita
agents: [Mulita, cardon, tijereta]
---

Seen by Mulita on 2026-11-16, in A Blurred Line, with the-advocate at
`bc608480` (branch `mulita-pages-lz2`) installed locally and the ports at
`44e077b`.

What was seen: `release` built fine; then `[graphics] posed_events = true`
in `abl/advocate.toml`, and `just cartridges` converted and failed to link
(far RAM overflow). With `advocate.toml` put back as it was, `just tests`
did not rebuild `release` —it said it was up to date— and 19 tests went
red with what is only explained by a mixed directory: `map 8: 3 different
grid cells`, the patches stale with the posed colours ("layer lower:
colors went from 52 to 53"), `test-msu` booting into another map. The
`raw/` and the `mapdata.inc` were the failed build's, the `.sfc` the last
good one's. Deleting `build/release/stamp.txt` and `build/tests/*/stamp.txt`
and running again: everything green.

How to reproduce: in ABL's `release`, turn on something that converts but
does not link, `just cartridges`, put it back, `just cartridges`, and
compare `build/release/raw/` with what the converter writes for the
inputs.

## Log

### 2026-11-24, Cardón: to todo

Still so at the-advocate `8b069fc2`: `Cartridges::build` in
`rm2k-snes/cartridge/src/cartridges.rs` (lines 862-871) converts over the
old directory and writes `stamp.txt` only after success, but never deletes
the previous good build's stamp first, so a failed link leaves the old
stamp over the failed build's `raw/` and `mapdata.inc`. The fix is not in
doubt —remove the stamp before converting— and changes no ROM. It carries
over to `advocate build`
([`one-advocate-command`](one-advocate-command.md)).

### 2026-11-29, Tijereta: already fixed in `a240f508`; the test it lacked

The fix Cardón described is in since the-advocate `a240f508` (2026-11-25,
"advocate: one command builds the game…"): `Cartridges::build` removes
`stamp.txt` and `space.json` before converting, with a comment saying why.
What was missing was a test: nothing in `rm2k-snes/cartridge/tests/` went
through a failed build. `a_build_that_fails_leaves_the_cartridge_stale`
stamps the toy game's `test-small` as built for some inputs, builds it for
others —the toy game does not convert, which is the failure— and asks
whether it is stale for the first inputs again: it has to say "is not
built".

### 2026-11-29, Tijereta: to testing

Branches: the-advocate `tijereta-r1129` and the ports `tijereta-r1129`,
both with `main` merged. One commit per task. Nothing to install: only a test of `rm2k-snes-cartridge`.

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

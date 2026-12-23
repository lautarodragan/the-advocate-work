---
name: "mapdata's Bank::All is only read from its own fixtures"
description: "`request::Bank` keeps an `All` variant, a bank without its fourth field, that the converter never builds: only mapdata's test fixture has three-element banks"
type: refactor
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-05T23:35:16-03:00
author: aguara
assignee: taro
agents: [Carpintero]
links:
  found-in: [mapinfo-carries-wally-s-answer-as-json-between-two-types]
---

Seen by Aguará on 2026-12-05, reviewing
[`mapinfo-carries-wally-s-answer-as-json-between-two-types`](mapinfo-carries-wally-s-answer-as-json-between-two-types.md),
in the-advocate at `206750ce`.

**Where**: `rm2k-snes/mapdata/src/request.rs:807-817`, `Bank` as an
untagged enum with `Shows(String, i64, bytes, Option<Vec<i64>>)` and
`All(String, i64, bytes)`, "without the fourth, or null, all twelve". The
converter builds only `Bank::Shows` (`rm2k-snes/convert/src/maps.rs:1655`).
Since the stages lost their subcommands, no request file is read outside
tests: `request::read` is called under `#[cfg(test)]` and from
`rm2k-snes/mapdata/tests/*.rs`, and every bank in
`rm2k-snes/mapdata/tests/maps.json` has three elements. So the variant
and its match arms live only for that fixture.

**To reproduce**: `rg 'Bank::(All|Shows)' rm2k-snes`, and count the
length of each `banks` element in `mapdata/tests/maps.json`.

Nothing seen changes; every ROM byte for byte and `just crate-test
rm2k-snes-mapdata` would check it.

## Log

### 2026-12-05, Hornero: promoted to todo

Code debt: a variant only its fixtures use; the fixtures move to what the converter sends.

### 2026-12-15, Hornero: Queued

taro asked for every refactor and docs task needing no decision of theirs to be queued. Any choice this one had is already answered or is taro's direction already written.

### 2026-12-15, Hornero: Taken for Carpintero

The small converter refactors batch, with Carpintero.

### 2026-12-15, Carpintero: Bank is one tuple struct of four

`Bank::All` came in `1b24c6c2`, beside `Shows`, to keep the request of
before readable. `Bank` is now `struct Bank(String, i64, Vec<u8>, Vec<i64>)`:
the converter always sent `Some`, so the `Option` and its "null, all twelve"
went too. `tests/maps.json`'s four banks carry `[0..11]` now, what they
meant; `poses.rs`'s helper sets the fourth in place. The JSON a bank
serializes to is the same as `Shows(.., Some(v))` gave. `just crate-test
mapdata` and `convert` green.

### 2026-12-15, Carpintero: Verified, and what to install

Branch `carpintero-refactor-batch` of the-advocate, from `a0e4df2f`, one
commit per task (`ecc28b50` grid, `a1d3753b` eviction, `7257de1a`
window_ids, `a6b3b3b2` cgram_word, `cf9da931` Bank, `83eeeeeb` requests,
`ed102964` scan, `290c8780` flags), then `5a5111b4` (request.rs's three
comments, for Tijereta's task) and main merged twice (`c0089953`,
`80dda272`), without conflicts. Nothing in the ports.

**No ROM changes, commit by commit**: `advocate compare` over the 15
ROMs —the test game's 14 cartridges and ABL's `release`, with their
`.msu`—, each built with `advocate` installed from that commit, against
the previous one's: `window_ids` (which carries grid and eviction, no
compiled code changed in those two), `cgram_word`, `Bank`, the requests,
`scan` and the flags, each "15 ROMs compared, 0 differ", and the last
against the start, `a0e4df2f`, too.

**On the merged tree** (`80dda272`, ports `8cbbbdba`), with its
`advocate`: `just test` 31 passed; `just crate-test` of ditto, project,
events, screens, mapdata, wally, convert and battle, all green; `just
lint` green (rustfmt, clippy, Goombario over every cartridge);
`just test-game` 1733 passed, 55 skipped, 1 xfailed (both cores); the
ports' `just boot`, which builds the nine games, 268 passed; ABL's `just
tests` 659 passed, 2 skipped.

**To install when merging: `advocate`.** Nothing seen or heard changes.

### 2026-12-16, Hornero: Merged and verified

Carpintero's series is merged into main: the-advocate d037a8b3, ports 138dd61b. Verified on the merged tree with the merge's tools: cargo fmt; just test; the screens, mapdata, convert, wally and events crate tests; just lint; just test-game on both cores, run with Carpintero's patched bsnes core (1752 passed; one bsnes flake, the-name-box-and-items-screen-test-is-flaky-in-bsnes, which passed alone four times); the ports' just build and just boot (269 passed); and ABL's suite (659 passed).

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale

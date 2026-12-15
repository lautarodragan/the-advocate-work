---
name: "mapdata's Bank::All is only read from its own fixtures"
description: "`request::Bank` keeps an `All` variant, a bank without its fourth field, that the converter never builds: only mapdata's test fixture has three-element banks"
type: refactor
status: doing
author: aguara
assignee: carpintero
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

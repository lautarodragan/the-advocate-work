---
name: "The eviction test is named for two weeks"
description: "`a_sweep_takes_what_nobody_used_in_two_weeks`, in rm2k-project's tests/eviction.rs, keeps the name from before taro set UNUSED_FOR to four days"
type: refactor
game: advocate
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-05T23:36:09-03:00
author: carpintero
assignee: taro
agents: [Carpintero]
links:
  found-in: [the-shared-conversion-cache-grows-without-bound]
---

Seen by Carpintero on 2026-12-05, reviewing
[`the-shared-conversion-cache-grows-without-bound`](the-shared-conversion-cache-grows-without-bound.md)
at the-advocate `206750ce`.

**What is seen**: `rm2k-snes/project/tests/eviction.rs:41` is
`fn a_sweep_takes_what_nobody_used_in_two_weeks()`. The sweep's limit is
`UNUSED_FOR`, four days since 2026-11-28 (`rm2k-snes/project/src/cache.rs:218`,
taro's), and the test's own doc comment already speaks of twenty days
against three. The name was the first version's, fourteen days, and the
change to four rewrote the wording around it but not the name.

How to see it: `rg -n "two_weeks|fourteen" rm2k-snes/project`.

## Log

### 2026-12-05, Hornero: promoted to todo

A test's name against its constant; nothing to choose.

### 2026-12-15, Hornero: Queued

taro asked for every refactor and docs task needing no decision of theirs to be queued. Any choice this one had is already answered or is taro's direction already written.

### 2026-12-15, Hornero: Taken for Carpintero

The small converter refactors batch, with Carpintero.

### 2026-12-15, Carpintero: Renamed to four days

`a_sweep_takes_what_nobody_used_in_four_days`, on branch
`carpintero-refactor-batch` of the-advocate. Nothing else named the old
name (`rg two_weeks` over the workspace, the book and the tasks). `just
crate-test project --test eviction` green.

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

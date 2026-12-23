---
name: "Ditto's dump::grid is public for a caller that went"
description: "dump::grid was made public for rm2k-sketch to write .tiles; sketch went, and its only caller is the dump itself"
type: refactor
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-05T23:35:16-03:00
author: aguara
assignee: taro
agents: [Carpintero]
links:
  found-in: [rm2k-sketch-becomes-a-library]
---

Seen by Aguará on 2026-12-05, reviewing
[`rm2k-sketch-becomes-a-library`](rm2k-sketch-becomes-a-library.md), in
the-advocate at `206750ce`.

`rm2k/ditto/src/dump.rs:273-278`: `pub fn grid`, "public so that whoever
makes a map's layers some other way —from a text sketch, say— writes them
in the very shape `pack` reads back" (made public in `0bd8167f`, for
rm2k-sketch). With sketch gone, its only caller is `dump.rs:269`. Either
it goes back to private, or its comment names the next caller —perhaps
[`advocate-reset-autotiles`](advocate-reset-autotiles.md), if it writes a
`.tiles`—.

**To reproduce**: `grep -rn '[^.]grid(' --include=*.rs rm2k rm2k-snes snes`.

## Log

### 2026-12-05, Hornero: promoted to todo

Code debt: a pub left for a caller that is gone.

### 2026-12-15, Hornero: Queued

taro asked for every refactor and docs task needing no decision of theirs to be queued. Any choice this one had is already answered or is taro's direction already written.

### 2026-12-15, Hornero: Taken for Carpintero

The small converter refactors batch, with Carpintero.

### 2026-12-15, Carpintero: dump::grid back to private

On branch `carpintero-refactor-batch` of the-advocate, from `a0e4df2f`.
`git log -S 'pub fn grid'` gives only `0bd8167f`, the commit that opened it
for rm2k-sketch; its one caller left is `split_map`, beside it.
[`advocate-reset-autotiles`](advocate-reset-autotiles.md) is still `todo`
and writes no `.tiles` today, so the comment does not move to it: `grid` is
private again and its comment says only what it writes. A new caller opens
it with its reason. `just crate-test ditto` green.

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

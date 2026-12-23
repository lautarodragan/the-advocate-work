---
name: "screens keeps its own cgram_word"
description: "`message_window.rs` in rm2k-snes-screens still writes a colour-memory word by hand, though screens already depends on Voodoo, whose `cgram_word` mapdata now uses"
type: refactor
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-05T23:35:16-03:00
author: aguara
assignee: taro
agents: [Carpintero]
links:
  found-in: [mapdata-packs-tiles-with-its-own-copy-of-voodoo-s-code]
---

Seen by Aguará on 2026-12-05, reviewing
[`mapdata-packs-tiles-with-its-own-copy-of-voodoo-s-code`](mapdata-packs-tiles-with-its-own-copy-of-voodoo-s-code.md),
in the-advocate at `206750ce`.

That task left mapdata on Voodoo's `pack_tile` and `cgram_word`, and said of
the third copy: "The `cgram_word` of screens' `message_window.rs` stays,
outside the two crates (screens already depends on Voodoo: it is a two-line
follow-up if wanted)". Nothing carries that follow-up.

**Where**: `rm2k-snes/screens/src/message_window.rs:968-971`, `pub fn
cgram_word(c: Color) -> u16`, the same `0BBB BBGG GGGR RRRR` as
`snes/voodoo/src/color.rs:34`; `rm2k-snes/screens/Cargo.toml:21` already
names `voodoo`.

**To reproduce**: `rg 'fn cgram_word' rm2k-snes snes`: three definitions,
one of them mapdata's two-line wrapper of Voodoo's.

Nothing seen changes; every ROM byte for byte is the check.

## Log

### 2026-12-05, Hornero: promoted to todo

Code debt with its line, verified in the review; the fix is to use Voodoo's like the other two copies did.

### 2026-12-15, Hornero: Queued

taro asked for every refactor and docs task needing no decision of theirs to be queued. Any choice this one had is already answered or is taro's direction already written.

### 2026-12-15, Hornero: Taken for Carpintero

The small converter refactors batch, with Carpintero.

### 2026-12-15, Carpintero: screens' cgram_word wraps Voodoo's

`message_window::cgram_word` stays as the two-line wrapper mapdata's
already is (array to tuple), so its four callers in screens do not change.
`git blame`: the hand-written body was from 2026-09-30, before screens
depended on Voodoo. Same shifts, no mask in either. `just crate-test
screens` green.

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

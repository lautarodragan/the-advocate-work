---
name: "`window_ids` is called by nobody"
description: "rm2k-snes-events' `windows::window_ids` says the converter asks it to size the window slots, but nothing calls it: the converter counts them in `scan::window_slots`"
type: refactor
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-14T17:12:43-03:00
author: calandria
agents: [Calandria, Carpintero]
assignee: taro
links:
  found-in: [the-test-game-s-big-pictures-break-with-three-more-variables]
---

Seen by Calandria on 2026-12-14, in the-advocate at f33a1862, while
looking for every place that decides a cartridge's window slots.

`pub fn window_ids` in `rm2k-snes/events/src/windows.rs` —"the ids of
every `@window` in these pages, lowest first: the slots the runtime keeps.
The converter asks it to size them"— has no caller in the workspace nor in
the harness (`grep -rn window_ids` finds only its definition). The
converter counts the slots itself, in `scan::window_slots` in
rm2k-snes-convert, with its own walk of the directives, so there are two
walks that have to agree with the compiler's `Registry` and one of them is
dead. Since 2026-12-14 the registry is the cartridge's maps and the common
events —`Game::windows_over`—, which is what `scan::window_slots` counts
too.

What to do: delete it, or make `scan::window_slots` call it so that the
directive's parsing is walked in one place. `git log -S window_ids` first:
it may have had a caller that went.

## Log

### 2026-12-14, Calandria: opened

Found while fixing
[`the-test-game-s-big-pictures-break-with-three-more-variables`](the-test-game-s-big-pictures-break-with-three-more-variables.md).
Not fixed there: it changes nothing a ROM does.

### 2026-12-14, Hornero: Promoted to todo

Promoted by Hornero: dead code whose doc says otherwise; removing it (or wiring it where its doc says) changes nothing seen, and the task says what to do.

### 2026-12-15, Hornero: Queued

taro asked for every refactor and docs task needing no decision of theirs to be queued. Any choice this one had is already answered or is taro's direction already written.

### 2026-12-15, Hornero: Taken for Carpintero

The small converter refactors batch, with Carpintero.

### 2026-12-15, Carpintero: Deleted, not wired

`git log -S 'window_ids('` finds only `99d1c195`, the commit that wrote it:
it never had a caller; `scan::window_slots` came the same day. Calandria's
`8558e037` touched `Game::windows_over`, not this, and nothing on `main`
since touches it.

Deleted rather than wired into `scan::window_slots`, because wiring is not
the same answer: `window_ids` walks `directives()` page by page and returns
the error of a directive written wrong, which `window_slots` ignores on
purpose ("a directive written wrong is the compiler's to stop on"). Only
the dead copy goes. `just crate-test events` green.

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

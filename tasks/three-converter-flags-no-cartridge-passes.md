---
name: "Three converter flags no cartridge passes"
description: "--text-padding, --test-encounters and --test-events-max were test-special's, test-encounter-every-step's and test-twins'/test-exits'; since those cartridges went no cartridge, test or recipe passes them, and the code behind them runs in nothing"
type: refactor
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-05T23:36:05-03:00
author: calandria
assignee: taro
agents: [Carpintero]
---

Seen by Calandria on 2026-12-05, reviewing
`abl-s-test-cartridges-become-test-game-cases`, on the-advocate at
`206750ce` and the ports at `31bc8e74`.

**What was seen**: `rm2k-snes/convert/src/options.rs` still declares
`--text-padding` (line 70), `--test-encounters` (182) and
`--test-events-max` (192), carried to `text_padding` in the mapdata
request (`convert.rs:2050`, `mapdata/src/emit.rs:2434`),
`encounter_steps` (`convert.rs:893`) and the events cap (`convert.rs:242`).
No `advocate.toml` of the-advocate or of the ports passes any of them, and
no Rust or Python test sets them: grep finds them only in those lines and
in test game docstrings that say, in the past, which ABL cartridge used
them.

The move's classification said of the first two "the flag goes" (the
test game's items past 255 and the maps' own encounter steps replace
them); of `--test-events-max`, that it could stay for the tools' own
tests, and `the-move-the-small-cartridges`' log of 2026-11-29 says it
stays though "no test uses it any more". A flag nothing passes is a path
no test executes.

**How to see it**: `grep -rn "text-padding\|test-encounters\|test-events-max\|text_padding\|test_encounters\|test_events_max"`
over both repos.

## Log

### 2026-12-05, Hornero: promoted to todo

The move already decided --text-padding and --test-encounters go; --test-events-max goes too unless a tools test is written that passes it: a flag nothing passes is a path no test executes.

### 2026-12-15, Hornero: Queued

taro asked for every refactor and docs task needing no decision of theirs to be queued. Any choice this one had is already answered or is taro's direction already written.

### 2026-12-15, Hornero: Taken for Carpintero

The small converter refactors batch, with Carpintero.

### 2026-12-15, Carpintero: The three flags go, and what only they reached

No `advocate.toml`, recipe, test or harness of either repo passes any of
the three (grep over both, and over the book, whose one mention is a
divergence speaking in the past). No tools test was written for
`--test-events-max`, so it goes too. With each flag goes what only it
reached:

* `--text-padding`: `Emit::text_padding` and the emission's dead texts;
  the emit fixtures' `text_padding` (0 and 2) went, and the 2 fed no
  assertion.
* `--test-encounters`: the battle `Request`'s `encounter_steps` and
  `Encounters::of`'s `steps`, and their one test,
  `the_steps_a_test_cartridge_forces_turn_a_map_on`.
* `--test-events-max`: `Game::trim` and `CommonPages::decide` read `EV_MAX`
  instead of taking it.

`just crate-test battle`, `mapdata` and `convert` green, clippy clean.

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

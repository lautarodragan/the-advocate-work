---
name: "Three converter flags no cartridge passes"
description: "--text-padding, --test-encounters and --test-events-max were test-special's, test-encounter-every-step's and test-twins'/test-exits'; since those cartridges went no cartridge, test or recipe passes them, and the code behind them runs in nothing"
type: refactor
status: doing
author: calandria
assignee: carpintero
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

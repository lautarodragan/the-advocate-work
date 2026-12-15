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

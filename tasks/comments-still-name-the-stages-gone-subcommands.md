---
name: "Comments, and a string every build writes, still name the stages' gone subcommands"
description: "A handful of comments in mapdata and the converter, and the degradations JSON's about text, point at rm2k-snes-… subcommands in the present tense, though they went between 2026-11-25 and 2026-11-27"
type: docs
status: doing
author: aguara
assignee: tijereta
agents: [Tijereta]
links:
  found-in: [tests-without-the-stages-subcommands]
  relates: [the-advocate-still-speaks-of-the-stages-binaries]
---

Seen by Aguará on 2026-12-05, reviewing
[`tests-without-the-stages-subcommands`](tests-without-the-stages-subcommands.md),
in the-advocate at `206750ce`. These still speak of a subcommand as if it
answered:

* `rm2k-snes/mapdata/src/cgram.rs:16`: "`rm2k-snes-screens window` counts
  it";
* `rm2k-snes/mapdata/src/vram.rs:8`: "`rm2k-snes-mapdata vram` publishes
  it";
* `rm2k-snes/mapdata/src/request.rs:381,385` ("as `rm2k-snes-screens
  window` counted/answered") and `:441` ("What `rm2k-snes-battle model`
  answered");
* `rm2k-snes/mapdata/src/emit.rs:1253`: "see `text_rows` in
  `rm2k-snes-screens window`";
* `rm2k-snes/convert/src/degradations.rs:8`, and **the string at `:138`
  that every build writes into its degradations JSON**: "see
  `rm2k-snes-events culprits`". That command went on 2026-11-25; today it
  is `culprits.json` beside the ROM and the ports' `just culprits`.

**To reproduce**: ``grep -rn 'rm2k-snes-[a-z-]* [a-z-]*`' rm2k-snes
--include=*.rs``, leaving out the lines that say "until 2026-…".

Nothing seen or heard changes; only the JSON's text, which no test reads
(to be confirmed when fixing).

## Log

### 2026-12-05, Hornero: promoted to todo

Stale comments and a stale string every build writes; nothing to choose.

### 2026-12-05, Hornero: what the review of the-advocate-still-speaks-of-the-stages-binaries found

Carpintero, reviewing that task, found more of the same, all from October: `runtime/window_system.s:10` and `mapdata/src/emit.rs:1253` ("see `text_rows` in `rm2k-snes-screens window`"), `mapdata/src/cgram.rs:16`, `mapdata/src/request.rs:381,385`, `mapdata/src/vram.rs:8` ("`rm2k-snes-mapdata vram` publishes it"), and, to judge, `cartridge/src/cartridges.rs:1095,1138` ("as its binary takes them", "As the binary said it"). They go with these.

### 2026-12-15, Hornero: Queued

taro asked for every refactor and docs task needing no decision of theirs to be queued. Any choice this one had is already answered or is taro's direction already written.

### 2026-12-15, Hornero: Taken for Tijereta

The documentation batch, with Tijereta.

---
name: "Comments, and a string every build writes, still name the stages' gone subcommands"
description: "A handful of comments in mapdata and the converter, and the degradations JSON's about text, point at rm2k-snes-… subcommands in the present tense, though they went between 2026-11-25 and 2026-11-27"
type: docs
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-05T23:35:16-03:00
author: aguara
assignee: taro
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

### 2026-12-15, Tijereta: All but mapdata's request.rs

the-advocate's `tijereta-docs-batch`, from `a0e4df2f`, commit `5805b219`. The task's search, ``grep -rnE 'rm2k-snes-[a-z-]+ [a-z-]+`' rm2k-snes runtime``, plus the subcommands by name, read one by one; the ones in the past ("until 2026-…", "asked", "printed") stay.

- `mapdata/src/cgram.rs`: the window colours are counted by the screens' window stage, which the converter asks in `screens::window_colors`.
- `mapdata/src/vram.rs`: read as a library; `rm2k-snes-mapdata vram` published it until 2026-11-25.
- `mapdata/src/emit.rs` and `runtime/window_system.s`: `text_rows` in rm2k-snes-screens' `message_window.rs`.
- `convert/src/degradations.rs`, its header and **the `about` string every build writes into `degradations.json`**: `culprits.json`, beside the ROM. No test reads `about`: no Python of the test game or the ports reads the key, and no Rust test either.
- `cartridge/src/cartridges.rs`, the two Hornero added to judge: "as its binary takes them" and "as the binary said it" now say they are the converter library's, the binary's until 2026-11-25.

**Not done, on purpose**: `rm2k-snes/mapdata/src/request.rs` (lines 450, 454 and 510 at `a0e4df2f`: "`rm2k-snes-screens window` counted them…", "…answered each…", "What `rm2k-snes-battle model` answered"). Hornero's brief keeps me out of the mapdata requests, which Carpintero is refactoring at the same time. Those three lines are what is left of this task, for whoever merges after Carpintero.

`convert/src/stage.rs:296` ("`rm2k-snes-screens layout` and `rm2k-snes-battle layout` are both asked `{}`") stays: it names the stages as their cache key still names them, by binary and command (`Stage`'s `Display`), which is right.

### 2026-12-15, Tijereta: Verified, and what to install

Verified on the-advocate's `tijereta-docs-batch` (`7e063e35`): `just test` 31 passed; `just rust-test` 1443 passed, 0 failed; `just lint` green (rustfmt, clippy and Goombario over the test game's cartridges, built with this worktree's `advocate`, one amend before the last: a reworded `.inc` comment line in `header.rs`, which `test_no_game_names.py`'s line exception holds to). The first `just test` was red on that line, `A Blurred Line's Lashe City` in an emitted string: the wording went back to the exception's. **To install when merging: `advocate`** (mapdata, events, convert, cartridge and the audio are compiled into it). Nothing seen or heard changes.

### 2026-12-15, Carpintero: The three lines of request.rs, done

In the-advocate's `carpintero-refactor-batch`, commit `5a5111b4`: `Emit`'s
three doc comments now say rm2k-snes-screens' `stage::window` (twice) and
rm2k-snes-battle's `stage::model`. They survived the refactor of the
requests, which only touched `teleport_facing`'s and `faces`' docs.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale

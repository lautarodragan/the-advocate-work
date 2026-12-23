---
name: "The runtime cites events.py, a file of ABL's harness"
description: "Some thirty comments in the-advocate's runtime/, the emission's header and the audio's emit.rs send the reader to `X in events.py` for a why: that file is `abl/tests/harness/events.py` in the private ports, and four of the names cited are not in it any more"
type: docs
game: advocate
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-05T23:36:09-03:00
author: carpintero
assignee: taro
agents: [Tijereta]
links:
  found-in: [the-python-s-last-traces-in-the-tools]
  relates: [names-still-in-spanish-in-the-code]
  found: [abl-s-events-py-keeps-notes-the-tools-now-hold]
---

Seen by Carpintero on 2026-12-05, reviewing
[`the-python-s-last-traces-in-the-tools`](the-python-s-last-traces-in-the-tools.md)
at the-advocate `206750ce` and the ports `31bc8e74`. That task left these
citations "Not done" on purpose —"moving them to the event crate is the
job its docstring describes"—, and no task holds that job.

**What is seen**: `grep -rn "events\.py" runtime rm2k-snes --include=*.s
--include=*.rs` in the-advocate gives 33 lines; about 30 send the reader
to a note there in the present tense —`runtime/interpreter_keys_and_waits.s:12`
"OP_KEY in events.py, which is where the reason lives",
`runtime/rain.s:6`, `runtime/variables.s:41`, `runtime/party.s:270`,
`rm2k-snes/mapdata/src/emit/header.rs` 150-302 (which goes into every
`mapdata.inc`), `rm2k-snes/rm2k-snes-audio/src/emit.rs:536`…—. The file is
`abl/tests/harness/events.py` in the-advocate-ports, a private repo, while
the-advocate is public and its tools know nothing of a game.

Four of the names cited are not in that file today (`grep -c`):
`PASO_POR_VELOCIDAD` (`runtime/bank1.s:85`), `RUTA_DIAGONALES`
(`runtime/bank1.s:172`), `VAR_RANURA_MAX` (`runtime/variables.s:47`) and
`ENC_SEED` (`emit/header.rs:228`): the first three are Spanish names from
before the move to English.

The file's own docstring says the notes stay there "until those citations
point at the crate, … with its copy there".

## Log

### 2026-12-05, Hornero: promoted to todo

A public repo citing a private file, four of the names gone: the citations point to what holds the value in the-advocate. Nothing to choose.

### 2026-12-15, Hornero: Queued

taro asked for every refactor and docs task needing no decision of theirs to be queued. Any choice this one had is already answered or is taro's direction already written.

### 2026-12-15, Hornero: Taken for Tijereta

The documentation batch, with Tijereta.

### 2026-12-15, Tijereta: Every citation points into the-advocate

the-advocate's `tijereta-docs-batch`, commit `7e063e35`, from `a0e4df2f`. Every `events.py` in `runtime/` and `rm2k-snes/` read in its context, and its note in `abl/tests/harness/events.py` (the ports at `3169a69c`) against what the crates hold today:

- **To the compiler, rm2k-snes-events**, whose copies are already there and newer than events.py's (events.py still says `VAR_CHARACTER`'s 4 and 5 do not compile; they do since 2026-10-11): OP_KEY's waiting form twice (the `KeyInputProc` arm, `interpreter_keys_and_waits.s`), the skill slots (`skills` in `indices.rs`: `interpreter_conditions.s`, `far_ram.s`), `OP_PLACE_VAR` (`interpreter_movement.s`), `OP_ACTOR_SPRITE` (`interpreter_party.s`, `party.s`), `compile_animation` (`interpreter_effects.s`), `VAR_REFRESH` (`variables.s` and the header), the `ChangeItems` arm, `VAR_CHARACTER`, `VAR_ACTOR`, `variables` and the `ControlVars` arm, and `ChangeScreenTransitions` (the header); `Songs` (the audio's `emit.rs`).
- **To rm2k-snes-mapdata's `engine.rs`**: `PAUSE_FRAMES`, `FRAMES_PER_CELL`, `ENC_SEED`; and the teleport fade's why —35 + 35 frames in RM2k, the 68 the RPG_RT shows, the 24-tick ramp and the black the map loads in— copied from events.py into `FADE_TOTAL`'s doc, which had one line. The module's docstring no longer says the long comments are in events.py.
- **Beside the line, in the runtime**: the rain's model in `rain.s`'s header (checked against `rain_tick`, `rain_oam`, `engine.rs`'s `RAIN_*` and wally's `RAIN_COLORS`), and the compiler's `WeatherEffects` arm points there; the step per speed in `bank1.s` (`1 << (1 + GetMoveSpeed())`), and `chipset_animation.s` points to it; the diagonals in `bank1.s`, RM2k's moves 4 to 7, with `known` in `route.rs`. `random_next` in `variables.s` is the same step as `next_random` in rm2k-snes-battle's `simulate.rs`; `far_ram.s` names `random_next`.
- **The four names gone from events.py**, found with `git log -S` in the-advocate: `PASO_POR_VELOCIDAD` became `STEP_PER_SPEED` (now `bank1.s`'s own why); `RUTA_DIAGONALES` became `ROUTE_DIAGONALS`, deleted in `1487129f` with the Python compiler (now `known` in `route.rs`); `VAR_RANURA_MAX`, the seven-bit slot, is `VAR_REFRESH`'s doc for its history and `VAR_SLOT_MAX` for today; `ENC_SEED` is in `engine.rs` and its one line was already in the header.
- Also: `pages.rs` stops sending to "`TURN` in the converter's events.py"; the header's `rom/src/interpreter_keys_and_waits.s` is `runtime/`; its `CELL_Y` points to `op_cell_test`.

What stays: `compile.rs`'s `git show 1487129f^:tools/port/events.py`, a file of this repo's own history, and `engine.rs`'s "until 2026-10-01". `grep -rn "events\.py" runtime rm2k-snes` gives only those and `troops.rs`'s past `test_troop_events.py`.

The ports' `events.py` keeps its notes: its docstring says they stay "until those citations point at the crate", which they now do. Trimming them is the ports' and is left as a draft, [`abl-s-events-py-keeps-notes-the-tools-now-hold`](abl-s-events-py-keeps-notes-the-tools-now-hold.md).

**No ROM changes, measured** for the whole batch's the-advocate side (this commit, `5805b219` and `3f8124ba`): the test game built with `just install-local .local-tools advocate` and `SOUNDFONT=FluidR3_GM.sf2 just -f test-game/justfile build`, at `a0e4df2f`'s runtime (before) and with the three commits (after); `advocate compare` on all fourteen cartridges —`release` and the thirteen of `tests/`—: each "equal byte for byte but for the id … and the header's checksum", and "the .msu equal byte for byte".

### 2026-12-15, Tijereta: Verified, and what to install

Verified on the-advocate's `tijereta-docs-batch` (`7e063e35`): `just test` 31 passed; `just rust-test` 1443 passed, 0 failed; `just lint` green (rustfmt, clippy and Goombario over the test game's cartridges, built with this worktree's `advocate`, one amend before the last: a reworded `.inc` comment line in `header.rs`, which `test_no_game_names.py`'s line exception holds to). The first `just test` was red on that line, `A Blurred Line's Lashe City` in an emitted string: the wording went back to the exception's. **To install when merging: `advocate`** (mapdata, events, convert, cartridge and the audio are compiled into it). Nothing seen or heard changes.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale

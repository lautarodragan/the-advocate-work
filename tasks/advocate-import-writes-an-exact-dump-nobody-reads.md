---
name: "advocate import writes an exact dump nobody reads"
description: "Since export packs data/ itself, build/exact/ serves only import's own round-trip check; taro: drop both, and let a test do the round trip"
type: tooling
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-12T19:17:14-03:00
assignee: taro
author: hornero
agents: [Mulita]
---

Since [`advocate-export-cannot-write-back-a-port-s-data`](advocate-export-cannot-write-back-a-port-s-data.md)
(Mulita, 2026-12-12) `advocate export` packs a port's `data/` —the
resolved view— to the same bytes as the exact dump, so nothing reads
`build/exact/` but `advocate import` itself, which packs it back and
compares it with the game ("the exact dump packs back to the game byte
for byte"). taro, on 2026-12-12:

> Oki. Entonces, creale una tarea para sacar build/exact. Y no hace falta que el `import` haga el chequeo, tampoco. Eso tiene sentido como test — podemos tener una prueba en CI que haga un `import` y luego un `export`. Supongo que podríamos hacerlo sobre el juego de prueba, aunque la prueba sería lo opuesto: primero `export` y luego `import`.

What to do:

- `advocate import` writes only `data/`: no `--exact`, no `build/exact/`,
  no round-trip check. Ditto's `unpack` writes the resolved view alone
  (`dump.rs` in the-advocate); whether Ditto keeps *writing* the exact view
  for anything —its own tests, `rm2k-snes-audio`'s `stage.rs` test that
  unpacks both— is measured, not assumed.
- **Ditto keeps reading the exact view**: the test game's `src/` is an
  exact dump written by hand, which `advocate export` takes.
- **The round trip becomes a test that runs in CI**, on the test game:
  `src/` exported, imported, exported again, the RM2k files equal byte for
  byte; and imported `data/` equal to a second import. As a Rust test in
  the `advocate` crate calling the library, not the binary: taro's of
  2026-11-25 is that no test runs a binary of ours, which is why the check
  went into `import` then (the comment over `game` in `test-game/justfile`
  says the history, and changes with this). Mulita's `through_the_editor`
  tests in `export.rs` already do it for a port's `data/` given
  `EXPORT_DATA`/`EXPORT_GAME`; this one needs no variable.
- What a port's `just dump` loses: today import checks that Ditto reads
  what *RPG Maker* wrote, on each port's game. After this, Ditto's corpus
  tests (`DITTO_CORPUS`) are what checks it, and they run only by hand.
  Said in the book where `just dump` and the corpus tests are.
- `build/exact` out of `test-game/justfile`, the ports' `game.just`,
  `.gitignore`s, the book (`tools.md`, `pipeline.md`), AGENTS.md if it
  names it.

## Log

### 2026-12-12, Hornero: opened

From taro's word, to todo.

### 2026-12-12, Hornero: queued

Queued by taro's word. The three import tasks go to one agent, one after the other, since they touch the same files (import.rs, images.rs, export.rs).

### 2026-12-12, Hornero: taken for Mulita

Taken for Mulita with the other two import tasks, in this order: file modes, the project, the exact dump; from the-advocate 4023d3b1.

### 2026-12-12, Mulita: build/exact and import's check out, the round trip a test

On `mulita-import`: the-advocate `54b070cf` (main merged after,
`824343a4`), ports `970f11d5`, docs `9144e45`.

#### Measured first: who writes the exact view

`ditto::dump::unpack` was called with both outputs by import, by
`export.rs`'s test helper, by `rm2k-snes-audio`'s `stage.rs` test and by
Ditto's own tests. The audio test and the export helper read only the
resolved view. **Ditto's tests are the only ones that need the exact view
written**: `tests/library.rs` holds the two views to reading into the
same values and to sorted keys, and `tests/directory_dump.rs` packs a
corpus game back from each view and compares it byte for byte —that is
what keeps the exact dump, the test game's `src/`, packing right—. So:

- `unpack(game, resolved)` writes the resolved view alone;
  `unpack_views(game, exact, resolved)` writes both from one read, for
  those tests. `round_trip` had import as its one caller and went, with
  its own test.
- `advocate import`: no `--exact`, no `build/exact/`, no check. Its
  library half is `import::import(game, data)`, which export's tests call
  too.

#### The round trip, a test

`the_test_game_comes_back_through_the_editor` in
`rm2k-snes/advocate/src/export.rs`, no variable needed: `test-game/src`
exported, imported, exported again, the RPG Maker files equal byte for
byte by name; and a second import equal to the first `data/`. Shown red
with `import::import` made to drop `maps/Map0002.json`. It runs in CI with
the crate's tests.

Also run by hand: Ditto's `directory_dump` with `DITTO_CORPUS` on El
Dorado and on ABL unzipped (green), and `through_the_editor` with
`EXPORT_DATA`/`EXPORT_GAME` on El Dorado (green, 13 files byte for byte).

#### What `just dump` stops checking

That Ditto reads what RPG Maker wrote, on each port's game every time
`data/` was written. Now only Ditto's corpus tests check it, by hand. Said
in the book's `testing.md` ("The dump's round trip"), in `game.just`'s
comment over `dump`, and in ABL's `data/README.md`.

#### Edited

`test-game/justfile` (no `build/exact`, the history over `game`),
`test-game/README.md`, Ditto's README and `dump.rs` docs, `main.rs`'s
usage; ports: `game.just` (`dump DIR` without `EXACT`), `.gitignore`'s
comment, ABL's `README.md`, `data/README.md` and `tests/harness/lcf.py`'s
docstring; the book: `testing.md`, `pipeline.md`, `tools.md`, the decision
`data-is-the-resolved-view.md` (a dated parenthesis), ABL's port page.
The research pages and `progress/the-test-game.md` are dated history and
were left. AGENTS.md does not name `build/exact`.

#### What is lost, not fixed

The test game's README described drawing in the editor and copying the
exact dump `import` left into `src/` by hand. Now what comes back is
`build/data/`, the resolved view: Ditto reads it the same in `src/`, but
every field at its default comes written, to trim by hand. The README
says so.

### 2026-12-12, Mulita: verified with the branch's tools

On the-advocate `824343a4` (the three tasks, Hurón's merge in), ports
`970f11d5` (main `02552389` in), docs `9144e45` (main in), with
`.local-tools` of that the-advocate:

- `cargo fmt --check`, `SOUNDFONT=…/FluidR3_GM.sf2 just lint` (clippy and
  Goombario): green.
- `just test` (31), `just rust-test` with the Microsoft GS SoundFont
  (the audio crate's envelopes want it; with FluidR3 one of them fails,
  as on main): green.
- `just test-game`: 1689 passed, 53 skipped, 1 xfailed. Its `build/` has
  no `exact/`.
- Ports `just build` and `just boot`: 262 passed. ABL `just build` and
  `just tests`: 659 passed, 2 skipped; `abl.sfc` sha256 `04041c157fd462fb…`.
- `advocate compare` of the ten ports' release ROMs against main's,
  built with the global tools in a worktree of ports main: all ten equal
  byte for byte but the id and the checksum, and each `.msu` up to its
  tail.
- Every port's `just dump` with the branch's tools gives the same `data/`
  as main's tools give in that other worktree (`diff -r`: only ABL's
  `data/README.md`, edited here), with no executable file and no mode
  change; main's dump still passed its round trip on all ten.
- From a directory with no `advocate.toml`, `advocate import --game-dir
  el-dorado.zip --data … --cache …` imports; without `--data`/`--cache`
  it says which flags stand in for the project.

**What no test covers**: the `.zip` branch of task 2 —a zip game without
`--cache` asking for the project, with it not— was run by hand only; the
tests import a directory. The mode fix is tested for the execute bit
only, on unix. Export over a game file that already exists keeps that
file's mode, untested and on purpose. That Ditto reads what RPG Maker
wrote is now only Ditto's corpus tests', by hand.

### 2026-12-12, Mulita: to install when merging

For the three import tasks, when merging `mulita-import`: `just install advocate`, from the-advocate; nothing else reaches a binary. Ports and docs branches are also `mulita-import`.

### 2026-12-12, Hornero: merged and verified

Merged: the-advocate a6656ba8, ports 6afb7b34, docs 8375821. Verified on the merged tree with its advocate installed: cargo fmt --check, just test, crate tests of ditto, project and advocate, just lint, just test-game (1689 passed, 53 skipped, 1 xfailed), the ports' just build and just boot (262), ABL's just tests (659, 2 skipped).

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale

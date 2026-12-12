---
name: "advocate import writes an exact dump nobody reads"
description: "Since export packs data/ itself, build/exact/ serves only import's own round-trip check; taro: drop both, and let a test do the round trip"
type: tooling
status: doing
assignee: mulita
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

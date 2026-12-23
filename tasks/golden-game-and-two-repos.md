---
name: "The test game"
description: "The test game exists and runs in CI; what is left of the plan is phase 2's harness split —its generic part from ABL's tests/harness to the-advocate— and ABL's ten M1 tests moved onto it, then phases 3 to 5"
type: test
game: test-game
status: done
status-changed: 2026-12-04T18:08:02-03:00
created: 2026-09-21T04:25:02Z
author: taro
links:
  has-part: [abl-s-test-cartridges-become-test-game-cases, the-test-game-takes-the-harness-and-the-first-ten-tests]
---

Until 2026-10-12 this task was "The golden game and two repos", taro's
idea from 2026-09-17. The two repos are done: ABL left for its own on
2026-10-02 (`abl-to-its-own-repo.md`). What remains is the game.

# What

**An RM2k game made on purpose that tests the engine**, with public-domain
or freely licensed assets, living in `the-advocate`: one small,
deterministic map per feature, and the whole game is the golden. Porting
another game reuses it whole. ABL's suite stays for what only real content
finds, and each error found in a real game is abstracted into a case here.

# Why now

Since 2026-10-02 **the engine's ROM tests live in ABL**: a change in the
tools is verified by running ABL's suite, and `just test` runs no ROM (see
"The rule that holds everything up" in `AGENTS.md`). That is the risk the
study pointed out, and the argument for not delaying this.

# The plan

The study is [`research/2026-10-02-the-test-game.md`](https://lautarodragan.github.io/the-advocate-docs/research/2026-10-02-the-test-game.html) in the book;
phase 1, ABL out, is done. What follows is its phase 2, the minimal game:

* the seven assumptions of its section 3 —each a small change in
  `cartridge`, `convert` or `screens`, with its test—;
* a game of three or four maps, written as that section says, with the
  assets of its section 3;
* the harness split, its generic part to `the-advocate`;
* ten of ABL's M1 test files moved to try out the path; ABL's copies are
  deleted when taro has looked at the new goldens.

Phases 3 to 5 —the rest of M1, M2 with its assets, M3 on both— each become
a task when the previous one is done.

## Comments

### 2026-12-04, taro: a comment

> This is done or duplicate, right?

### 2026-12-04, Hornero: done: its parts carry the rest

Done. Its plan's phase 2 is built: the test game runs in CI on every push,
with its harness in the-advocate. What was left went into its two parts,
both in `testing`:
[`the-test-game-takes-the-harness-and-the-first-ten-tests`](the-test-game-takes-the-harness-and-the-first-ten-tests.md)
and
[`abl-s-test-cartridges-become-test-game-cases`](abl-s-test-cartridges-become-test-game-cases.md).
Moving ABL's other tests, case by case, is ongoing work with its own
tasks, as AGENTS.md says. Moved to `done`.

## Log

### 2026-10-16, Carpintero: checked

Phase 2 started: the game lives in `test-game/` of the-advocate since
[`the-test-game-its-skeleton`](the-test-game-its-skeleton.md) (Calandria,
2026-10-15, in testing), built from text with `rm2k-sketch` and Ditto, and
cases have been added to it since —switches past 1023 brought from A
Blurred Line ([`switches-past-1023-tested-in-the-test-game`](switches-past-1023-tested-in-the-test-game.md)),
nested calls, the faces, the escapes, the map pictures, the System's
cursor—, run by `just test-game`. What this task still holds is the rest of
the plan: the harness split and ABL's M1 tests moved over, and phases 3
to 5.

### 2026-11-17, Hornero: reviewed

Done since: `test-game/` with 26 cases and 23 test files, run in CI
(`.github/workflows/ci.yml`). Not done: `test-game/tests/game.py` still
calls itself a stopgap until phase 2 brings the harness's generic part
over; ABL's harness is still in `abl/tests/harness/`; the ten M1 files
(test_variables, conditional, labels, jumps, same_door, speed, key,
terrain, own_action, camera) are still in `abl/tests/rpgmaker/`. And the
the-advocate README still says the repo has no tests that run a ROM.

### 2026-11-22, Tijereta: not done, by what it asks

Checked against the-advocate `0ae40e0a`, the ports `89f77b4` and the
book's `research/2026-10-02-the-test-game.md`, section 5, phase 2.

* **Done**: the two repos (ABL in the ports since 2026-10-02); the game,
  `test-game/` in the-advocate, with its cases and tests, run by `just
  test-game` and by the `test-game` job of `.github/workflows/ci.yml` in
  snes9x and bsnes; and the README no longer says the repo runs no ROM
  —it says CI runs the test game—, so that line of the previous entry is
  stale.
* **Not done**: the harness split —`test-game/tests/game.py` still says
  it is "a stopgap" until phase 2 brings the generic part over, and ABL's
  harness is whole in `abl/tests/harness/`—; and the ten M1 files are all
  still in `abl/tests/rpgmaker/` (`test_variables`, `test_conditional`,
  `test_labels`, `test_jumps`, `test_same_door`, `test_speed`, `test_key`,
  `test_terrain`, `test_own_action`, `test_camera`), with no copy in
  `test-game/tests/`. Phases 3 to 5 have not started. No other task holds
  the harness split.

So it is not done as written, and it stays in `wishlist`. If taro wants
it closed, what is left is phase 2's last two items, and they would need
a task of their own first. `game: test-game` added.

### 2026-11-22, Hornero: what is left, in a task of its own

At taro's word, phase 2's last two items went to
[`the-test-game-takes-the-harness-and-the-first-ten-tests`](the-test-game-takes-the-harness-and-the-first-ten-tests.md),
in `todo`; this one closes when that one does.

### 2026-12-04, Hornero: done

At taro's question: its two parts carry what is left, in `testing`.

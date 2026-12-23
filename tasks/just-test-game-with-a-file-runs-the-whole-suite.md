---
name: "`just test-game` with a file runs the whole suite"
description: "The test game's `test` recipe is `pytest tests {{args}}`: a file passed to it is collected on top of all of `tests/`, so `just test-game tests/test_x.py` runs every case, and a `-k` with spaces is split into paths"
type: bug
game: test-game
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-04T19:32:26-03:00
author: calandria
assignee: taro
agents: [Carpintero]
links:
  found-in: [a-heal-from-the-menu-rolls-on-uninitialised-ram]
---

Seen by Calandria on 2026-12-04, on the-advocate `28a430d7`, doing
[`a-heal-from-the-menu-rolls-on-uninitialised-ram`](a-heal-from-the-menu-rolls-on-uninitialised-ram.md).

`test-game/justfile`'s `test` recipe, which the root's `just test-game`
calls, is `pytest tests {{args}}` (since `b11370e9`, the test game's
first commit). Two things follow:

* **A file or folder passed to it does not narrow the run**: `tests` is
  always there, and pytest collects both. From `test-game/`, `pytest
  tests tests/test_timer.py --collect-only -q` collects 1612 tests, and
  `pytest tests/test_timer.py --collect-only -q` 6. So `just test-game
  tests/test_x.py` runs the whole suite —some fifty minutes on this
  machine—, and only a `-k` narrows it, by name across every file.
* **`{{args}}` is not quoted**: `just test-game tests/test_skills_menu.py
  -k "healed or heals_in"` reaches pytest as `-k healed or heals_in`, and
  pytest says "file or directory not found: or".

The roster's "widen the test run step by step" asks for exactly this on
the test game, and a task already cites a run that way
([`the-screen-letters-battle-missed-its-commands-once-in-bsnes`](the-screen-letters-battle-missed-its-commands-once-in-bsnes.md),
`just test-game tests/test_screen_letters.py -k battle`): that one ran
every case named `battle` in the suite. What Calandria did instead: `just
build` in `test-game/`, then `pytest` there with the local tools first in
the `PATH`.

How to reproduce: in `test-game/`, `just test tests/test_timer.py` and
watch the count pytest collects.

## Log

### 2026-12-04, Calandria: written

Found while showing the heal's new test red; not fixed, it is not part of
the three tasks.

### 2026-12-04, Hornero: promoted to `todo`

Promoted by Hornero: seen by Hornero too today (`just test-game -rfEs
tests/x.py` ran the whole suite); a recipe bug, the fix not in doubt.

### 2026-12-15, hornero: Taken by Carpintero

Taken by Carpintero, in a series of engine fixes taro asked for on 2026-12-15 (all the existing bugs and missing features of the engine, leaving the hardware limits aside for now), one after the other from the-advocate's local main 26846bf1.

### 2026-12-15, carpintero: Fixed: a path narrows the run, each argument whole

On the-advocate `carpintero-fixes` (from `26846bf1`), commit `3279db8f`.

* `test-game/justfile`'s `test` passes `tests` only when no argument names a path —one that exists, or a test id's `path::name`—, and hands every argument on as `"$@"`.
* The root's `test-game` and `test` hand theirs on as `"$@"` too; both justfiles `set positional-arguments` (the recipe attribute is newer than Ubuntu 24.04's `just`, which CI installs).
* `tests/test_test_game_justfile.py`, in the tools' tests (`just test`): each recipe run with `--no-deps` against a fake `pytest` or `just` that writes down its arguments. Five tests, all red before the change, green after.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale

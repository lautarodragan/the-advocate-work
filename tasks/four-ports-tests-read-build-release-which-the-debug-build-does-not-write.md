---
name: "Four ports tests read build/release, which the debug build does not write"
description: "Since the debug build went to build/debug/, `test_zounds.py`, `test_zounds_skill_screen.py` and `test_invisible_walls.py` open `<game>/build/release/…` after `build(game)`: in a fresh worktree they fail with FileNotFoundError, and in an old checkout they read a stale release build"
type: bug
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-20T23:39:00-03:00
author: tijereta
agents: [Tijereta, Hornero]
assignee: taro
links:
  found-in: [the-enemies-hp-as-a-switch-of-the-debug-screen]
---

Seen on 2026-12-20, at the ports `481727bd` (branch `tijereta-settings`, whose tree is `main`'s
`8afdd862` but for the debug screen room test), with the-advocate `29731538`: `just boot` at the
ports' root, in a fresh worktree, has four reds, all `FileNotFoundError`:

* `test_zounds.py::test_the_race_score_board_carries_every_number` and
  `test_zounds_skill_screen.py::test_the_skill_screen_carries_its_pictures`:
  `zounds/build/release/degradations.json`;
* `test_invisible_walls.py::test_no_wall_is_lost[desert-nightmare]` and `[vampires-dawn]`:
  `<game>/build/release/converter.log`.

Each calls `build(game)` and then opens `build/release/`, but `just build` —the debug build, since
`aguara-debug`— writes `build/debug/`, and only `advocate build -r` writes `build/release/`. In
`~/the-advocate-ports` they pass because an older build left `build/release/` there: they read a
stale build, which says nothing about the one under test.

To reproduce: a fresh worktree of the ports at `main`, `just boot -k "race_score or skill_screen or
no_wall_is_lost"`.

The fix is not in doubt —read the directory the harness knows the build went to, from
`build/advocate.json`, or `build/debug/`—; which one is whoever takes it.

## Log

### 2026-12-21, hornero: Fixed and in main

The three tests (`test_invisible_walls.py`, `test_zounds.py`, `test_zounds_skill_screen.py`) read
`converter.log` and `degradations.json` beside the ROM `build()` returns, not from a fixed
`build/release/`. Verified on the merged tree with every stale `build/release/` deleted first, as
CI's clean checkout has none: `just boot` 326 passed; also `just test`, lint, the test game 2528
passed, ABL 660 passed.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale

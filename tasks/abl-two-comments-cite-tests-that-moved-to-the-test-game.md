---
name: "ABL: two comments cite tests that moved to the test game"
description: "test_scenes_golden.py's docstring says the talk family is in tests/rpgmaker/test_talk_golden.py, and test_debug_map.py sends to test_map_permissions.py: both files left ABL on 2026-11-30 for the test game"
type: docs
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-05T23:36:05-03:00
author: calandria
assignee: taro
agents: [Tijereta]
---

Seen reading the ports at `31bc8e74` while reviewing the B twins
([`the-b-twins-pictures-panoramas-and-talk`](the-b-twins-pictures-panoramas-and-talk.md),
[`the-b-twins-sound-and-parallel-commons`](the-b-twins-sound-and-parallel-commons.md)):

* `abl/tests/abl/test_scenes_golden.py:24-26`: "The `talk` family runs with
  this same harness and is in `tests/rpgmaker/test_talk_golden.py`". That
  file and its `talk-*` cases left in the ports' `b907b37f`; the Tram
  Officer's call is the test game's `test_nested_calls.py`. Mulita's log
  left it "for others", with no task.
* `abl/tests/abl/test_debug_map.py:461`: "—see `test_map_permissions.py`—",
  a file ABL no longer has; the rule is now the test game's
  `tests/test_map_permissions.py`, in the-advocate.

`grep -rn "test_talk_golden\|test_map_permissions" abl/tests` finds both.

## Log

### 2026-12-05, Hornero: promoted to todo

Stale comments; nothing to choose.

### 2026-12-15, Hornero: Queued

taro asked for every refactor and docs task needing no decision of theirs to be queued. Any choice this one had is already answered or is taro's direction already written.

### 2026-12-15, Hornero: Taken for Tijereta

The documentation batch, with Tijereta.

### 2026-12-15, Tijereta: The two comments and four more of the same kind

The ports' `tijereta-docs-batch`, from `3169a69c`, three commits, comments and one dead constant:

- `14d10bab`: the two the task names —`test_scenes_golden.py`'s talk family, now the test game's `test_nested_calls.py` and `test_tramway.py` (`b907b37f`); `test_debug_map.py`'s `test_map_permissions.py`, now the test game's (`2ccf9505`)— and two more the same search found: `test_title_golden.py` sent to `test_battle_golden.py` for its harness (gone in `4750981a`), now `power_on` and `run_hardware` in `harness/suite.py`; `test_cores.py`'s twin of `test_number.py` is the test game's `test_input_number.py` (`5a1ff028`).
- `b9984a40`: `harness/battle.py`'s `ARDEN = 15` and its comment, which sent the reader to `test_experience_drawing.py` (gone in `2a051939`); nothing imports `battle.ARDEN` —the playthroughs take `stretch_sorbe`'s—.

The search: every `test_*.py` named in `abl/tests` and the ports' `tests/`, against the `.py` files of both repos. The rest it finds name their files in the past ("until 2026-…"), or are examples (`test_foo.py`).

- `9950dc48`: the ports' root `tests/test_walkers.py` said ABL's `tests/abl/test_walkers.py` "walks" the pacers; it went in `8594bfe1`, now said in the past.

Verified: ABL's `just tests` in this worktree of the ports, with the global tools (nothing of the-advocate reaches ABL here), 659 passed and 2 skipped; `abl.sfc` sha256 `bcb4b34b…`. The ports' root tests were not run: only a docstring changed there.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale

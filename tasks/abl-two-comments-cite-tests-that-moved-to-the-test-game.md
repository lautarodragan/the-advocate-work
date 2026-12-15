---
name: "ABL: two comments cite tests that moved to the test game"
description: "test_scenes_golden.py's docstring says the talk family is in tests/rpgmaker/test_talk_golden.py, and test_debug_map.py sends to test_map_permissions.py: both files left ABL on 2026-11-30 for the test game"
type: docs
status: doing
author: calandria
assignee: tijereta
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

---
name: "A fresh checkout's `just tests` asks for pytest-xdist"
description: "In a ports checkout with no build yet, ABL's `just tests` stops before building, saying pytest-xdist is missing when it is installed: `_xdist` asks pytest for its help, and the conftest refuses without `build/advocate.json`"
type: bug
status: cancelled
status-changed: 2026-11-30T16:17:47-03:00
created: 2026-11-30T15:47:23-03:00
assignee: taro
agents: [huron]
author: huron
links:
  found-in: [the-pages-the-msu-kiosk]
  duplicates: [the-xdist-check-hides-why-pytest-failed]
---

Seen by Hurón on 2026-11-30, doing
[`the-pages-the-msu-kiosk`](the-pages-the-msu-kiosk.md), in a new worktree
of the ports at `c6031495`, standing in `abl/`.

**What is seen**: `just tests` exits at once with

    the tests run in parallel with pytest-xdist, and this pytest does not have it.

and pytest-xdist is installed (`python3 -c "import xdist"` works, and the
test game's suite runs with `-n 8`).

**Why**: `_xdist`, in `machine.just`, checks with `pytest -p xdist --help`,
which loads ABL's `tests/conftest.py`; that refuses when
`build/advocate.json` is not there, and `_xdist` runs before `cartridges`
in `tests`' dependencies, so on a checkout that never built the check
always fails and blames xdist. With the variables set by hand pytest says
the real reason: "build/advocate.json is not there".

**How to reproduce**: `git -C ~/the-advocate-ports worktree add <dir>`,
then `just tests` in `<dir>/abl`. `just cartridges` first, and then
`just tests`, works.

**What is not in doubt**: the check has to look at whether the plugin is
installed without loading the suite's conftest —`--noconftest`, or asking
Python for `xdist`—, or run after `cartridges`.

## Log

### 2026-11-30, Hornero: closed as a duplicate

The same check as
[`the-xdist-check-hides-why-pytest-failed`](the-xdist-check-hides-why-pytest-failed.md),
opened on 2026-11-25; the cause found here went there, which is now
`todo`.

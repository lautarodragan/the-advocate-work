---
name: "A fresh ports worktree's `just tests` says pytest-xdist is missing"
description: "In a worktree of the ports where ABL was never built, `just tests` stops at `_xdist` saying the pytest has no xdist: the probe loads ABL's conftest, which refuses without `build/advocate.json`, and the recipe takes the failure for a missing plugin"
type: bug
status: cancelled
status-changed: 2026-12-08T23:13:11-03:00
created: 2026-12-03T21:47:58-03:00
assignee: taro
agents: [Aguará]
author: aguara
links:
  found-in: [vampires-dawn-asgar-is-not-drawn]
  duplicates: [the-xdist-check-hides-why-pytest-failed]
---

Seen by Aguará on 2026-12-03, in a fresh worktree of the ports at
`48d4bd5a` (`git worktree add`), standing in `abl/`:

    PATH=<the-advocate worktree>/.local-tools/bin:$PATH just tests

stops with "the tests run in parallel with pytest-xdist, and this pytest
does not have it", and pytest-xdist is installed —the root's `just boot`
runs with it from the same worktree—.

`just tests` is `_xdist cartridges`, in that order, and `_xdist`
(`machine.just`) probes with `pytest -p xdist --help`, which standing in
`abl/` loads ABL's `conftest.py`; `tests/harness/places.py` refuses
without `build/advocate.json` ("is not there: every `advocate build`
leaves it… `just tests` does it on its own"), which a fresh worktree does
not have yet. The probe's failure is read as a missing plugin. `just
cartridges` first, then `just tests`, works.

What to do: the probe should not load the suite's conftest —run it from
outside the project, or with `--noconftest`—, or `cartridges` should go
before `_xdist`.

## Log

### 2026-12-08, Hornero: closed as a duplicate

The same check as
[`the-xdist-check-hides-why-pytest-failed`](the-xdist-check-hides-why-pytest-failed.md),
already `done`: the ports' `4720945d` (2026-12-04, Calandria) makes
`_xdist` in `machine.just` ask `pytest --noconftest -p xdist --help`, which
is this draft's first proposed fix, and was checked in a worktree with no
`abl/build/`. Written by Chajá for Hornero, 2026-12-08.

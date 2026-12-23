---
name: "The xdist check hides why pytest failed"
description: "machine.just's `_xdist` runs `pytest -p xdist --help` and, if it fails for any reason, says pytest-xdist is not installed; on 2026-11-25 ABL's `just tests` stopped there once, with xdist installed, and passed when run again"
type: bug
status: done
status-changed: 2026-12-04T17:21:51-03:00
created: 2026-11-25T04:27:27-03:00
assignee: taro
agents: [Calandria]
author: hornero
links:
  found-in: [one-advocate-command]
  duplicated-by: [a-fresh-checkout-s-just-tests-asks-for-xdist, a-fresh-port-worktree-s-just-tests-says-xdist-is-missing]
---

Seen by Hornero on 2026-11-25, verifying step 4 of
[`one-advocate-command`](one-advocate-command.md) on the merged tree
(the-advocate `954256bd`, ports `67716e6`): right after `just install
advocate`, the-advocate's suites and the ports' `just boot`, ABL's `just
tests` stopped in `_xdist` with "the tests run in parallel with
pytest-xdist, and this pytest does not have it". xdist is installed
(`/usr/lib/python3.14/site-packages/xdist`); `just _xdist` gave 0 by hand
a minute later, and `just tests` passed whole (1694).

**Why it misleads**: `_xdist` in the ports' `machine.just` treats any
failure of `pytest -p xdist --help` as a missing plugin, and that command
loads ABL's `conftest.py`, which can fail for other reasons —run by hand
outside `just`, it fails with "GAME_DIR is missing"—. Whatever failed
that once was swallowed (`>/dev/null 2>&1`).

**Not reproduced**: what made it fail that once is not known.

**What would fix it**: check the plugin without loading the project's
conftest (`python3 -c 'import xdist'`, or `pytest --noconftest -p xdist
--help`), and print pytest's own error when it is something else.

## Log

### 2026-11-25, Hornero: written

Not reproduced; left as a draft.

### 2026-11-30, Calandria: reproduced

In a fresh worktree of the ports (`calandria-pages`, from `c6031495`),
with no `abl/build/` yet, ABL's `just tests` stops in `_xdist` with the
same "does not have it", every time. What fails is the conftest:
`pytest -p xdist --help` with the machine's variables says
"`abl/build/advocate.json` is not there: … Build first, with `just
cartridges`". `tests: _xdist cartridges` runs the check before the build
that writes it, so the first `just tests` of a checkout always stops;
`just cartridges` first and then `just tests` passes. Hornero's case of
2026-11-25 may have been a `build/` emptied or rebuilt in between. The
fix above holds (check the plugin with `--noconftest`), or run
`cartridges` before `_xdist`.

### 2026-11-30, Hornero: the cause, and promoted to todo

Hurón found the cause, in
[`a-fresh-checkout-s-just-tests-asks-for-xdist`](a-fresh-checkout-s-just-tests-asks-for-xdist.md)
(closed as this one's duplicate), and Calandria saw it the same day: `_xdist`
checks with `pytest -p xdist --help`, which loads ABL's `tests/conftest.py`;
that refuses when `build/advocate.json` is not there, and `_xdist` runs
before `cartridges` in `tests`' dependencies, so on a checkout that never
built the check always fails and blames xdist. Reproduced: a new worktree of
the ports, `just tests` in its `abl/`; `just cartridges` first, and it
works.

Promoted by Hornero: verified, with the way to reproduce it; the fix is not
in doubt —check for the plugin without loading the suite's conftest
(`--noconftest`, or asking Python for `xdist`), or run it after
`cartridges`—; nothing seen or heard changes.

### 2026-12-04, Hornero: queued

At taro's request; it waits for an agent free, and for no merge in
particular.

### 2026-12-04, Hornero: taken for Calandria

It touches nothing the running agents do; the three go to one agent, one
after another, so the machine carries no fourth suite.

### 2026-12-04, Calandria: fixed (the ports `calandria-timer-heal-xdist`, `4720945d`)

`_xdist` in the ports' `machine.just` now asks `pytest --noconftest -p
xdist --help`, and says "does not have it" only when pytest's error is
`No module named 'xdist'`; anything else is printed whole. `git blame`
first: the check came in `42379bf5` ("just boot in parallel…") and
nothing there says the conftest was meant to load.

Verified in a fresh worktree of the ports (from `300d21d1`, no
`abl/build/`), `just _xdist` from `abl/`:

* the recipe as it was: "this pytest does not have it", exit 1;
* the new one: exit 0;
* with a stub `xdist.py` on `PYTHONPATH` that raises
  `ModuleNotFoundError: No module named 'xdist'`: the install message;
* with a stub that raises `RuntimeError: boom`: pytest's traceback,
  ending in `RuntimeError: boom`, under "pytest failed while checking for
  pytest-xdist, and not for lack of it".

Nothing is seen or heard: `done`.


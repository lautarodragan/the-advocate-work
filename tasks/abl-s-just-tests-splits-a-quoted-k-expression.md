---
name: "ABL's just tests splits a quoted -k expression"
description: "`just tests tests/x.py -k \"a and b\"` in abl/ hands pytest `-k a and b`: the recipe interpolates its arguments unquoted, so a -k or -m expression with spaces selects nothing"
type: bug
status: done
status-changed: 2026-12-01T16:58:36-03:00
created: 2026-11-27T11:56:17-03:00
assignee: taro
author: mulita
agents: [Mulita, tijereta]
links:
  found-in: [tests-without-the-stages-subcommands]
---

Seen by Mulita on 2026-11-27, doing step 5 of
[`tests-without-the-stages-subcommands`](tests-without-the-stages-subcommands.md),
with the ports at `4821050`.

**What happens**: ABL's `tests` recipe (`abl/justfile` in the ports) is
`pytest {{xdist}} {{args}}`, and just joins `args` with spaces without
quoting them, so an argument with a space reaches pytest split:

    $ just --dry-run tests tests/rpgmaker/test_music_writes.py -k "says and escape"
    pytest -n 8 --dist worksteal tests/rpgmaker/test_music_writes.py -k says and escape

Run for real, it collects no test (exit 5) instead of the one asked for.
A single word after `-k`, as the recipe's own comment shows (`-k
tracks`), works; a node id with brackets
(`"tests/x.py::test_y[escape_newyork]"`) works too, which is the way
around it today.

**The fix is not in doubt**: the root's `boot` already does it right,
with `[positional-arguments]` and `pytest {{xdist}} "$@"`.

## Log

### 2026-11-27, Hornero: promoted to `todo`

Promoted by Hornero: reproduced, and the fix is the one the root's `boot` already uses; nothing seen or heard changes.

### 2026-11-29, Tijereta: `[positional-arguments]` and `"$@"`, with a test

On the ports `tijereta-r1129`: ABL's `tests` recipe is now
`[positional-arguments]` with `pytest {{xdist}} "$@"`, as the root's
`boot`, and a comment above it says why. The new
`tests/tooling/test_justfile.py` runs `just --no-deps tests` —no
cartridge is built— with `PROCESSES=0` and a `pytest` of its own first on
the PATH, which writes down the arguments it received; it asks for
`tests/x.py -k "says and escape" "tests/y.py::t[a b]"` to arrive as four
arguments. Red with the old recipe (`…py::t[a` split off), green with the
new one.

### 2026-11-29, Tijereta: to testing

Branches: the-advocate `tijereta-r1129` and the ports `tijereta-r1129`,
both with `main` merged. One commit per task. Nothing to install: it is ABL's `justfile` and a test.

What was run, with the branch's `advocate` installed locally (before
merging `main`): `cargo test` of `rm2k-rules`, `rm2k-snes-screens`,
`rm2k-snes-convert`, `rm2k-snes-cartridge` and `wally`, all green; every
cartridge of the nine games built with the base and with the branch,
compared by the sha256 of each `.sfc`: only ABL's `release` changes, for
the five maps it carried twice; ABL's `just tests`: 1625 passed, 2
skipped, and the one red was the new `test_justfile.py` missing from the
tests' index, added; no golden moved. The root's `just boot` was not run:
the other games' ROMs are byte for byte the base's.

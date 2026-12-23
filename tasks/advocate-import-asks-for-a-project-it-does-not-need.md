---
name: "advocate import asks for a project it does not need"
description: "Given --game-dir, --data and --exact, `advocate import` still refuses to run without an advocate.toml above the current directory, though it reads nothing else from it"
type: tooling
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-12T19:11:00-03:00
assignee: taro
author: hornero
agents: [Mulita]
---

taro asked on 2026-12-12 why `advocate import` wanted `--project`; it
looks for `advocate.toml` from the current directory upwards, and they
ran it from the ports' root. While answering: `run` in
`rm2k-snes/advocate/src/import.rs` in the-advocate calls
`Project::locate` first and always, though with `--game-dir`, `--data`
and `--exact` given nothing else of the project is read —the cache for
an unzipped `.zip` is the one other use, which `--cache` covers—.

taro, on making it optional:

> Lo de `--data --exact --game-dir` es muy menor, pero dale, creale una tarea en `todo` como mejora. Es mínimo el cambio, imagino.

What to do: locate the project only when a flag it would default is
missing, and say which flags stand in for it when there is none. A test
runs import in a directory with no `advocate.toml` above it, with the
three flags. `--help` says it.

## Log

### 2026-12-12, Hornero: opened

From taro's question; to todo by their word.

### 2026-12-12, Hornero: queued

Queued by taro's word. The three import tasks go to one agent, one after the other, since they touch the same files (import.rs, images.rs, export.rs).

### 2026-12-12, Hornero: taken for Mulita

Taken for Mulita with the other two import tasks, in this order: file modes, the project, the exact dump; from the-advocate 4023d3b1.

### 2026-12-12, Mulita: the project located only for a missing default

the-advocate `9dda07cc`, on `mulita-import`: `run` in
`rm2k-snes/advocate/src/import.rs` locates the project only when
`--data` or `--exact` is missing, or `--cache` for a `.zip` game; without
one, the error says those flags stand in for it, beside `--project`.
`--help` says it in `--project`'s text.

`run` became `run_from(matches, here)`, the directory the project is
looked up from, so the tests run in a temp directory without changing
the process's: `with_its_flags_it_needs_no_project` exports
`test-game/src` into a temp game and imports it with the three flags
from a directory with no `advocate.toml` above it (asserted);
`without_them_it_says_which_flags_stand_in_for_the_project`. The first
shown red with the lookup forced as before, both green after.

The third task takes `--exact` away, so after it the flags are
`--game-dir` and `--data`, and `--cache` for a `.zip`.

### 2026-12-12, Hornero: merged and verified

Merged: the-advocate a6656ba8, ports 6afb7b34, docs 8375821. Verified on the merged tree with its advocate installed: cargo fmt --check, just test, crate tests of ditto, project and advocate, just lint, just test-game (1689 passed, 53 skipped, 1 xfailed), the ports' just build and just boot (262), ABL's just tests (659, 2 skipped).

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale

---
name: "advocate import asks for a project it does not need"
description: "Given --game-dir, --data and --exact, `advocate import` still refuses to run without an advocate.toml above the current directory, though it reads nothing else from it"
type: tooling
status: doing
assignee: mulita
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

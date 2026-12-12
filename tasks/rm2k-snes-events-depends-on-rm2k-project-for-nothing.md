---
name: "rm2k-snes-events depends on rm2k-project for nothing"
description: "The event compiler's Cargo.toml lists rm2k-project, for its log macros, and nothing in the crate uses it"
type: chore
status: doing
assignee: huron
agents: [cardon, Hurón]
author: cardon
links:
  found-in: [the-ports-edit-data-instead-of-patching-it]
---

Seen by Cardón on 2026-12-12, doing
[`the-ports-edit-data-instead-of-patching-it`](the-ports-edit-data-instead-of-patching-it.md),
in the-advocate `cardon-data`, and already so on `main` (`64dbc302`).

`rm2k-snes/events/Cargo.toml` lists `rm2k-project`, with the comment
"Where a warning goes: the conversion's log when the converter calls this,
stderr otherwise. See `rm2k_project::log`", and no file of
`rm2k-snes/events/` names `rm2k_project`, `outln!` or `errln!`. Either a
warning that should go through the log does not, or the dependency is
left over; `git blame` on the line says which.

## Log

### 2026-12-12, Hornero: promoted by Hornero: code debt

Verified on main by Cardón (no file of the crate names it); a leftover dependency or a missing log line, which git blame settles: no choice for taro.

### 2026-12-12, Hornero: queued

Queued by taro's word; waits for an agent, beside the three import tasks.

### 2026-12-12, Hornero: taken for Hurón

Taken for Hurón, from the-advocate 4023d3b1.

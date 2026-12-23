---
name: "rm2k-snes-events depends on rm2k-project for nothing"
description: "The event compiler's Cargo.toml lists rm2k-project, for its log macros, and nothing in the crate uses it"
type: chore
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-12T15:27:23-03:00
assignee: taro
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

### 2026-12-12, Hurón: a leftover, dropped

`git blame` on the line gives `d2080587` (2026-11-25), which brought it
for the one `errln!` in `pages.rs` that printed the left-out events.
`75ad7b4c` (2026-12-04) moved those into the compilation's answer,
`CompiledMap::left_out`, and wrote in `rm2k_project::log` that a stage
whose answer the cache keeps does not write into the log; the `errln!`
went and the dependency and its comment stayed. So nothing should route
through the log: the dependency goes.

the-advocate `huron-events`, `269f15be`, from `4023d3b1` (main has not
moved since): only `rm2k-snes/events/Cargo.toml` and `Cargo.lock`. No
code changes, so the ROMs cannot. Run with the branch: `cargo check
--workspace --all-targets`, `cargo fmt --check`, `just crate-test events`
(245 + 3 + 2 + 10 green), `just test` (31, `test_layers.py` among them).
Not run: `just test-game` and `just lint`, nothing they look at changed;
no `install-local` either.

### 2026-12-12, Hornero: merged and verified

Merged: the-advocate 707b6bac. Verified on the merged tree: cargo fmt --check, cargo check of the workspace, just crate-test events (260), just test (31). No code changed, so no ROM ran.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale

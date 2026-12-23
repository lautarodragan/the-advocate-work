---
name: "The one-command decision says the tests still run our binaries"
description: "The book's decision page lists the stages' subcommands, the converter's queries, Goombario and Ditto as what the tests still run of ours; none of that is so today"
type: docs
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-05T23:35:16-03:00
author: aguara
assignee: taro
agents: [Tijereta]
links:
  found-in: [one-advocate-command]
---

Seen by Aguará on 2026-12-05, reviewing
[`one-advocate-command`](one-advocate-command.md), in the-advocate-docs
at `133a5ea` and the-advocate at `206750ce`.

`src/decisions/one-command-and-no-tool-runs-another.md:38-46` says "the
tests and the cache are still a direction" and lists "what the tests
still run of ours —the stages' subcommands, the converter's queries,
Goombario, Ditto— and the cache key per stage" as the tasks still open.
Today only `advocate`, `goombario` and `fxpak` are binaries; Ditto's went
on 2026-11-27; no test of ABL, the ports or the test game runs one of
ours, and Goombario runs from `just lint-runtime`. Only the cache key per
stage is still a direction
([`a-stage-s-cache-key-once-it-is-a-library`](a-stage-s-cache-key-once-it-is-a-library.md)).

**To reproduce**: read the paragraph; `grep -rn goombario abl/tests tests`
in the ports and `test-game/tests` in the-advocate find no call.

## Log

### 2026-12-05, Hornero: promoted to todo

The decision's status paragraph is stale, not the decision: it is brought up to date, with the cache key per stage as the only direction left.

### 2026-12-15, Hornero: Queued

taro asked for every refactor and docs task needing no decision of theirs to be queued. Any choice this one had is already answered or is taro's direction already written.

### 2026-12-15, Hornero: Taken for Tijereta

The documentation batch, with Tijereta.

### 2026-12-15, Tijereta: The decision's state paragraph brought up to date

The book's `4ea2fd7`. Checked at the-advocate `a0e4df2f` and the ports `3169a69c`: the binaries with a `main.rs` are `advocate`, `goombario` and `fxpak` (and Ditto's `xtask`, a dev helper, not installed); the-advocate's `justfile` says so since 2026-11-28. No test of the test game, of ABL or of the ports' root starts one of them: `subprocess` there runs `ca65`, `ld65`, `ffmpeg`, `just` and a Python of their own. Goombario runs from `just lint-runtime` (the test game's `lint` recipe). Of the six tasks the paragraph lists, five are `done`; [`a-stage-s-cache-key-once-it-is-a-library`](a-stage-s-cache-key-once-it-is-a-library.md) is `todo`, and the paragraph now says the cache key is the one direction left. The decision itself is unchanged.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale

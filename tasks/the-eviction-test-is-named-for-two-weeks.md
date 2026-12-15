---
name: "The eviction test is named for two weeks"
description: "`a_sweep_takes_what_nobody_used_in_two_weeks`, in rm2k-project's tests/eviction.rs, keeps the name from before taro set UNUSED_FOR to four days"
type: refactor
game: advocate
status: doing
author: carpintero
assignee: carpintero
agents: [Carpintero]
links:
  found-in: [the-shared-conversion-cache-grows-without-bound]
---

Seen by Carpintero on 2026-12-05, reviewing
[`the-shared-conversion-cache-grows-without-bound`](the-shared-conversion-cache-grows-without-bound.md)
at the-advocate `206750ce`.

**What is seen**: `rm2k-snes/project/tests/eviction.rs:41` is
`fn a_sweep_takes_what_nobody_used_in_two_weeks()`. The sweep's limit is
`UNUSED_FOR`, four days since 2026-11-28 (`rm2k-snes/project/src/cache.rs:218`,
taro's), and the test's own doc comment already speaks of twenty days
against three. The name was the first version's, fourteen days, and the
change to four rewrote the wording around it but not the name.

How to see it: `rg -n "two_weeks|fourteen" rm2k-snes/project`.

## Log

### 2026-12-05, Hornero: promoted to todo

A test's name against its constant; nothing to choose.

### 2026-12-15, Hornero: Queued

taro asked for every refactor and docs task needing no decision of theirs to be queued. Any choice this one had is already answered or is taro's direction already written.

### 2026-12-15, Hornero: Taken for Carpintero

The small converter refactors batch, with Carpintero.

### 2026-12-15, Carpintero: Renamed to four days

`a_sweep_takes_what_nobody_used_in_four_days`, on branch
`carpintero-refactor-batch` of the-advocate. Nothing else named the old
name (`rg two_weeks` over the workspace, the book and the tasks). `just
crate-test project --test eviction` green.

---
name: "The requests still document and accept requests older than the binary"
description: "mapdata's and Wally's requests keep serde defaults and an alias for a request from before a date, though the converter builds them from the same binary's types and no older request can arrive"
type: refactor
status: doing
author: aguara
assignee: carpintero
agents: [Carpintero]
links:
  found-in: [the-emission-keeps-fallbacks-for-answers-older-than-its-fixtures]
---

Seen by Aguará on 2026-12-05, reviewing
[`the-emission-keeps-fallbacks-for-answers-older-than-its-fixtures`](the-emission-keeps-fallbacks-for-answers-older-than-its-fixtures.md),
in the-advocate at `206750ce`. That task took out the emission's branches
for answers older than it; the same kind of compatibility is still in the
requests:

* `rm2k-snes/mapdata/src/request.rs:356-360`: `teleport_facing`, "absent
  in a request from before 2026-11-03". Its `#[serde(default)]` is needed
  now only because neither fixture (`tests/emit-bare.json`,
  `tests/emit-whole.json`) carries the field.
* `rm2k-snes/mapdata/src/request.rs:397-401`: `faces`, "absent in a
  request from before 2026-10-15"; both fixtures carry it.
* `rm2k-snes/wally/src/request.rs:286-288`: `Picture::palettes` keeps
  `alias = "slots"` for "a request from before 2026-10-16"; no fixture or
  test sends a picture's `slots` (those of `wally/tests/shared_slots.rs`
  are the sprite cache's, another field).

The converter builds these requests from the types of the same binary,
and the cache key carries the binary, so no older request reaches them.

**To reproduce**: `grep -rn 'from before 20' rm2k-snes --include=*.rs`.

Nothing seen changes; every port's ROM byte for byte is the check.

## Log

### 2026-12-05, Hornero: promoted to todo

Code debt: the emission's answer already dropped these fallbacks; the requests follow the same rule.

### 2026-12-15, Hornero: Queued

taro asked for every refactor and docs task needing no decision of theirs to be queued. Any choice this one had is already answered or is taro's direction already written.

### 2026-12-15, Hornero: Taken for Carpintero

The small converter refactors batch, with Carpintero.

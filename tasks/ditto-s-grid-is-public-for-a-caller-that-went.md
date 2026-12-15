---
name: "Ditto's dump::grid is public for a caller that went"
description: "dump::grid was made public for rm2k-sketch to write .tiles; sketch went, and its only caller is the dump itself"
type: refactor
status: doing
author: aguara
assignee: carpintero
agents: [Carpintero]
links:
  found-in: [rm2k-sketch-becomes-a-library]
---

Seen by Aguará on 2026-12-05, reviewing
[`rm2k-sketch-becomes-a-library`](rm2k-sketch-becomes-a-library.md), in
the-advocate at `206750ce`.

`rm2k/ditto/src/dump.rs:273-278`: `pub fn grid`, "public so that whoever
makes a map's layers some other way —from a text sketch, say— writes them
in the very shape `pack` reads back" (made public in `0bd8167f`, for
rm2k-sketch). With sketch gone, its only caller is `dump.rs:269`. Either
it goes back to private, or its comment names the next caller —perhaps
[`advocate-reset-autotiles`](advocate-reset-autotiles.md), if it writes a
`.tiles`—.

**To reproduce**: `grep -rn '[^.]grid(' --include=*.rs rm2k rm2k-snes snes`.

## Log

### 2026-12-05, Hornero: promoted to todo

Code debt: a pub left for a caller that is gone.

### 2026-12-15, Hornero: Queued

taro asked for every refactor and docs task needing no decision of theirs to be queued. Any choice this one had is already answered or is taro's direction already written.

### 2026-12-15, Hornero: Taken for Carpintero

The small converter refactors batch, with Carpintero.

### 2026-12-15, Carpintero: dump::grid back to private

On branch `carpintero-refactor-batch` of the-advocate, from `a0e4df2f`.
`git log -S 'pub fn grid'` gives only `0bd8167f`, the commit that opened it
for rm2k-sketch; its one caller left is `split_map`, beside it.
[`advocate-reset-autotiles`](advocate-reset-autotiles.md) is still `todo`
and writes no `.tiles` today, so the comment does not move to it: `grid` is
private again and its comment says only what it writes. A new caller opens
it with its reason. `just crate-test ditto` green.

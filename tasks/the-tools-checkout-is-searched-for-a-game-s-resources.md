---
name: "The tools' checkout is searched for a game's resources"
description: "The converter puts the root of the-advocate's checkout among the folders a resource is looked up in, before the game and the RTP; it has no RM2k folder, so it finds nothing, and nobody says why it is there"
type: refactor
status: doing
assignee: aguara
author: huron
agents: [cardon, Aguará]
links:
  found-in: [a-conversion-cache-shared-by-the-worktrees]
---

Seen by Hurón on 2026-11-23, in
[`a-conversion-cache-shared-by-the-worktrees`](a-conversion-cache-shared-by-the-worktrees.md),
with the-advocate at `75d46e3c`.

**What happens**: `search_dirs` in `rm2k-snes/convert/src/convert.rs`
puts `rm2k_project::suite::root()` —the checkout the tools were installed
from— among the folders every lookup goes through, after the patches'
built images and before the game and the RTP; `wally` and the images
receive it as a `--search-dir`. A lookup opens `<dir>/<RM2k folder>/<file>`
(`find_resource` in `rm2k-render`, `resources::find` in the converter),
and the checkout's root has no folder named as one of RM2k's, so it finds
nothing there. A folder called `Picture/` or `System/` at the root of the
tools would cover the game's without a word.

`git log -S` takes it back to `97827508`, the converter's port to Rust;
no comment or commit says why it is there.

The shared cache had to work around it: a `--search-dir` goes into a
stage's key by its RM2k folders alone (see `Reads::Resources` in
`rm2k-snes/convert/src/stage.rs`), or any change to the runtime would have
expired every Wally answer.

## Log

### 2026-11-24, Cardón: to todo

Still so at `8b069fc2`: `search_dirs` in
`rm2k-snes/convert/src/convert.rs` (line 2209) puts
`rm2k_project::suite::root()` first. Code debt with a clear fix: take it
out, and the ROMs of every game come out byte for byte equal (it finds
nothing today). It goes the same way as
[`one-advocate-command`](one-advocate-command.md)'s self-contained binary,
which cannot count on a checkout.

### 2026-12-04, Hornero: queued

At taro's request; it waits for an agent free, and for no merge in
particular.

### 2026-12-04, Hornero: what it waits for

Aguará's `the-maps-pictures-are-converted-one-after-another`: the converter's resource folders, beside its map preparation.

### 2026-12-04, Hornero: taken for Aguará

What it waited for is merged and pushed (the-advocate `f3247938`).

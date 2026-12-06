---
name: "advocate as one static binary, with the runtime inside it"
description: "taro's goal at the end of one-advocate-command —advocate as one static musl binary with nothing beside it— was left to evaluate again at the end, and no task carries it"
type: refactor
status: draft
author: aguara
links:
  found-in: [one-advocate-command]
---

Seen by Aguará on 2026-12-05, reviewing
[`one-advocate-command`](one-advocate-command.md), at the-advocate
`206750ce`.

That task's goal at the end is "`advocate` as one static musl binary",
which taro left for later ("Let's ignore this for now. We evaluate it
again at the end", in the task); its design sends embedding the runtime
"to the one that makes `advocate` a static musl binary", and
[`the-tools-checkout-is-searched-for-a-game-s-resources`](the-tools-checkout-is-searched-for-a-game-s-resources.md)
also points at that self-contained binary. That task does not exist.

Where it stands today: `.github/workflows/release.yml:75-80` says the
`dlopen` is gone since 2026-11-28, so musl would work and it stays glibc
until there is a reason; the runtime is still found through the checkout
`advocate` was compiled from (`CARGO_MANIFEST_DIR`), so embedding it
reaches the cache's unpacking for `ca65`, the `.dbg`'s paths for Mesen2
and what `just deliver` names as the tools' commit.

**To reproduce**: `grep -il musl tasks/*.md`: no task whose subject it is.

Whether and when is taro's.

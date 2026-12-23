---
name: "cargo fmt --check flags three files on main"
description: "At the-advocate 3f3eede3, rustfmt wants to rewrap lines in convert/src/chipsets.rs, mapdata/src/layer_text.rs and mapdata/tests/python.rs; CI's lint job runs it"
type: bug
status: done
status-changed: 2026-11-22T06:05:49-03:00
created: 2026-11-16T20:40:26-03:00
author: chaja
agents: [Chajá]
---

Seen by Chajá on 2026-11-16, at the-advocate 3f3eede3 (and on main
a83c4a12 merged into `chaja-lb-screen`): `cargo fmt --check` from the root
prints diffs in three files nobody in that branch touched —
`rm2k-snes/convert/src/chipsets.rs` (3 hunks, last touched in a9ace784),
`rm2k-snes/mapdata/src/layer_text.rs` (9) and
`rm2k-snes/mapdata/tests/python.rs` (5)—. They are long `json!` and
iterator lines rustfmt wraps. `just lint` is what CI runs, so its job is
likely red; not checked against the rustfmt CI uses, which may be another
version.

To reproduce: `cargo fmt --check 2>&1 | grep '^Diff in'` in a checkout of
main. Fixing it is `cargo fmt` and a commit of its own, after checking the
toolchain CI pins.

## Log

### 2026-11-16, Carpintero: seen again

Carpintero saw the same on 2026-11-16 at cd3fecb8 (`just lint`), with a
fourth file: `rm2k-snes/convert/src/game.rs`, one hunk, which came with
Chajá's merge that day.

### 2026-11-22, Hornero: already fixed, done

the-advocate `83e536bd` (2026-11-20, "rustfmt over chipsets.rs,
compile.rs, windows.rs, layer_text.rs and python.rs") rewrapped them.
On main `cce50c91`, `cargo fmt --all -- --check` is clean (local rustfmt
1.98), and CI's "rustfmt and clippy" job, on its pinned 1.96.0, passed at
`6a8f4162`. Carpintero's `game.rs` shows no diff either. taro,
translated:

> Go ahead

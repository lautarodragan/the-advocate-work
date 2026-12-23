---
name: "The other games' boot test once found Sunset stale right after building it"
description: "`just boot` failed once on sunset-over-imdahl with 'recién armado y el que arma lo da por viejo: was built with other sources, other flags or other cases'; the same tools passed it twice after"
type: bug
status: todo
status-changed: 2026-11-24T05:14:15-03:00
created: 2026-10-12T15:41:53-03:00
agents: [cardon]
author: chaja
links:
  relates: [the-cartridges-fingerprint-hashes-the-path-s-builder]
---

Seen by Chajá on 2026-10-12, with the-advocate `7e3049cd` (branch
`chaja-condiciones`, before merging main) and the ports `742e127`, from the
root of a worktree of the ports, `just boot` with the branch's tools in
the PATH (`battle-conditions-for-real.md`).

**What was seen**: `test_boot.py::test_builds_and_reaches_the_first_map[sunset-over-imdahl]`
red, the other seven green: `rm2k-snes-cartridges` built Sunset's release
and right after reported it stale, "was built with other sources, other
flags or other cases". `just boot -k sunset` with the same tools was
green, and so was the whole `just boot` after that.

**What may explain it, not checked**: while that run was going I edited
`rm2k-snes/mapdata/src/emit.rs` in the same checkout of the-advocate
—Rust source, which the fingerprint should not cover, since it looks at the
installed binaries and `runtime/`—; or something else of the checkout was
touched in the middle of the build. If the fingerprint does read Rust
sources, AGENTS.md's "no source is touched while the tests run" covers
them too, and that is worth saying there.

**How to reproduce it**: not reproduced. Running `just boot` while
touching a `.rs` of the tools' checkout would say whether that is it.

## Log

### 2026-10-16, Cardón: checked

**Checked on 2026-10-16** by Cardón, at the-advocate `f4709d0b`: the
fingerprint of `rm2k-snes-cartridges` (`fingerprint_files` in
`rm2k-snes/cartridge/src/cartridges.rs`) reads all of `runtime/`, the
binaries it runs, the game and the patches, and no Rust source; so an edit
to `emit.rs` alone does not explain it, unless a binary was reinstalled or
`runtime/` touched during the run. Still not reproduced.

### 2026-10-16, Aguará: seen again

**Seen again by Aguará on 2026-10-16**, with the-advocate `a02041ef`
(branch `aguara-zounds-assets`, main merged) and the ports `3524727`: the
full `just boot` failed the same way on sunset-over-imdahl, and `just boot
-k sunset` right after passed (2 passed). Other agents were running their
suites at the same time.

### 2026-11-24, Cardón: to todo

A flaky test, seen twice (Chajá 2026-10-12, Aguará 2026-10-16), both times
with other agents' suites and installs running; the message is still
`rm2k-snes/cartridge/src/cartridges.rs:844`. A likely cause is now written
down:
[`the-cartridges-fingerprint-hashes-the-path-s-builder`](the-cartridges-fingerprint-hashes-the-path-s-builder.md)
—the fingerprint hashes the binaries on the PATH, so a global reinstall
mid-build makes a fresh cartridge stale—. The task is checking that and
fixing it with it.

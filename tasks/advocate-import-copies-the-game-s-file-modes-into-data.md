---
name: "advocate import copies the game's file modes into data/"
description: "Run on a game whose files carry the execute bit, `advocate import` leaves every image of data/ at 755, and git shows a mode change for each one"
type: tooling
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-12T19:07:09-03:00
assignee: taro
author: hornero
agents: [Mulita]
links:
  relates: [advocate-export-cannot-write-back-a-port-s-data]
---

Seen by taro on 2026-12-12, running `advocate import` on El Dorado from a
release binary outside this machine: `git diff` showed `old mode 100644`
/ `new mode 100755` on every image of `el-dorado/data/`, bytes unchanged.

The images are copied with `fs::copy` (`rm2k-snes/project/src/images.rs`
in the-advocate), which copies the source's permission bits too. A game
unzipped or kept on a filesystem that gives every file the execute bit
—a Windows-born zip with some extractors, a FAT or NTFS or CIFS mount—
hands its 755 to data/. Export does the same on the way back.

The fix: what the tools write in data/ or in a game is a new file with
the mode any new file gets (the umask's), not the source's: write the
bytes (`fs::read` + `fs::write`) or set the mode after the copy, in the
four `fs::copy` of `images.rs`. A test copies a 755 source and expects
the destination not to be executable.

## Log

### 2026-12-12, Hornero: opened

From taro's question about the mode changes after their first import of
El Dorado.

### 2026-12-12, Hornero: queued

Queued by taro's word. The three import tasks go to one agent, one after the other, since they touch the same files (import.rs, images.rs, export.rs).

### 2026-12-12, Hornero: taken for Mulita

Taken for Mulita with the other two import tasks, in this order: file modes, the project, the exact dump; from the-advocate 4023d3b1.

### 2026-12-12, Mulita: the images written as new files

the-advocate `cf0c71ea`, on branch `mulita-import` from `4023d3b1`: the
four `fs::copy` of `rm2k-snes/project/src/images.rs` —import into the
dump, export into a game, the build's game directory, and the copy where
a link cannot be made— go through one `copy` that reads the bytes and
writes them into a new file, so it gets the umask's mode. A file that
already existed in a game keeps its own mode on export: it is the game's.

Test: `import_and_export_do_not_copy_the_execute_bit` in
`rm2k-snes/project/tests/images.rs` sets a game's image to 755 and
expects it not executable in `data/` after import, in a new game after
export of a 755 dump image, and in the build's directory. Shown red
before the fix (the import assertion), green after; `just crate-test
project` green.

The other `fs::copy` of the workspace are in tests, and the cache's
fallback when a hard link fails (`cache.rs`), which writes neither a
dump nor a game.

### 2026-12-12, Hornero: merged and verified

Merged: the-advocate a6656ba8, ports 6afb7b34, docs 8375821. Verified on the merged tree with its advocate installed: cargo fmt --check, just test, crate tests of ditto, project and advocate, just lint, just test-game (1689 passed, 53 skipped, 1 xfailed), the ports' just build and just boot (262), ABL's just tests (659, 2 skipped).

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale

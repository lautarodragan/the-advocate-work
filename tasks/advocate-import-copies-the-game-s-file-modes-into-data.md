---
name: "advocate import copies the game's file modes into data/"
description: "Run on a game whose files carry the execute bit, `advocate import` leaves every image of data/ at 755, and git shows a mode change for each one"
type: tooling
status: doing
assignee: mulita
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

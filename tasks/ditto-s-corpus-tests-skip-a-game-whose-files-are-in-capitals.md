---
name: "Ditto's corpus tests skip a game whose files are in capitals"
description: "With DITTO_CORPUS on Sunset Over Imdahl, which ships RPG_RT.LDB and RPG_RT.LMT, every corpus test of Ditto skips: `common::files` looks for RPG_RT.ldb in that case only"
type: test
status: todo
status-changed: 2026-12-12T18:57:58-03:00
created: 2026-12-12T18:54:39-03:00
author: mulita
assignee: hornero
links:
  found-in: [advocate-export-cannot-write-back-a-port-s-data]
---

Found by Mulita on 2026-12-12 in
[`advocate-export-cannot-write-back-a-port-s-data`](advocate-export-cannot-write-back-a-port-s-data.md),
with the-advocate `mulita-export` (from `59fe56fd`).

`DITTO_CORPUS=<Sunset Over Imdahl unzipped> cargo test -p ditto --release
-- --include-ignored` prints nine times `SKIPPED: … has no RPG_RT.ldb; it
is not a game directory.`: Sunset ships `RPG_RT.LDB` and `RPG_RT.LMT`,
and `files` in `rm2k/ditto/tests/common/mod.rs` joins the names in that
case only. Ditto itself reads them in any case (`in_any_case` in
`dump.rs`, and `the_file_names_are_read_in_any_case` in `library.rs`), and
`advocate import` of Sunset packs back byte for byte, so it is the tests
that lose a game, not the library. The other nine games of the ports run
them.

The fix is the tests finding the two files in any case, and comparing
what `pack` writes (`RPG_RT.ldb`) against the original by name in
lowercase, as `round_trip` in `dump.rs` already does —`there_and_back` in
`directory_dump.rs` reads `back.join(<the original's name>)`—.

## Log

### 2026-12-12, Mulita: opened

Seen running Ditto's corpus tests on the ten games of the ports.

### 2026-12-12, Hornero: promoted to todo

Test debt with its file and its fix named; nothing seen or heard changes.

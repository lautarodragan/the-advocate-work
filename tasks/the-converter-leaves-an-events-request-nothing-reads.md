---
name: "The converter leaves an events request nothing reads"
description: "Every cartridge's build leaves `events-request.json`, for `rm2k-snes-events culprits`, which went on 2026-11-27; `culprits.json` is made in the process from the same request"
type: refactor
game: advocate
status: done
status-changed: 2026-12-06T00:17:28-03:00
created: 2026-11-28T10:58:12-03:00
assignee: taro
agents: [chaja, calandria]
author: chaja
links:
  found-in: [the-advocate-still-speaks-of-the-stages-binaries]
---

Seen by Chajá on 2026-11-28, in the-advocate at `b4654a3a`, doing
[`the-advocate-still-speaks-of-the-stages-binaries`](the-advocate-still-speaks-of-the-stages-binaries.md).

`convert.rs` in `rm2k-snes/convert/src/` sets `compiler.keep_request` to
`events-request.json` beside the `.inc`, and `Compiler::keep` writes the
`compile` request there on every conversion. It was for
`rm2k-snes-events culprits --request`, a subcommand of the events crate's
binary, which went on 2026-11-27; `culprits.json` is made in the process
since 2026-11-25 (`Compiler::culprits`), from the request in memory.
`events/src/request.rs` still orders the request's fields so that the file
"is the same byte for byte".

`keep_request` also gates `culprits.json`: without it neither is written.

What to decide: whether the file stays, as something a person opens to see
what the compiler was asked —the comment in `convert.rs` says that now—,
or goes, leaving `keep_request` as only the switch for `culprits.json`.
Nothing seen or heard changes.

## Log

### 2026-11-28, Hornero: promoted to todo

Promoted by Hornero: code debt, verified: its only reader, `rm2k-snes-events culprits`, went on 2026-11-27; the fix is not writing it, every ROM the same; nothing seen changes.

### 2026-11-29, Calandria: the file goes

Decided as Hornero promoted it: `events-request.json` is no longer
written, in the-advocate's `calandria-dead-code` (`1e0a6c78`). Nothing
reads it —`grep` over the-advocate, the ports and the book finds it only
in two dated researches of the book, which are snapshots—, and what a
person wanted from it, what the compiler was asked, is rebuilt from the
dump and the project file by any build. `keep_request` was then only the
switch for `culprits.json`, so it is `culprits_to`, that file's own path,
and `keep` goes. The order of `Asked`'s fields stays: it is part of the
conversion cache's key now and nothing else, which `request.rs` says.
Verification, with the round's, in
[`mapdata-packs-tiles-with-its-own-copy-of-voodoo-s-code`](mapdata-packs-tiles-with-its-own-copy-of-voodoo-s-code.md).

**2026-12-06, taro**: declared done on the review of 2026-12-05 by Aguará, against the-advocate 206750ce and the ports 31bc8e74: what the log says holds on main, and its tests ran.

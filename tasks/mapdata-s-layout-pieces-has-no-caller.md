---
name: "mapdata's Layout::pieces has no caller"
description: "`vram::Layout::pieces` named each piece of a VRAM layout for the JSON `rm2k-snes-mapdata vram` printed; the binary went on 2026-11-27 and nothing calls it"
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

`Layout::pieces`, in `rm2k-snes/mapdata/src/vram.rs`, gives a layout's six
pieces by name, "as the keys of each layout in the JSON that
`rm2k-snes-mapdata vram` prints". That binary went on 2026-11-27
(`83d2b8ad`), and `rg 'pieces\(\)'` over the workspace finds no caller,
the crate's tests included. It is `pub`, so the compiler does not warn.

What to do: delete it. Nothing seen or heard changes; the ROMs come out
byte for byte the same, which is the check. Its comment was made to say
it is dead in the branch of the task above, so it is not wrong meanwhile.

## Log

### 2026-11-28, Hornero: promoted to todo

Promoted by Hornero: code debt, verified by grep (no caller of `Layout::pieces` since its binary went); the fix is removing it, with every ROM byte for byte the same; nothing seen changes.

### 2026-11-29, Calandria: deleted

`Layout::pieces` goes, in the-advocate's `calandria-dead-code`
(`dd09765e`, from `e9c2f5fe`). `rg 'pieces\(\)'` still found no caller,
the crate's tests included; `Piece` stays, the layouts' fields are of
it. The verification of the five tasks of this round is in the last one's
log,
[`mapdata-packs-tiles-with-its-own-copy-of-voodoo-s-code`](mapdata-packs-tiles-with-its-own-copy-of-voodoo-s-code.md).

**2026-12-06, taro**: declared done on the review of 2026-12-05 by Aguará, against the-advocate 206750ce and the ports 31bc8e74: what the log says holds on main, and its tests ran.

---
name: "The status screen shows the database's title after ChangeHeroTitle"
description: "ChangeHeroTitle compiles to nothing, so the status screen goes on showing an actor's title from the database; no game with that screen uses it today"
type: feature
status: wishlist
status-changed: 2026-12-25T01:11:17-03:00
created: 2026-12-24T21:25:53-03:00
author: mulita
assignee: hornero
---

Found by Mulita on 2026-12-24 while writing the status screen,
[`a-2003-game-s-menu-leaves-out-status-row-order-and-wait`](a-2003-game-s-menu-leaves-out-status-row-order-and-wait.md).

**What happens**: `ChangeHeroTitle` (10620) is accepted by the event
compiler and does nothing —`rm2k-snes/events/src/compile.rs`—, which was
right while no screen showed a title. The status screen shows one, and it
is always the database's.

**Who it reaches**: nobody today. Zounds is the only port with the status
screen, and has no `ChangeHeroTitle`. A Blurred Line has twelve, The Book of
Three and Dooms 2 one each: any of them that asked for Status —`[menu]
status`— would show the old title.

**What it takes**: what `ChangeHeroName` has —`runtime/actor_names.s`—: a
byte of far RAM and of the save per actor whose title changes, the titles
numbered by the event compiler, and `st_title_txt` read through it. Only in
a cartridge with the status screen.

## Log

### 2026-12-25, hornero: To the wishlist, by Hornero

No game with the screen uses the command: when one asks for Status, this goes first.

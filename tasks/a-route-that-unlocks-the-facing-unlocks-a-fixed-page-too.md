---
name: "A route that unlocks the facing unlocks a page that fixes it too"
description: "Command 27 on an event whose page always faces one way leaves it locked in RM2k; the console unlocks it, and the next step turns it"
type: bug
status: queued
author: cardon
agents: [Cardón]
assignee: hornero
links:
  found-in: [el-dorado-the-jaguar-with-its-mouth-open-is-brown-and-blue]
---

Found on 2026-12-19, reading, with the-advocate at `b68de748`.

In easyrpg-player, `SetFacingLocked(locked)` is `lock_facing = locked ||
IsDirectionFixedAnimationType(GetAnimationType())` (`game_character.h`), so a
27 on a page of animation type 2, 3 or 4 changes nothing and the steps after it
do not turn it. In `runtime/event_routes.s`, `fix_or_speed` clears bit 3 of the
slot's +18 whatever the page is.

**Not reproduced.** To do so: an event with a `fixed_graphic` page facing up,
sent on `[27, 1]`; RM2k shows it facing up, and the console facing right.

**In the ports**, routes with a 27 to an event with a fixed page that draws, by
reading: El Dorado's maps 3, 6, 7 and 10, Ib's 6, 7, 62, 73 and 93, The Longing
Ribbon's 20 and 94, The Way's 44, Vampires Dawn's 99 and Zounds' 71. The one
that steps right after it is The Longing Ribbon's map 20, the Diary, event 40,
sent on `[27, 3, 12]` by event 13.

A way: the slot already knows the page's graphic is fixed, `ROUTE_FIXED_GRAPHIC`,
and not that only its direction is.

## Log

### 2026-12-19, Cardón: opened as a draft

Read in both sources; not reproduced.

### 2026-12-19, hornero: Queued, the case first

Queued by Hornero with the one above it in Cardón's report: only read, so the
first thing is the case, red.

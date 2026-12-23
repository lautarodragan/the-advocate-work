---
name: "A route that unlocks the facing unlocks a page that fixes it too"
description: "Command 27 on an event whose page always faces one way leaves it locked in RM2k; the console unlocks it, and the next step turns it"
type: bug
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-19T11:43:32-03:00
author: cardon
agents: [Cardón]
assignee: taro
links:
  found-in: [el-dorado-the-jaguar-with-its-mouth-open-is-brown-and-blue]
  found: [a-page-that-starts-to-fix-the-facing-does-not-turn-who-it-comes-to]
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

### 2026-12-19, Cardón: RPG_RT does it, and the 27 asks the page

**The case first**: the test game's turnkey, map 593. A Key sends six people two
cells to the right after a 27, a 26 or both. Red on both cores: the three whose
page fixes the direction turned right, and the one turned down after its 27 too.

RPG_RT, under Wine —the runtime of 2015—, does as easyrpg-player reads:

![RPG_RT, before and after the Key](images/a-route-that-unlocks-the-facing-unlocks-a-fixed-page-too/rpg-rt.png)
![The console now](images/a-route-that-unlocks-the-facing-unlocks-a-fixed-page-too/console.png)

In the-advocate's branch `cardon-landed`: a route slot takes from its page
whether it fixes the direction, in bit 6 of its +12, where it took whether its
graphic is fixed —`animation_type_into_slot`—, and a 27 leaves the lock if it
does. The case also swaps two people's pages with the slots they have.

**No port shows it.** The Longing Ribbon's Diary, which the list above names, was
a misreading: the scene of its map 20 has jumped to map 7 by then, and the event
40 of that map is Matthew, whose page fixes nothing. Of the others, only three
step after the 27. El Dorado's parrot, map 7, was played, and flies off as before:
it has a page that does not fix the direction by then. So does The Way's man of
map 44, by reading. And Zounds' cart, map 96, steps the way it was turned.

**What it costs**: 6 bytes of bank 0, 45 of `FAR3` and 25 of `FAR4`, with
Tijereta's merge of that day in the count.

### 2026-12-19, Cardón: Verified, to testing

The two tasks together, with main merged, in the-advocate's `a8e5fa69` and the
ports' main `6d930cd5`: `just lint`, `just test` (41 passed), the test game (2362
passed), `just rust-test` (1581), the thirteen builds, `just boot` (326) and A
Blurred Line's suite (660). No golden changed. The first task alone was compared
too, on the thirteen, against the ROMs of before.

The book, branch `cardon-landed`: the events page tells both, and The Longing
Ribbon's known issue of Matthew and the doors goes. When merging, `just install
advocate`.

Captures in `/shared/captures/2026-12-19-moved-by-another-map-s-page/`.

### 2026-12-19, hornero: Merged

the-advocate `4dd5b901`, with the whole verification green on the merged tree: boot
326, A Blurred Line 660, the test game 26
2362. Not in the builds delivered on 2026-12-19.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale

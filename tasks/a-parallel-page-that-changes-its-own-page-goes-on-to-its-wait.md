---
name: "A parallel page that changes its own page goes on to its next wait"
description: "When a parallel page turns on the switch of another page of its event, RPG_RT stops it there; the console runs what comes after until it waits or ends"
type: bug
status: testing
status-changed: 2026-12-19T08:47:42-03:00
created: 2026-12-19T07:16:46-03:00
author: cardon
agents: [Cardón]
game: [vampires-dawn, el-dorado, sunset-over-imdahl, ib]
assignee: taro
links:
  found-in: [a-parallel-page-that-comes-back-goes-on-instead-of-starting-over, a-forced-route-is-lost-when-a-page-with-its-own-route-comes]
---

Found on 2026-12-19 with the-advocate's branch `cardon-pages`, playing Vampires
Dawn; the code was there before.

easyrpg-player refreshes the map before each command (`Game_Interpreter::Update`),
and `Game_Event::RefreshPage` clears the event's interpreter if another page is
the active one now: the command after the switch is not run. On the console the
refresh comes at the start of the next frame, so the page runs on until it waits.
With **no** page after the switch RM2k does not clear it, and goes on as here.

**Seen**: Vampires Dawn, map 171, with 337 on from outside: the first skeleton
rises turning round, and its page turns 338 on and then sends itself `down`, with
`ProceedWithMovement`. It walks a cell down before it comes for the hero, and
RM2k would not walk it. Three more on the map do the same, 13, 14 and 23. Since
the forced route is no longer dropped the step ends nine ticks later.

In the ports' `data/`, by reading, parallel pages with a `MoveEvent` right after
such a switch: those four, El Dorado's maps 7 (event 23) and 12 (72), Sunset over
Imdahl's 34 (5, by a variable) and Ib's 57 (11). Pages with anything else after
it, some fifty, thirty of them Zounds'. Whether the other page was the active one
was not looked at in each.

## Log

### 2026-12-19, Cardón: opened as a draft

Reproduced or read as told above; not fixed.

### 2026-12-19, hornero: Promoted, and queued

Promoted by Hornero: reproduced, or seen in a port, with its lines named and
RM2k's rule read in EasyRPG's source. It waits for the merge it was found in.

### 2026-12-19, Cardón: The page stops after the command that brings another of its own

In the-advocate's branch `cardon-last`. The refresh stays at the start of the
next frame. What a page can ask for —a switch, a variable, an item, the party,
the timer— notes that it changed in `PAGE_LOOK`, and the commands that write
those come back to the loop by `run_code::written`, which in a map's parallel
looks at the pages of its own event, `own_page_gone`. With another active the page
ends there; with none it goes on. The foreground, the common events and the
battles do not look.

**What it costs**: nothing that can be measured. `just profile` on the maps with
the most writing parallels of the eleven games that have them, ABL's races, Zounds'
112 and Vampires Dawn's 254 among them: no look at all in 60 ticks on most, and
at most one in ten ticks, El Dorado's 12 and Desert Nightmare's 48, for less than
0.0005 of a frame a tick. A look only follows a value that changes.

**Cases**: the test game's trapdoor, map 552, three tests, the one of what has to
stop red on both cores with the tools of before; the other two guard what has to
go on. In RPG_RT, under Wine, nobody on the map takes the step after either.

**Scenes**: of the fifty read, most end right after the change, or have only
conditions left that are false: El Dorado's 7 and 12, Sunset's 34, Ib's 57 and
Zounds' thirty guards. These read and not played. What changes:

* Vampires Dawn 171: the skeleton comes for the hero without the step down.
  Played with the first; the other three have the same page.
* The Way 23, the rabbit: the author's "X changed" and "Y changed" boxes are no
  longer shown, and the "Crap..." that follows comes at once. Played.
* By reading, not seen: ABL 11, where the stone thrown at the light stays where
  it fell; The Book of Three 16, whose sound after the switch is not played; The
  Longing Ribbon 12 and 77, the second move of the fog. Map 12 was played and
  its pictures are the same.

### 2026-12-19, Cardón: Verified, to testing

The three together, with main merged (`25836249`): `just lint`, `just test`, the
test game (2327 passed), `just rust-test` (1574), the thirteen builds, `just
boot` (314) and ABL's suite (660). No golden changed. When merging, `just install
advocate`: mapdata changes too.

### 2026-12-19, hornero: Merged

the-advocate `b68de748`, with the whole verification green on the merged tree: the
thirteen builds, boot 314, A Blurred Line 660, the test game 2,327.

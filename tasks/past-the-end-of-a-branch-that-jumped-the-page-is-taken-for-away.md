---
name: "Past the end of a branch that jumped, the page is taken for away"
description: "Where a page may have jumped or not, the compiler takes the map it jumped to. In The Frozen World it had not, and two swarms of monsters never hit; in A Blurred Line it had not either, and the maps number their events alike"
type: bug
status: testing
status-changed: 2026-12-18T10:32:46-03:00
created: 2026-12-18T08:21:26-03:00
author: cardon
agents: [Cardón]
assignee: taro
links:
  found-in: [past-a-branch-that-jumped-the-events-are-the-other-map-s]
---

Found by Cardón on 2026-12-18, measuring what was left of
[`past-a-branch-that-jumped-the-events-are-the-other-map-s`](past-a-branch-that-jumped-the-events-are-the-other-map-s.md),
at the-advocate `cardon-jumped`.

**What was seen.** Since that task each command knows every map it can be
reached on. Where there is more than one —past the end of a branch that
jumped—, it is still compiled for the last map jumped to. Over the maps'
pages of the thirteen games that run in the foreground, two have a command
that names something of a map there:

* **The Frozen World, map 1, event 7, page 6**, the monsters' turn: 1801
  commands, one branch per monster on variable 37, one after another. The one
  of 32 has in one of its arms a `Teleport` to map 133, a scene of the story. The
  ones below, of **36 —the Vengeful Gargoyle—, 37, 38 and 41**, are taken for map
  133's: their attacks are `CallEvent`s of map 1's events 30, 31 and 48, which
  133 does not have, and **a call to an event that is not there is skipped
  without a word in the log**; and the `MoveEvent`s and `FlashSprite`s go to
  133's events 2, 3 and 5, by their place in its table.
* **A Blurred Line, map 118, event 10**: the scene with Radin ends in a
  `Teleport` to 108, and the one below it, Pierson's, of another switch, has
  seven `MoveEvent`s of events 7, 8 and 9 that go to whoever 108 has at those
  ids.

In both, whoever gets to those commands **did not jump**: the branches are of
different conditions, and one that jumped leaves the rest of the page with
nothing to do. No page was found where it is the other way round.

No page of any game names an event past a `Label` that is reached on two maps.

**Not counted**: the calls whose body may jump or not, which leave the page
where it was. There are 82 such pages in The Frozen World —the hits of a
fight, whose body jumps when it is won—, 9 in The Longing Ribbon, and one in A
Blurred Line, in Sunset Over Imdahl and in Zounds; they are right unless it
jumped. Zounds' map 20, event 2, goes on to an `EraseEvent`, which RM2k does
not do after a jump.

**What RM2k does**: nothing has to be chosen there; `Game_Map::GetEvent` looks
on the map that is loaded when the command runs, and "this event" is nobody if
the frame went through a jump (`Game_Interpreter_Map::OnMapChange`).

**The ways**:

1. Keep it. The two pages are played wrong.
2. Leave the page out. It is the turn of every monster of the game from 12 to
   41, and the whole of Pierson's scene: no.
3. **Where the page may still be on its own map, take it for that one.** One
   condition in `Whereabouts::at` (`rm2k/rules/src/whereabouts.rs`), no bytes,
   no opcode. Right in the two pages. Wrong only for a page that jumps in a
   branch and, past it, names the other map's events, which none does.
4. Ask the console: an opcode that compares the map loaded with a map's index,
   and each such command compiled twice, once for each map. Exact for the
   events' ids. An entry in the dispatch table and some 20 bytes of 65816,
   not measured, and 8 bytes plus the second copy for each command, 44 of them
   in the two pages. "This event" needs one thing more, whether the frame
   jumped.

**Recommended: 3**, which is small and plainly right by what the games have,
with a test of a page of two branches one after another, each with its own
condition. 4, the day a game has a page where 3 is wrong; the log names them.
And in either, the skipped `CallEvent` has to say so.

## Log

### 2026-12-18, Cardón: Found, and left as a draft

Not implemented: the assignment was to measure this half.

### 2026-12-18, hornero: Promoted: the page's own map

Promoted by Hornero: found in the data with its lines, it changes towards
RM2k in the two pages there are, costs no byte and has nothing to choose.
Option 3, and the log says when a `CallEvent` is skipped for this. Cardón
goes on with it on the same branch, so both are merged and verified at once.

### 2026-12-18, Cardón: Done, and two things the draft said were wrong

The-advocate `cardon-jumped`, `c66dc427`: in `Whereabouts::at`, a page that may
not have left its own map is taken for it. Calls in a branch stay as they
were. Two things go with it: a command there asks for the refresh by the whole
game's answer, as after a jump, since the page may have left; and the log says
of a skipped `CallEvent`, and of anybody missing there, that a jump may have
taken the page to another map.

**The draft read two pages wrong.** It compared ids, and what goes in the
bytecode is the event's place in its map's table:

* **The Gargoyle's blow was struck.** It moves and flashes events 2, 3 and 5,
  which have the same place on 133. What was skipped were the calls: the blows
  of 37 and 38, the swarms, all of them; some of 41's, the Dark Wizard; and the
  turn the four pass asleep.
* **A Blurred Line's scene was never wrong.** Maps 118 and 108 both number
  their events from 1 to 11 with no gap, so whoever had to turn turned. Its
  bytecode is the same before and after, and its known issue, written with the
  draft, is gone from the book.

Played on the cartridge, with the fight's variables written by hand: the swarm
hit nobody and now takes 3, 2 and 2 from Lutine; the Gargoyle asleep said
nothing and now says so. In
`/shared/captures/2026-12-18-past-a-branch-that-jumped/`. Pierson's scene was
not reached, and needs no picture: nothing in it changes.

### 2026-12-18, Cardón: What was run, and the thirteen games compared

The bytecode of every page of the thirteen games' maps, `e1f0d695` against
`c66dc427`: **one page changes**, The Frozen World's 1/7 p6. A Blurred Line's
118/10 does not, for what is said above.

With `carpintero-packer` merged: `just lint`, `just test`, the tests of
`rm2k-rules`, `rm2k-snes-events`, `rm2k-snes-convert` and `wally`; `just
test-game` with FluidR3, 2065 passed, the new case red without the change;
The Frozen World built and its tests of the ports, 17 passed; A Blurred Line
built and `just tests`, 660 passed. No golden changed.

The new line of the log names 30 calls of The Frozen World's map 76, event 14,
to events 15 and 31, which that map does not have: a fight copied to a map
without its events. RM2k finds nobody there either.

To install when merging: `advocate`.

### 2026-12-18, hornero: Merged

the-advocate `2a757517`, docs `c796c47`. The whole verification runs on the merged tree, with Carpintero's packer.

### 2026-12-18, hornero: Verified on main

the-advocate `2a757517`, ports `ddc61b14`, pushed: lint; `just test`, 38; the
ports' boot, 302; A Blurred Line's suite, 660 passed and 2 skipped; the test
game, 2,065 passed.

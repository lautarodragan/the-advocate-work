---
name: "Past a branch that jumped, a page names the other map's events"
description: "The compiler walks a page straight down, so after a Teleport inside a branch everything below it, the else too, names the events of the map the branch jumped to. Where the page did not jump, another event moves, the command is skipped, or the page is left out: 45 pages of El Dorado, 10 of Vampires Dawn, 7 of A Blurred Line"
type: bug
status: done
status-changed: 2026-12-22T22:20:13-03:00
created: 2026-12-18T04:36:31-03:00
author: tijereta
agents: [Tijereta, Cardón]
assignee: taro
links:
  found-in: [the-longing-ribbon-its-battles-are-skipped]
  relates: [a-map-event-named-after-a-jump-is-looked-up-on-the-map-the-page-left]
  found: [past-the-end-of-a-branch-that-jumped-the-page-is-taken-for-away]
---

Found by Tijereta on 2026-12-18, reading El Dorado's pages, at the-advocate
`14eb605b`.

**What was seen.** The bank of El Dorado's river, map 5, event 9:

    if the hero is at the jellyfish's height
        if switch 44 … the jump goes well
        else
            … electrocuted
            if switch 20: GameOver
            else: EraseScreen, Teleport [1, 9, 7], ShowScreen
    else
        he jumps beside it: MoveEvent, ControlVars of event 10's cell, …

The `Teleport` is four branches deep and ends the game's scene. Yet from it
to the page's end the compiler numbers every event against map 1: also in the
outer `else`, which is reached only without jumping. `MapEvents::after_jump`
holds for every command after the jump, and the walk of a page is linear;
since 2026-12-15 it carries the destination's events, and before, the page's
own.

**What it does**, on the way that did not jump:

* an event whose id the destination has too: **the event with that index
  moves**, the destination's number used on this map;
* one it does not have: `MoveEvent` and `FlashSprite` are skipped, and the
  log says "is not on the map, as RM2k does", which is not so; the other
  commands leave the page out;
* "this event" is nobody.

**How many**, over the games' `data/`, pages not parallel with a command that
names an event of their own map past a branch that jumped to another, or
past a `Label` after a jump:

| game | pages | another event of that id there | skipped, or the page out | "this event" |
|---|---|---|---|---|
| El Dorado | 45 | 20 | 100 | |
| Vampires Dawn | 10 | 1 | 21 | 43 |
| A Blurred Line | 7 | 61 | 15 | |
| The Frozen World | 2 | 14 | 26 | |
| The Longing Ribbon | 2 | 2 | 7 | |
| Sunset Over Imdahl | 2 | 2 | | 2 |
| Ib | 2 | 2 | | |

A Blurred Line's: map 12 event 9, 33 event 10, 40 event 7 page 4, 118 event
10, 9 event 4 pages 2 and 4. Not all of them are played wrong: some of those
commands are only reached after the jump. The Longing Ribbon's is the door to
the balcony, map 42 event 7, after a `RecallToLocation`.

**To reproduce**: `culprits.json` of El Dorado lists 15 pages of maps 5, 6,
7, 9 and 10 stopped at `ChangeEventLocation` or `ControlVars`, all of events
their maps have; and `degradations.json`, 25 `move-skipped`.

`Landed`, which Cardón wrote for the panoramas, already tells where the page
is on the other side for certain. What names an event and is not there for
certain since `tijereta-battles` is at least not skipped as nobody —the page
is left out, as before—, except `MoveEvent` and `FlashSprite`, which kept
what they did.

## Log

### 2026-12-18, Tijereta: Found, and left as a draft

It touches how every page with a jump in a branch is numbered, in every
game, and is not of this task. In an `else` the page is surely on its own
map, and that half is only a matter of going back to it; past the end of the
branch it may be on either, and what the console does there has to be
chosen.

The balcony door of The Longing Ribbon may not need any of it: its page does
`MemorizeLocation [1, 2, 3]` before it leaves and recalls the same three, so
where it comes back is known, if `note_constant` noted the map a
`MemorizeLocation` puts in its variable. Played on the cartridge, the door
does nothing.

### 2026-12-18, Hornero: Promoted, and taken, in two halves

Promoted by Hornero: counted in seven games, with the pages, and the wrong event moves. By taro's rule for the queue, the mechanical half is implemented: in an else, or any arm the jump is not in, the page is on its own map. Past the end of the branch, where it may be on either, is measured and written, not implemented. By Cardón, who wrote Landed.

### 2026-12-18, Cardón: The ways through a page are followed

Branches `cardon-jumped` of the-advocate and the ports, from
`tijereta-battles`. `Landed` is gone: what it knew, and more, is in
`rm2k_rules::whereabouts`, which follows every way through a page —the arms of
each block, the loops, the labels, what ends it— and says on which maps each
command is reached. The compiler, the route graphics' table (`landings.rs`),
the panoramas' list (`landed.rs`) and Wally's ask the same one.

Where there is one map, its events, "this event", panoramas, pictures, blocks,
ChipSet variants, calls and refreshes are that map's. Where there is more than
one, what was done is kept. `MemorizeLocation` notes the map it is on, which is
the balcony door. The skipped `MoveEvent` and `FlashSprite` say which of the
cases it is. Unit tests seen red on the base; two cases in the test game's
workshop, `else-of-a-jump` and `back-from-a-jump`.

### 2026-12-18, Cardón: Done: the pages, the measure, what was run

The-advocate `cardon-jumped`: `246405d4` the ways through a page, `b26b3a30`
the test game, then a called body that jumps to its own map, and two faults of
the route graphics that this brought out: after asking whether a common event
can be shared the page forgot it had jumped, and what a common event gives an
**event** after a jump was in no table. Both in The Longing Ribbon's battles.

#### The pages that change

Every page of the thirteen games' maps, its bytecode before (`1cdec818`) and
after, apart from what only got another number (a message, a route's graphic).
None stops compiling.

| game | compiles for the first time | changes |
|---|---|---|
| El Dorado | 15: map 5 events 9, 12, 14 to 21; 6/26; 7/8, 7/9; 9/24 p4; 10/38 p2 | 21: 3/16, 4/61, 6/29 p2, 10/8, 12 to 15, 17 to 28, 11/37 p2 |
| The Longing Ribbon | 42/7 | 16: 10/29 to 31 and 41/15 to 17, which call it; 12/195, 20/13 p2, 22/11, 32/1, 35/30, 37/1, 52/21, 32 and 33, 62/2 |
| Vampires Dawn | | 8: 88/3 p2, 99/96, and event 11 of 253, 418, 425, 428, 432, 434, whose victim now flashes when bitten |
| A Blurred Line | | 4: 9/4 p2 and p4, 33/10, 40/7 p4 |
| Desert Nightmare | | 2: 71/13 p13, 71/22 p11 |
| Ib | | 2: 104/13 p3, 104/51 p3 |
| The Frozen World | | 2: 1/7 p6, 1/14 |
| Sunset Over Imdahl | | 1: 14/15 |

The Book of Three, Dooms 2, LISA, The Way, Zounds: none.

Looked at, in `/shared/captures/2026-12-18-past-a-branch-that-jumped/`: El
Dorado's river, whose bank did nothing and is the way across, and The Longing
Ribbon's arrival in the courtyard, both beside EasyRPG, the same; and A Blurred
Line's rooftop, whose seven guards now run. The Longing Ribbon's page was not a
door that does nothing, as the known issue said: the event's second page
covers it, and the first is called on the way into map 42. What was missing
was its scene. The others were read, not played.

El Dorado's map 5 now sends 16 events walking where the ROM has 12 route slots.

#### The other half

Two pages of the thirteen games name something where they may be on either map,
44 commands, and none past a label. In both the right map is their own. The
ways, their cost and the recommendation —take its own map where it may be on
it, one condition, no bytes— are in the draft
[`past-the-end-of-a-branch-that-jumped-the-page-is-taken-for-away`](past-the-end-of-a-branch-that-jumped-the-page-is-taken-for-away.md).

#### The bytes

Banks 0 and 1 and the number of free banks of every game stay as they were.
What is left in the gaps of the used ones, before and after: The Longing Ribbon 14,061 and 1,928 B (the
scene, and the sprites of who burns in its battles), El Dorado 23,720 and
20,801, Desert Nightmare 46,813 and 44,743, Vampires Dawn 2,097 and 1,325.
The Longing Ribbon's battles ask for `Flames` and `ModelFurnish` on the map
they happen on, where `Flames` goes with a lent palette on 39, 46 and 64; map
12, whose palettes are shared out again, loses a little less colour than it
did.

#### Run

With the branch's tools: `just lint`, `just test`, `just rust-test`; `just
test-game` with FluidR3, 2063 passed; from the ports `just build` without
tracks, `just boot`, 302 passed, and ABL's `just tests`, 660 passed. No golden
changed. The new tests were seen red without what they test.

To install when merging: `advocate`.

### 2026-12-18, Cardón: Merged with main after the runs

The suites above ran on the branch before Carpintero's packer reached main.
The merge with it, `e1f0d695`, had no conflicts; on it only the unit tests of
`rm2k-snes-events` and `rm2k-rules` ran, not the builds nor the suites.

### 2026-12-18, hornero: Merged

the-advocate `2a757517`, docs `c796c47`. The whole verification runs on the merged tree, with Carpintero's packer.

### 2026-12-18, hornero: Verified on main

the-advocate `2a757517`, ports `ddc61b14`, pushed: lint; `just test`, 38; the
ports' boot, 302; A Blurred Line's suite, 660 passed and 2 skipped; the test
game, 2,065 passed.

### 2026-12-22, hornero: Played by taro in A Blurred Line, and closed

taro, in chat, playing A Blurred Line in Mesen from the debug map's "After the Director is shot" to Paradise:

> Los guardias caminaron hacia Talan en el techo del warehouse

It is map 33, event 10. The other games' pages were not played by taro: El Dorado's river and The Longing Ribbon's courtyard were compared with EasyRPG when it was fixed.

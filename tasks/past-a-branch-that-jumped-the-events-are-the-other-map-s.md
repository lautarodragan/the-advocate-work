---
name: "Past a branch that jumped, a page names the other map's events"
description: "The compiler walks a page straight down, so after a Teleport inside a branch everything below it, the else too, names the events of the map the branch jumped to. Where the page did not jump, another event moves, the command is skipped, or the page is left out: 45 pages of El Dorado, 10 of Vampires Dawn, 7 of A Blurred Line"
type: bug
status: doing
author: tijereta
agents: [Tijereta, Cardón]
assignee: cardon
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

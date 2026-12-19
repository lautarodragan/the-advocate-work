---
name: "A page that starts to fix the facing does not turn who it comes to, if it draws the same"
description: "An event turned by a route or by the hero gets a page of animation type 2 to 4 with the same drawing: RM2k faces it where that page says, and the console leaves it as it was"
type: bug
status: doing
author: cardon
assignee: cardon
agents: [Cardón]
links:
  found-in: [a-route-that-unlocks-the-facing-unlocks-a-fixed-page-too]
---

Found on 2026-12-19 in the test game's turnkey, map 593, with the-advocate's
branch `cardon-landed`. Seen on the console; for RM2k, read in easyrpg-player's
`Game_Event::SetupFromPage`, not asked of RPG_RT.

*Loose* has two pages with the same character and the same pose, facing up; the
second, on switch 2864, fixes the direction. With a route slot and facing right,
it gets the second: its facing is locked, and it goes on looking right. RM2k sets
the page's direction on an event whose facing is locked, `if (IsFacingLocked())
SetFacing(page->character_direction)`, whatever it draws.

**The cause**: a page's drawing —its +20 to +23— goes into the cartridge only for
an event whose pages draw different things. `page_pose_into_slot` takes the
direction from there, finds that the page draws nothing, and leaves it.

**To reproduce**: in `Map0593.json`, take the 12 out of the Bell's route to event
4, `[12, 27, 1, 1]`; it walks facing right, and in RM2k it would face up.

**In the ports**, events that look the same on all their pages, only some of
which fix the direction, and that something can turn, by reading: Desert
Nightmare's maps 40, 73, 92, 161, 175 and 178, whose first page spins; El
Dorado's 2; The Frozen World's 117; LISA: The First's 11; Sunset over Imdahl's
3, 20 and 45; The Way's 16; and Zounds' 49 and 144, which spin too. None was
played, and some change pages with the map out of sight.

A way: the converter gives the drawing too to an event whose pages differ in
whether they fix the direction.

## Log

### 2026-12-19, Cardón: opened as a draft

Found writing the case of the 27; not fixed.

### 2026-12-19, hornero: To todo, RPG_RT first

Promoted by Hornero: seen on the console and in seven ports' data. RM2k's side is
only read, so RPG_RT is asked first.

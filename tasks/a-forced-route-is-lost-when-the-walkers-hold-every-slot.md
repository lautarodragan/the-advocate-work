---
name: "A forced route is lost when the random walkers hold every route slot"
description: "The four slots kept for MoveEvent go to walkers one by one, and none gives its own back. In The Longing Ribbon's cave, map 31, the chest that falls from the wall never does, and the story stops"
type: bug
status: testing
status-changed: 2026-12-23T03:35:20-03:00
created: 2026-12-23T01:58:06-03:00
author: tijereta
assignee: taro
agents: [Tijereta]
game: the-longing-ribbon
links:
  found-in: [vampires-dawn-and-the-longing-ribbon-played-against-the-original]
---

Chapter 4 of The Longing Ribbon, the cave (map 31): pulling at the rocks a second
time (event 28 with S12 on) sends the chest a jump from (10,0) down to (10,3). On the
ROM it stayed at (10,0), S74 went on all the same and turned the rocks' pages off, so
there was no second try. Without the chest Sara (event 7) does not wake and S98 never
comes on.

Measured on snes9x, walking the game with the ports' harness: when the route was
asked for, the twelve slots of `route_ev` were events 10 to 21, the bats, which fly
at random at frequency 8. They start with the eight that `walk_may_take` leaves them.
Sara's steps behind the hero are forced routes, in the other four; each time one
ended, `walk_ended` handed her slot to a bat, and she took the next free one. A bat
never ends, so 49 ticks after arriving they had the twelve, and `reclaim_slot`, which
only takes ended routes, found none.

The converter warns `route-slots-short` on 24 maps of the game: it may have happened
on others.

## Log

### 2026-12-23, Tijereta: Found, reproduced and taken

### 2026-12-23, Tijereta: A walker gives its slot up

the-advocate `dda02cab`, ports `tijereta-played`. `reclaim_slot`, when no route has ended,
takes the slot of a walker by type, one out of sight first and one between two steps before
one in the middle of one: its step ends at once on the cell it was going to, it stands as it
faces with its middle column —or steps in place, if its page does—, and `walk_rotate` finds
it another slot. A speed or a flag a route had left on it is lost, as for anyone who gives a
slot up.

On the ROM, before: the test game's rookery (map 816) with twelve flyers in the twelve slots
and the bell still on (10, 4); the port's map 31 with the chest on (10, 0) after S74. After:
the bell on (10, 7), the chest on (10, 3), she takes it, and Sara's scene plays to S98 with it.
Both tests red before and green after on snes9x and bsnes. The ended routes at rest of
`a-route-that-ended-goes-on-costing-the-tick` are merged in: they are still taken first.

### 2026-12-23, Tijereta: Handed over

the-advocate `tijereta-played`, last commit `66a1232e`, with `origin/main` at `e8129a4b` merged in. The
whole test game, on both cores: 13 audio cases red, by the SoundFont I had given it, and green in a
second run of the audio and save cases with the one CI uses; the rest green in the first.
`just test` and `just lint`, and `test_longing_ribbon_story.py` in the ports. ABL's suite was not run.

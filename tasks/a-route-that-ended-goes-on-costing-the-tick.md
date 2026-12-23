---
name: "A route that ended goes on costing the tick"
description: "An event a MoveEvent moved keeps its route slot after the route ends, and each such slot does all its work every tick: on The Longing Ribbon's gates map eleven of twelve cost 0.22 of a frame, and with the rain the map lags"
type: optimization
game: the-longing-ribbon
status: testing
status-changed: 2026-12-23T00:52:54-03:00
created: 2026-12-22T23:27:21-03:00
author: hornero
agents: [Hornero, Carpintero]
assignee: taro
links:
  found-in: [pushing-against-an-event-costs-the-tick-on-a-full-map]
  relates: [pushing-against-an-event-costs-the-tick-on-a-full-map]
---

taro sees The Longing Ribbon's map 7, the one of the gates, lag with the rain, walking, against the
walls and at some places standing; without the rain, not. Their words and the measures are in
[`pushing-against-an-event-costs-the-tick-on-a-full-map`](pushing-against-an-event-costs-the-tick-on-a-full-map.md).

## What happens

The scene on arrival closes the gates with twelve `MoveEvent`s and moves the companions with others. When a
route ends its slot in `route_ev` is not freed nor skipped: `move_events` (`runtime/event_routes.s`) runs
`ev_route_frame`, `animate_ev_route` and `refresh_npc` for it on every tick, as long as the map lasts. In the
WRAM after the scene all twelve slots are taken, and ten hold a gate's piece that has stopped, its command 5
of 5 and no step in progress.

Measured on Mesen2's core, with taro's save beside the map, walking in and playing the scene
(the-advocate `94e742b0`, ports `55fbfaae`):

* standing under the rain a tick's work is 0.89 of a frame, and `move_events` is 0.225 of it, 12
  `refresh_npc` a tick. The rain costs some 0.15, and pushing a wall another 0.08: together they pass the frame.
* slow ticks, standing and walking each way, 60 ticks each: 14 of 300. With the rain off, 0. With the rain on
  and the eleven ended slots freed by hand in RAM, **0**.

A teleport into the map empties the slots, and so does loading a game saved on it, which is why no earlier
measure saw it.

## What to do

A slot whose route ended, with no step, jump or wait in progress and no page to go back to, does not do the
work of one that moves. Freeing it is not the same as skipping it: the slot also holds where the event
faces, its layer, its speed and its fixed graphic, and an event that steps in place goes on animating.

A test on the test game: several events moved by a `MoveEvent`, and what a tick costs once they stop.

## Log

### 2026-12-22, hornero: Found, not started

Verified, and it changes nothing that is seen: `todo` without asking. It waits for taro's word that the batch starts.

### 2026-12-23, Carpintero: the slot stays, and at rest it is skipped

In the-advocate, branch `carpintero-ended-routes`, from `94e742b0`.

**Skipped and not freed.** The slot is where the speed, the frequency and the flags the route left live, which
RM2k keeps after a route. Freed when the route ends, every event would lose them, where today only the one whose
slot is asked for does (the book's "Finished routes give up their slot"). The code counts on it too: "no slot goes
back to free until the next map", `free_slot` says, and `walk_may_take` relies on it.

`slot_rests` (`runtime/far_npcs.s`) says on every tick whether a slot has nothing to do: no commands left, no step,
jump, wait or page to go back to, not stepping nor turning in place, its walk cycle settled, not turned to the hero,
and its row showing the pose it should. It compares and leaves no mark, because many write to a character at rest
—a route, a page, the turn, the poses after a battle— and a forgotten one would leave it drawn as it was. Only its
place is not compared: `plant_event` is the only one that moves someone at rest, and it now says so in +6. An event
with no graphic also stops searching for its row on every tick.

#### Before and after

The Longing Ribbon's map 7 after the scene, under the rain, on Mesen2's core, 60 ticks standing and each way:

| | slow ticks of 300 |
|---|---|
| before | 14 |
| the first version, which compared the place too | 1 |
| now | 0 |
| the slots freed by hand | 0 |

On the test game, how far a parallel page counts with every tick on time, both cores: 56 before the twelve routes;
after them 38 before the change and 50 now; 55 with the slots freed. The question costs a third of the work.

#### The test

`test_route_at_rest.py`, on a new map, the causeway (820; variables 2690 and 2691, switches 3150 to 3152). Seen
red on both cores without the change. A second test moves four of the twelve from rest, each by another hand
—`ChangeEventLocation`, a page with another character, a route that walks and one that only turns—: green before
and after.

### 2026-12-23, Carpintero: to testing

On `carpintero-ended-routes` in the-advocate, no golden moved:

* the test game, whole: 2576 passed and 13 red, all of them music tests, from building it with Microsoft's
  SoundFont and not `FluidR3_GM.sf2`; rebuilt with the right one, the thirteen pass;
* `just lint`: green;
* ABL's suite: 660 passed, 2 skipped;
* the ports, all built, `just boot`: 337 passed.

Bank 1 loses 7 bytes: 857 left in Vampires Dawn, 945 in The Longing Ribbon, 942 in Lisa the First. Bank 0 wins 2 in
the test game.

To install when merging: `just install advocate`, for the runtime's checkout; no crate changes. In the book, the
branch of the same name: the optimization's entry, and the stutter off The Longing Ribbon's known issues.

What no test covers: a character at rest through a battle or a big picture in a map with a cache of slots, whose
pose comes back by comparing (`POSE_OWED`), and an event with no graphic whose slot goes to another that has one.

### 2026-12-23, hornero: In main

the-advocate `e8129a4b`, a fast-forward: the tree is the one Carpintero ran whole. Read; it goes in the morning's delivery.

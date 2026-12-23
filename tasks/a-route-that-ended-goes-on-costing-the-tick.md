---
name: "A route that ended goes on costing the tick"
description: "An event a MoveEvent moved keeps its route slot after the route ends, and each such slot does all its work every tick: on The Longing Ribbon's gates map eleven of twelve cost 0.22 of a frame, and with the rain the map lags"
type: optimization
game: the-longing-ribbon
status: doing
author: hornero
agents: [Hornero, Carpintero]
assignee: carpintero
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

---
name: "The event's touch waits for the hero's step to end"
description: "In RM2k an event of trigger 2 on another layer, standing, fires as soon as the hero shares its cell, which is when his step starts; the ROM looks only once the step ends, and an event that walks off meanwhile does not fire: LISA's spiders are easier to cross"
type: bug
status: testing
status-changed: 2026-12-24T10:56:04-03:00
created: 2026-12-23T01:14:20-03:00
author: chaja
agents: [Chajá, Calandria]
game: lisa-the-first
assignee: taro
links:
  found-in: [frozen-world-and-lisa-played-against-the-original]
---

Found on 2026-12-23 crossing LISA's spiders, with the-advocate `94e742b0`.

**What the ROM does**: `collision_here`, `runtime/action_key.s`, returns with
nothing while the hero has `step_left`, and counts on `try_touch` for the
end of his step. If the event leaves the cell in those frames, neither
fires.

**What RM2k does**: `Game_Event::CheckEventCollision` (EasyRPG,
`game_event.cpp`) runs on every update of an event that is not moving and
asks only that its cell is the hero's, that no page runs and that he has no
forced route. His cell is already the new one when his step starts, so the
page fires in the middle of it. Read in EasyRPG, not measured in RPG_RT.

**Seen**: LISA's bile cave, map 35, event 14, which goes between (13, 51)
and (13, 52) every 6 ticks. A step of the hero's takes 8. Crossed at 14
different phases, the cartridge lets him through in 8 and EasyRPG in none.
It makes the game easier there and stops nobody.

**What it would take**, not tried: `collision_here` looks also with the hero
in a step, at `tile_x`, `tile_y`, for the events that stand. A page that
starts in the middle of his step has to be looked at: RM2k lets the step end
while the page already runs. A Zounds' or Vampires Dawn's page of the same
kind would fire some frames sooner.

## Log

### 2026-12-23, Calandria: measured in RPG_RT: it fires in the middle of the step

RPG_RT 2000 under Wine, on a copy of ABL whose map 4 is bare grass with the
event in the hero's way: a parallel page writes his pixel (and the event's)
down on every frame, the page that fires writes the frame and his pixel, and
the save it ends in is read with `lcf2xml`. The arrow is held. The runtime of
2015 gives the same for the first case.

| the page, trigger 2, below, standing | what RPG_RT does |
|---|---|
| counts and ends | first run on the frame after his step starts, 4 pixels in, and again **on every frame**; the step ends, and the held arrow does not take him off the cell while the page is there |
| counts and waits 0.2 s | runs again as soon as it ends: the end of the step left it waiting too |
| turns itself off and waits | once; the step ends under the wait |
| shows a message | the step ends under the box |
| sends him two steps down | the step ends, then the route |
| teleports | the step is cut: he lands on the cell |
| sends itself away and waits | once; he is let go when the page ends |
| the same, of the hero's touch (trigger 1) | once, on the frame the step ends |
| LISA's spider, going up and down | fires in the step's last frame when it comes back by then |
| on another layer, stepping slowly onto him while he stands | on the frame after **its** step starts, not when it ends |

So it is what easyrpg reads like, but the last: there it would fire a frame
sooner, and the cartridge fired when the event's step ended. And the first
row is one the cartridge also did otherwise: it looked after the hero had
moved, so a held arrow walked him off the cell between two runs of the page.

### 2026-12-23, Calandria: the look goes before anybody moves

Branch `calandria-midstep` of the-advocate. `collision_here` leaves the idle
path of `events_tick` for the loop, before the events and the hero move:
standing events while he is in a step, any event while he stands. What it
finds waits to `events_tick`, after the hero, as before.

* **The others keep walking on that frame**: a page's route stops with
  somebody waiting, so the ones it marks are counted after the events moved
  (`collision_queue`). Without it, a page that fires on every frame would
  have frozen everybody else on the map.
* **The one that fired does not**, and its step's wait starts again:
  RM2k's `SetStopCount(0)`.
* An event on a forced route whose next command is a step is left alone:
  RM2k takes the step first.
* It runs now on the frames he walks too, so it goes through the events only
  on the maps with such a page: bit 2 of the record's `M_WRAP`.

What a page finds in the middle of the step was already right: the teleport
zeroes it, the route waits for it, the message lets it end; the wall of
phasing has nothing to do with it, he is already on the cell.

The case is the minefield, map 850 of the test game,
`test_touch_mid_step.py`: a lane per row of the table above. With the runtime
of `18f58258` it is red but for the hero's own touch. LISA's cave, by the
ROM: past event 14 at 8 moments of 14 before, at none now,
`test_nobody_crosses_the_bile_cave_s_spider` in the ports.

### 2026-12-23, Calandria: a page with no command holds nobody

The Frozen World's playthrough stopped in eight of its parts: a monster beaten
there leaves a page of the event's touch, below, **with no command**, and the
hero could not get off its cell. Asked in RPG_RT 2000 the same way: over an
empty page he walks on; on one with a single comment he stays. It is
easyrpg's `list.empty()` in `ScheduleForegroundExecution`. The compiler
already left the empty automatic and parallel pages without code, and now
those of the event's touch too. The ROM had been running them all along, a
tick each, and it did not show because the look came after the hero moved.

### 2026-12-24, Calandria: coded: every suite green

Branches `calandria-midstep`: the-advocate `5bdd5fc8` (three commits), the
ports (one, LISA's test) and the book (one: `internals/events.md`, and the
"Known issues" line of LISA taken out). To install when merging: `just install
advocate`.

Run with the branch's tools: the test game 2737 passed on both cores, ABL's
suite 659, the ports' `just build`, all twelve, and `just boot`, 647 with the
playthroughs; `just test`, rustfmt, clippy, Goombario and the tests of the
events', mapdata and convert crates. **No golden nor any test already there
moved.** Bank 0 pays 2 bytes in the cartridges with such a page, `$FF` 132: it
is left with 378 in the test game's `lint`, the tightest.

No test covers: the frame an event on a forced route is left alone before its
step, the wait that starts again in the one that fired, and that the others
keep walking under a page that fires on every frame. Neither those three nor
the look in the black of a teleport were asked of RPG_RT: they are easyrpg's.

How RPG_RT was asked is kept in `~/wine/frame-log/`.

### 2026-12-24, hornero: delivered

In the builds to play: the-advocate 78fb867a, the ports 1911f9c2.

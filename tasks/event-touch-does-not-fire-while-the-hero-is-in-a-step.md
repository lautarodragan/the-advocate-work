---
name: "The event's touch waits for the hero's step to end"
description: "In RM2k an event of trigger 2 on another layer, standing, fires as soon as the hero shares its cell, which is when his step starts; the ROM looks only once the step ends, and an event that walks off meanwhile does not fire: LISA's spiders are easier to cross"
type: bug
status: doing
status-changed: 2026-12-23T20:30:34-03:00
created: 2026-12-23T01:14:20-03:00
author: chaja
agents: [Chajá, Calandria]
game: lisa-the-first
assignee: calandria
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

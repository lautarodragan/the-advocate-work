---
name: "The build suggests baked_events where it would give colours back"
description: "A still event drawn as an object in colours that are not its own could go into the background and have them back; the build knows both things and says neither together, so Ib went without the key until taro saw a square on a wall"
type: feature
status: doing
status-changed: 2026-12-24T20:03:49-03:00
created: 2026-12-24T14:01:16-03:00
author: hornero
assignee: huron
agents: [Hurón]
---

taro, 2026-12-24, on [`ib-events-that-cover-the-wall-show-as-a-square-of-another-grey`](ib-events-that-cover-the-wall-show-as-a-square-of-another-grey.md):

> Estaría bueno que el build sugiera baked_events cuando podría tener sentido, no?

**When it makes sense**, with nothing to tune: a map where `baked_events` is
off, and a still event that could be drawn into the background —the same
question `select` in `rm2k-snes/wally/src/posed.rs` answers with the key on—
is today drawn with a sprite palette that is not its own, or is left out. The
background takes an event only if it merges no colour, so there it would
have them all.

**What the build says**: one line for the whole game, as the decisions not
yet taken: how many events, on which maps, the key to write, and that it
costs background tiles. Only the event's own rules are looked at; whether
its tiles fit the map is known only by converting it, and the line says so.
Not said when the project has the key, `false` included: that is a decision
taken.

The same goes for `baked_events_over_panoramas`, on the maps where the
panorama is what keeps them out.

To check it: Ib without the key names map 4 and events 51 to 59; A Blurred
Line, Zounds and Vampires Dawn, which have it on, say nothing.

---
name: "The Longing Ribbon: the figures of map 103 miss pieces"
description: "\"FARCHIE!\" builds two figures and a face out of sixty-seven events; forty of them want a slot of a cache of nineteen, a line asks for up to 43 slivers with the hero, and one screen for 137 objects of the 128, so pieces are not drawn"
type: bug
status: todo
status-changed: 2026-12-22T05:45:51-03:00
created: 2026-12-21T21:33:44-03:00
author: cardon
game: the-longing-ribbon
assignee: hornero
links:
  relates: [an-event-drawn-with-a-tile-takes-an-object-four-times-its-size]
---

![The same screen on main, on the left, and with the tiles as small objects, on the right](images/the-longing-ribbon-s-map-103-figures-miss-pieces/main-and-small-tiles.png)

Map 103 with the hero on (8, 7), 60 ticks after a door's teleport, snes9x: `main`
(`9c556f25`) on the left, the branch `cardon-tile-events` on the right. It is better there and
still not whole.

What it runs out of, on the branch:

* **Slots**: 40 of its events, drawn with CharSets, can be on screen at once and its cache has 19.
  This is what leaves most of the pieces out.
* **Slivers**: lines of up to 39, of the 34, and four more with the hero on them.
* **Objects**: 137 at camera (9, 0), of the 128. It is the only map of the game whose characters
  alone pass them, by `tests/objects_per_line.py the-longing-ribbon` in the ports; past the 128
  the characters furthest back go. The next is map 7, with 104.

The pieces are still events over a flat background: drawn into the background's cells, as the
still events of other games are, they would take none of the three. Not looked at: whether their
routes and pages allow it.

## Log

### 2026-12-21, Cardón: Opened

Opened from the measurements of the gates.

### 2026-12-22, hornero: promoted by Hornero

What RM2k draws whole and the port does not, measured with its three limits. First step: whether those forty events' pages and routes stay still, which is what the converter already asks to draw an event into the background; if they do and it leaves them out, why. If they move, it comes back to a draft with what was seen.

### 2026-12-24, Calandria: the two that dance are held still on purpose

Forty of its events are two figures that dance: each has a route of its own that turns it
and changes its graphic, all with the same commands, so they go in step. Since
[`order-34-in-a-page-own-route`](order-34-in-a-page-own-route.md) such a route is walked,
but the console walks twelve at once: a third of the pieces would dance and the rest stay.
The converter leaves them all still, as they were, and says `own-route-out-of-step`.

To make them dance, one slot would have to lead every event in step with it, each with its
own graphics. Not tried.

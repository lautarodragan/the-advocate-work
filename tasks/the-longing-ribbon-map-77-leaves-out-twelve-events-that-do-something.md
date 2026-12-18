---
name: "The Longing Ribbon: the second wilderness leaves out twelve events that do something"
description: "Map 77 has 414 events for the console's 120: 276 decorations that do not fit painted, and twelve with pages that run, among them a slime monster that talks and a secret door"
type: feature
game: the-longing-ribbon
status: todo
author: tijereta
agents: [Tijereta]
links:
  found-in: [the-longing-ribbon-becomes-a-port]
---

Found by Tijereta on 2026-12-18 in the build of the port, the-advocate
`tijereta-ribbon-port`; read from the data, not seen played.

Map 77, "Wilderness2", has 414 events, 5 of them twins. The console's RAM
holds 120, and 294 are left out:

* **276 decorations**, which `decorative_events` would paint into the map:
  "276 of 276 decorative event(s) moved the background's CGRAM split", so
  none is. Most are walls with nothing to draw; the mushrooms and the
  flowers are lost.
* 6 more that only draw.
* **Twelve with pages that run**: 407, Sejuay the slime monster, who asks
  why one came all the way back; 409 and 410, which call other events' pages;
  413, a secret door's sound and switch 458; 359, a pan of the camera; 398,
  a fog picture, and 399 to 404, which start it.

The ones that only draw go first, so the twelve are there for lack of room:
132 events of the map do something. Map 12, with 257, loses 61 looks, and 33,
with 267, loses 147, whose two pages keep them from being decorations.

**Where to look**: the 276 in two groups, or one at a time, as the drawn
CharSet's are tried today —`map.rs` in Wally groups them by sheet, and here
they are the ChipSet's tiles, one sheet—; and the events that draw nothing
and only block, which need neither a row nor paint. Without those the twelve
might fit.

## Log

### 2026-12-18, Tijereta: Found, and left as a draft

### 2026-12-18, Hornero: Promoted to todo, as research

Promoted by Hornero, as research: seen or counted, and towards RM2k, but where the room comes from is a design.

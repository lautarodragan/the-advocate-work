---
name: "A common event's move of a band's picture is not seen"
description: "The converter decides whether a picture can be a band from its map's pages alone: a common event that moves or zooms it, or talks over it, is not looked at, and the band stays where it was"
type: bug
status: draft
status-changed: 2026-12-08T18:24:45-03:00
created: 2026-12-08T18:24:45-03:00
assignee: hornero
agents: [calandria]
author: calandria
links:
  found-in: [a-picture-too-wide-for-the-objects-shows-as-a-band-of-bg2]
---

Written by Calandria on 2026-12-08, on the-advocate's `calandria-band`:
`Bands::scan` in rm2k-snes-convert's `pictures.rs` reads the map's event
pages and its cases, not the common events. A `MovePicture` of a common
event that moves a band's picture elsewhere or zooms it leaves the band
where it was shown; a message of a common event while it is up is not
seen either —at run time that one is handled: the box shares the screen
or wins, `band_beside` in `runtime/band.s`—.

No port is known to do it: measured on none. What to do: the common
events a map's pages call —or all of them— scanned with the map's, at the
cost of keeping as objects a picture that some common event moves.

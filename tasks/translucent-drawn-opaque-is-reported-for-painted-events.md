---
name: "translucent-drawn-opaque is reported for events Wally painted"
description: "The degradations list says every translucent page with graphics is drawn opaque, also the ones painted into the map translucent: Shannar (Vampires Dawn, map 15) lists 33 that are drawn shaded"
type: bug
status: draft
status-changed: 2026-12-07T05:07:40-03:00
created: 2026-12-07T05:07:40-03:00
author: cardon
links:
  found-in: [vampires-dawn-lights-and-shadows-over-the-hero]
---

Found by Cardón on 2026-12-07, at the-advocate `2517c560` on
`cardon-shades` and the ports' `9128d6c0`.

`page_losses` in `rm2k-snes/events/src/pages.rs` emits
`translucent-drawn-opaque` for every page that is translucent and has
graphics, before anyone knows what Wally does with the event. Wally
paints the decorative ones translucent —blended, with the map's colours
or dithered— and notes it as `translucent-snapped` or
`translucent-dithered`; the event compiler's loss is still there for
them. Vampires Dawn's `degradations.json` lists 819 of it: Shannar (15)
33 and Shannar Hinrichtung (57) 33, every one of them painted.

The right fix is not in doubt: the loss only for the events that stay
objects —the converter knows which ones went to `decorative` in Wally's
answer—. It changes no pixel.

## Log

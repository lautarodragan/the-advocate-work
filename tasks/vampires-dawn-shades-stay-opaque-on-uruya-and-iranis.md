---
name: "Vampires Dawn: the shades stay opaque on Uruya and Iranis"
description: "On maps 165 and 167, 21 of 43 and 37 of 60 translucent shadows above the hero do not fit painted even with each tile's own colours, and stay objects, opaque over the hero"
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

Uruya (165) and Iranis (167) have 8-bit backgrounds that already lose
colours without their shadows: their conversion without them merges
43,225 and 16,059 pixels of the ground. Painted with each tile's own
colours —the cheapest stage, which brings no colour— the shadows still
add to what is merged, at best 45,744 and 16,752, past
`GROUND_LOST_MAX` (341 more). So the fallback keeps a group at a time,
and 21 of 43 and 37 of 60 stay objects, drawn opaque over the hero.
Wald12 (399) was the same before the tile's-colours stage, and now fits.

Measured and not useful, on `cardon-shades`: preferring, inside the
tile, colours the map had not merged already (no gain on either), and
painting the shades on the ground only, not over the tiles above (none).

What could be chosen, for taro:

1. **A looser threshold for shades drawn with the map's colours**: they
   bring no colour; the extra merged pixels are the ground's loss moved
   by the new packing. 165 needs about +2,500, 167 about +700. Not
   measured: what the ground looks like then.
2. **Leave them objects**, as today.

## Log

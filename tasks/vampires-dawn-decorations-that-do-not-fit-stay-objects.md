---
name: "Vampires Dawn: decorations that do not fit painted stay objects"
description: "With decorative_events on, 43 maps keep some decorations as objects because painted they cost the map more merged colours than GROUND_LOST_MAX: the houses' shadows of map 57 among them, still opaque over the hero"
type: bug
status: draft
status-changed: 2026-12-04T06:45:25-03:00
created: 2026-12-04T06:45:25-03:00
author: cardon
links:
  found-in: [vampires-dawn-tops-of-towers-trees-and-graves-are-not-drawn]
---

Found by Cardón on 2026-12-04, at the-advocate `cardon-bake-above-the-hero`
(`3267f2b6`) and the ports' `a953b1b0`, with `decorative_events = true`.

The converter's log says it map by map: `N of M decorative event(s) moved
the background's CGRAM split, so they are drawn` —as objects—. On that
build, 43 maps; the most: 429 (71 of 71), 99 (33 of 69), 167 (37 of 60),
225 (46 of 52), 239 (30 of 44), 165 (21 of 43), 57 (36 of 36), 9 and 6
(30 and 27 of 30). A translucent one above the hero left as an object is
drawn opaque over him: the houses' shadows of map 57, as in taro's
`house-shadow-*` captures.

Measured on map 57 with a throwaway print in `decor_fits` (wally's
`map.rs`): its 36 decorations, the shadows dithered, merge 478 pixels of
the map's colours more than without them, and `GROUND_LOST_MAX` lets 341;
blended, 4,481. Map 150, the same town at another time, fits 35 of 36,
and map 15 all of them.

Also seen on that build, against the setting off: map 291's raindrops
are lent a palette (`[6, 6, 7] as [11, 11, 13]`), and map 95's ChipSet
animation leaves 33 of its 75 water tiles still on their first drawing
—the river the RAM used to leave out, now painted, brings more water
drawings than WRAM holds—.

![Map 57 from (31, 9): no shadow by the house, where map 15, the same town, has it.](images/vampires-dawn-decorations-that-do-not-fit-stay-objects/map-57.png)

## Log

### 2026-12-04, Hornero: kept as a draft

Kept as a draft by Hornero when merging Cardón's branch: where a translucent
shade above the hero goes is taro's question in
`vampires-dawn-lights-and-shadows-over-the-hero`, and how this one is
fixed follows from that answer.

### 2026-12-04, Hornero: taro answered

Under the hero, without darkening it, and without dithering: see
`vampires-dawn-lights-and-shadows-over-the-hero`. Still a draft, for the
next backlog pass, with that task back in `todo`.

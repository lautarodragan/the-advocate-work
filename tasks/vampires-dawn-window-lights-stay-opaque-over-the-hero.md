---
name: "Vampires Dawn: the windows' beams of light stay opaque, over the hero"
description: "126 VDlicht events —daylight through a window, translucent above the hero in RM2k— have two more pages for night and indoor rain, so they are not decorations: they stay objects, drawn opaque over the hero"
type: bug
status: draft
author: cardon
links:
  found-in: [vampires-dawn-lights-and-shadows-over-the-hero]
---

Found by Cardón on 2026-12-04, at the-advocate `cardon-bake-above-the-hero`
(`3267f2b6`) and the ports' `a953b1b0`, with `decorative_events = true`.
taro's `light-1..3` against `light-rpg-rt-1..2`, in
`/shared/bug-reports-etc/vampires-dawn/wrong-layer-or-priority/`.

The beams of light through the windows are `VDlicht` events (characters 1
and 2), translucent and above the hero: 126 of them, on maps 29, 31, 32,
33, 37, 39, 40, 45, 46, 47, 48, 49, 75, 76 and 87. Each has three pages:
the light without conditions, and two that draw nothing under switches 33
(`Es ist Nacht`) and 36 (`Innenregen`). With more than one page they are
not decorations (`decor::select` in wally, `trim::decorative` in the
converter): they stay objects, and an object is drawn opaque (see the
book's "Translucent events end up opaque"), over the hero.

To see it: map 31 in the port, from the cell (15, 7), by day.

![Map 31 by day, from (15, 7): the beams, opaque, over the floor and whoever walks under them.](images/vampires-dawn-window-lights-stay-opaque-over-the-hero/map-31-by-day.png)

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

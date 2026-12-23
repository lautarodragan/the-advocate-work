---
name: "Vampires Dawn: the torches' glow is opaque, over the hero"
description: "84 Torch events, translucent above the hero and animated, cannot go into the layer above, which does not animate: they stay objects, drawn opaque over the hero"
type: bug
status: draft
status-changed: 2026-12-04T06:45:25-03:00
created: 2026-12-04T06:45:25-03:00
author: cardon
links:
  found-in: [vampires-dawn-lights-and-shadows-over-the-hero]
---

Found by Cardón on 2026-12-04, at the-advocate `cardon-bake-above-the-hero`
(`3267f2b6`) and the ports' `a953b1b0`, with `decorative_events = true`.

The torches' glow is `Torch` events, one page each, translucent, above the
hero and with a stepping animation (`animation_type` 1, and 3 for four of
them): 84 events on maps 18, 19, 50, 53, 54, 55, 77, 86, 122, 125, 152,
153, 220, 221, 238 and 241. The layer above does not animate, so
`decor::select` in wally leaves an animated one above the hero out of the
decorations: they stay objects, drawn opaque (see the book's "Translucent
events end up opaque"), over the hero. Gang links 2's torches, in
`/shared/bug-reports-etc/vampires-dawn/` (copied here as
`images/vampires-dawn-torches-glow-opaque-over-the-hero/taro-gang-links-2-*.png`
on 2026-12-08, before taro emptied that folder), may be the same; not
checked.

To see it: map 18 in the port, next to any torch.

![Map 18 from (10, 10): the torches' glow, opaque circles on the walls.](images/vampires-dawn-torches-glow-opaque-over-the-hero/map-18.png)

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

### 2026-12-07, Cardón: measured again

Measured again from the-advocate `c4f19082` and the ports `9128d6c0`, in
`vampires-dawn-lights-and-shadows-over-the-hero`: `Torch`'s translucent
events are 193, every one animated, 84 above the hero —the ones this
draft names— and 109 on the hero's layer, on 30 maps. The shades' fix
there (`606bba19` and `2517c560` on `cardon-shades`) does not reach
them: the layer above has a single drawing, so one above the hero that
animates is still not a decoration.

What would put them under the hero, for taro to choose: one above the
hero painted into the lower layer only, animated with the ChipSet's
water —the water's pace, not the event's, as the decorations below the
hero already are—, and with the colours the map has, as the shades.
Where the layer above draws over it, the glow would not be on those
tiles. Not done: it changes the flame's pace and what the glow covers,
a look to choose, and it was not this task's to measure.

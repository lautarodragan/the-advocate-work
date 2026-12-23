---
name: "A hero with no graphic loses his block to a graphic events share"
description: "With no leader drawn, Wally keeps block 0 for the hero only for the graphics it knows he can take; one a route also gives an event is left out, and if the hero takes it on such a map he shares block 0 with the map's first slot"
type: bug
status: draft
status-changed: 2026-12-11T01:33:22-03:00
created: 2026-12-11T01:33:22-03:00
author: tijereta
links:
  found-in: [the-way-the-hero-is-not-drawn-on-e1map1]
---

Found by Tijereta on 2026-12-10, fixing
[`the-way-the-hero-is-not-drawn-on-e1map1`](the-way-the-hero-is-not-drawn-on-e1map1.md),
on the-advocate `1f99224b` plus that task's branch `tijereta-hero-graphic`.
Not seen in any game: read in the code.

**What happens**: the console always draws the hero from block 0 of the
map's sprite bank. Wally keeps that block for him (`Slot::Hero`, in
`rm2k-snes/wally/src/map.rs`) when a leader has a graphic, and since that
task also when no leader has one but the map's table has a graphic the
hero can take, `hero_takes`: those only the hero shows (`hero_graphics`)
less the `ChangeSpriteAssociation` pairs only actors who never lead are
given (`scan::others_dressed` in rm2k-snes-convert). Two cases fall
outside it:

* **A graphic a route also gives an event**: `hero_graphics` leaves out
  the graphics in `graphics_on_events` of the event compiler's scan,
  because those need their colours in the map's palette. A map whose
  leaders have no graphic, where the hero is given —by a
  `ChangeSpriteAssociation` or his route's command 34— a graphic that an
  event's route also takes, keeps no block for him.
* **A graphic a `ChangeSpriteAssociation` gives only to non-leaders and
  the hero's own route also gives him**: `others_dressed` takes it out.

In both, the hero and the map's first slot would draw each other's pose,
as Rhue did on The Way's E1Map1.

**Why it was not fixed there**: the scan says which graphics a route gives
an event, not which a route gives the hero, so telling these cases apart
needs a new field in the scan's answer (`ScanMap`,
`rm2k-snes/events/src/answer.rs`); keeping block 0 for every drawn graphic
of the table instead would cost a block on every map of a game led by
someone with no picture —every map's table carries every association—,
and took the test game's `nobody` cartridge's clearing off the empty
sprite bank `test_nobody_drawn.py` needs.

**Reproduce**: none in a game yet. In the test game, the
`nobody-dressed` cartridge with a route that gives the hero a graphic the
Mover also takes.

## Log

### 2026-12-11, hornero: Kept as draft by Hornero

Kept as a draft when merging Tijereta's branch: it is read in the code, and no
game shows it. Telling the two cases apart needs a new field in the scan's
answer, which is not worth it until a port hits it. It is promoted when one
does, or when a test-game case reproduces it.

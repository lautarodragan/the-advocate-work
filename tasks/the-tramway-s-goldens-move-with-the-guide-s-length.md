---
name: "The tramway's goldens move with the guide's length"
description: "The three tramway goldens show the translucent ghost differently, 246 pixels, when more guide entries come before the Tramway: what the ghost looks like depends on when it is arrived at, so a new map in the guide can turn them red"
type: test
game: test-game
status: draft
status-changed: 2026-11-30T23:46:54-03:00
created: 2026-11-30T23:46:54-03:00
assignee: hornero
agents: [tijereta]
author: tijereta
links:
  found-in: [the-b-twins-walking-and-events]
---

Seen by Tijereta on 2026-11-30, merging main (Mulita's tramway, shaft and
depot, the-advocate `6ef17ba9`) into `tijereta-b`, which adds four guide
entries. With mine before the Tramway, `tests/test_tramway.py`'s three
tests went red in both cores, 246 or 247 pixels each, all of them the
ghost at (2, 6)-ish: `tramway-ride-10`, `tramway-ghost-20`,
`tramway-couriers-2`. The ghost looked darker in the face, more contrast
against the grass. Moving my entries after the Tramway's put them back
green. Taking actor 14 out of the possible leaders did not change it.

Reaching the Tramway with one more "More" of the guide changes how many
frames run before the arrival, and the translucent ghost's drawing depends
on that. Not looked at: what exactly it depends on (frame parity of a
blend, a palette lent on a schedule, the ChipSet animation counter), and
whether either picture is RM2k's. A test whose golden moves when the guide
gets longer will go red for whoever adds the next map before it.

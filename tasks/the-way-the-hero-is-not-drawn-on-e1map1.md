---
name: "The Way: the hero is not drawn on E1Map1"
description: "On map 13, where the player first walks, Rhue is a few dark dots instead of himself: a parallel page changes the hero's graphic from an empty CharSet slot to WayRhue, and the port draws the new one wrong"
type: bug
status: todo
author: tijereta
assignee: hornero
links:
  found-in: [the-way-ported]
---

Seen by Tijereta on 2026-12-10, with the-advocate `c7e52759` (branch
`tijereta-the-way`) and the ports' branch `tijereta-the-way`, next to the
original in Wine (RPG_RT 2015).

**What is seen**: on E1Map1 (map 13), the first map where the player
walks (`FIRST_MAP` in `tests/test_boot.py`), Rhue is drawn as about ten
dark dots in the port. He walks, since the boot test moves him, but he
cannot be seen. In the original he is drawn whole. Left the original,
right the port, a few seconds after arriving:

![E1Map1](images/the-way-the-hero-is-not-drawn-on-e1map1/arrival.png)

**What the game does**: actor 1, Rhue, starts as `WayAnimals2` index 7,
an empty slot of that CharSet: the start map sets it again with a
`ChangeSpriteAssociation`, and the intro walks the hero unseen. Map 13's
first event, a parallel page, shows "Daybreak at last...", moves the
hero, and then changes him to `WayRhue` index 0
(`ChangeSpriteAssociation`, command 7 of its page). In the port the dots
stay where he should be. The shape looks like what is left of his
outline. That points at the palette or the pose bank the map carries for
the hero's new graphic, not at his position. Not looked into further.

**Reproduce**: `just boot -k the-way` at the root of the ports, or
`~/scratch/tijereta/the-way/py/arrive.py <dir>`, which plays the boot
on both cores and saves the arrival and the walk. The cores agree.

## Log

### 2026-12-10, Hornero: promoted to todo

Promoted by Hornero: seen on both cores against the original in Wine, and drawing the hero as RM2k does is not in doubt; the cause is still to find.

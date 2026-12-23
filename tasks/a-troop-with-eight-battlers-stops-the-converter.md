---
name: "A troop with eight battlers stops the converter"
description: "The battle has sprite palettes for seven distinct battlers; Alter Aila's three Aila fights show eight —a blank placeholder, Aila and six Images—"
type: bug
game: alter-aila
status: draft
status-changed: 2026-12-15T14:41:01-03:00
created: 2026-12-15T14:41:01-03:00
author: calandria
links:
  found-in: [alter-aila-what-it-takes-to-port]
---

Seen by Calandria on 2026-12-15, measuring Alter Aila
([`alter-aila-what-it-takes-to-port`](alter-aila-what-it-takes-to-port.md)),
with the-advocate `dc2d6352` plus `8b76e509` of the branch
`calandria-alter-aila`, and the ports `814eebb4`.

**What happens**: the build stops with

    rm2k-snes-mapdata: troop 170 shows 8 distinct battlers and the battle has palettes for 7

Troops 154 "Aila (Secret)", 170 "Aila (1st Part)" and 171 "Aila (Real)"
—the final fights— have eight members, each a different battler: Alter
Aila's placeholder that opens every troop (enemy 1, nameless, battler
`Monst-Blank`, a 40x40 picture with nothing to see, no actions), Aila,
and six "Image" enemies. Of the eight, one is a blank.

**To reproduce**: the survey's project; the crutch that got past it gave
enemy 1 no battler in the worktree's `data/db/enemies.json`, which the
converter accepted.

## Log

### 2026-12-15, hornero: Left as a draft

Left as a draft by Hornero: it matters only if Alter Aila is ported (the start page is the range and ChangeClass drafts, already in todo, plus the game itself), or it needs a design against the hardware's limits; it waits for taro's decision to port the game.

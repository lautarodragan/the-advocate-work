---
name: "Alter Aila: the start page does not compile"
description: "Map 1's autostart page sets the whole game up —party, levels, classes, the hero's graphic— and is kept out by a switch range of 216, a variable range of 100, twelve ChangeClass and two ChangeEquipment; New Game stops on a black map"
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

**What is seen**: on the cartridge, New Data goes to map 1 "Start", black,
with an invisible hero that has control, and nothing else happens. In
RPG_RT map 1's one event, "Initiate", an autostart page, adds the twelve
actors, gives items, sets levels and classes, calls common events 53, 29,
30, 12 and 6 (the last sets the hero's graphic), and teleports to the
prologue, map 14, or skips it to 271.

**Why**, from `culprits.json`: the page has 17 culprits —
`ControlSwitches [1, 1, 216, 1]` and `[1, 234, 320, 1]`, ranges past the
compiler's `MAX_RANGE` of 64 (`rm2k-snes/events/src/compile.rs`: "an
absurd range of switches is not unrolled"); `ControlVars [1, 1, 100, …]`,
variables 1 to 100 to zero; twelve `ChangeClass`, RPG Maker 2003's; and two
`ChangeEquipment` that equip actor 1 with items 116 and 117—.

**To reproduce**: build the survey's project and start a New Game; or
read map 1 in `culprits.json`.

## Log

### 2026-12-15, hornero: Left as a draft

Left as a draft by Hornero: it matters only if Alter Aila is ported (the start page is the range and ChangeClass drafts, already in todo, plus the game itself), or it needs a design against the hardware's limits; it waits for taro's decision to port the game.

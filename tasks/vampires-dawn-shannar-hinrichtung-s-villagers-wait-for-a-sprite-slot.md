---
name: "Vampires Dawn: Shannar Hinrichtung's villagers wait for a sprite slot"
description: "On map 57 five villagers on the scaffold, right above Asgar, are not drawn until others leave the screen: the map's cache of sprite slots has 9, and up to 25 events start on screen at once"
type: bug
game: vampires-dawn
status: draft
status-changed: 2026-12-07T19:37:11-03:00
created: 2026-12-07T19:37:11-03:00
author: mulita
agents: [Mulita]
links:
  found-in: [vampires-dawn-shannar-s-villagers-do-not-flee-from-asgar]
  relates: [sunset-towns-crowds-wait-for-a-slot]
---

Seen by Mulita on 2026-12-07, with the-advocate `b1db0d13` and the ports
`c84211b8`, and on the branches `mulita-flee` alike, while fixing
[`vampires-dawn-shannar-s-villagers-do-not-flee-from-asgar`](vampires-dawn-shannar-s-villagers-do-not-flee-from-asgar.md).
Seen in snes9x through the ports' harness, not played.

**What is seen**: on Shannar Hinrichtung (57), with switch 56 on and Asgar
beside the scaffold at (22,29), the five villagers that start on rows 27
and 28 —EV0038, EV0063, EV0078, EV0079 and EV0102— are not drawn: the
scaffold is empty above him. They show one by one as the others flee off
the screen. The four below him, on rows 35 and 36, are drawn.

![The arrival: nobody on the scaffold above Asgar](images/vampires-dawn-shannar-hinrichtung-s-villagers-wait-for-a-sprite-slot/arrival.png)

**Why, from the build**: the converter's log for map 57 says "65 events
take a slot of a cache of 9 when they come into view … by where they
start, up to 25 are on screen at once and the cache has 9 slots: the ones
drawn last wait for one". Not the PPU's line: those rows carry five or six
characters, some 24 slivers of the 34. Which rows hold the cache's slots
was not looked at in RAM.

**To reproduce**: the session of the ports' `tests/test_walkers.py`
`test_shannar_s_villagers_flee_from_asgar` —a new game, switch 56 written,
`go_to_map(57, 22, 29)`— and the screen on arrival. Captures in
`/shared/captures/2026-12-07-vd-villagers-flee/`.

## Log

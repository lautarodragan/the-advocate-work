---
name: "Unterwegs in Düsterburg: fifteen maps do not fit VRAM"
description: "Fifteen maps, two beside where the player first walks and one of the intro, stop the build for VRAM: nine have no room for the message window, four no layout for their panorama in mode 1, two no layout at all; the sprites' tiles are what overflows"
type: feature
game: unterwegs-in-dusterburg
status: queued
author: chaja
agents: [Chajá]
assignee: hornero
links:
  found-in: [unterwegs-in-dusterburg-what-it-takes-to-port]
  relates: [vampires-dawn-maps-that-dont-fit-in-vram, a-map-that-does-not-fit-vram-could-go-at-4-bits]
---

Found by Chajá on 2026-12-15 measuring what porting Unterwegs in Düsterburg
1.3 (English) would take, with `baked_events` and `decorative_events` on
—what ABL and Vampires Dawn use—. Each stops the whole build; all fifteen
are in `excluded` of the ports' `chaja-uid` `unterwegs-in-dusterburg/
advocate.toml`, with their numbers.

| map | name | what it says | background, sprite, upper (, panorama) tiles |
|---|---|---|---|
| 2 | Krötenwald | no room for the message window | 625, 734, 161 |
| 4 | Gasthaus | the same | 529, 414, 273 |
| 122 | Zur Burg | the same | 586, 990, 139 |
| 178 | eingang | the same | 926, 1502, 280 |
| 221 | SCHÖPPELBRUNN | the same | 805, 1566, 319 |
| 298 | boxring | the same | 230, 5662, 31 |
| 312 | # zentrum-rechts | the same | 917, 1374, 131 |
| 313 | # Hafen-oben links | the same | 720, 1502, 214 |
| 314 | # Hafen-oben rechts | the same | 588, 1630, 162 |
| 17 | Wolfswald-Vorspann | no layout for a panorama in mode 1 | 170, 1016, 166, 564 |
| 205 | Uhrturm | the same | 209, 414, 270, 748 |
| 217 | Halle | the same | 249, 478, 236, 748 |
| 220 | finale-Uhrturm | the same | 212, 606, 268, 752 |
| 99 | Wolfswald | fits no VRAM layout | 696, 1344, 197 |
| 231 | DÜSTERBROCKEN | the same | 784, 832, 152 |

**What matters most**: map 1, Die Ostmark, is where the player first walks,
and its neighbours are 2, 4 and 7: without 2 and 4 the first minutes lose
the forest and the inn. Map 17 is part of the intro (41 to 6 to 17). A
`Teleport` to a map that is not there leaves its page out.

**What is known of the cause**: the sprites, as in
[`vampires-dawn-maps-that-dont-fit-in-vram`](vampires-dawn-maps-that-dont-fit-in-vram.md):
the backgrounds merge down to what the layouts leave, the sprites do not.
Map 298, a boxing ring of 20x15 with 24 CharSets, asks for 5662 sprite
tiles. The panorama ones are panoramas of 564 to 752 tiles in mode 1.

**How to reproduce**: the-advocate `0bf2118c` on `chaja-uid`, the ports'
`chaja-uid`; take a map out of `excluded` and `just build` in
`unterwegs-in-dusterburg/`. The converter names every map that stops since
that branch.

## Log

### 2026-12-19, Chajá: Left out, not a stop; the intro loops without 17

Still so, with the same numbers to the tile, and no longer a stop: since the-advocate `chaja-uid-stops`, "A map the console has no room for is left out, and the rest is built", the fifteen are left out with a warning, a line each at the end of `advocate build` and a `map-left-out` in the degradations, and 246 and 266 went in with `e56a5da9`.

**17 is the one that matters first**: with it out, the intro ends on map 6, whose last page jumps there; the jump is the box of a missing map, the page ends and, being an autostart, begins again, for ever. The player who answers No to "Play Intro?" goes to map 1, and from there 2 and 4 are the box too.

### 2026-12-21, hornero: To the queue

taro, 2026-12-21: "Dale", to go on with this port behind what is approved: 17, 2 and 4 first.

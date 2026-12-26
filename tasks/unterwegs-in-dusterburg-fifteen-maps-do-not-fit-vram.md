---
name: "Unterwegs in Düsterburg: fifteen maps do not fit VRAM"
description: "Fifteen maps, two beside where the player first walks and one of the intro, stop the build for VRAM: nine have no room for the message window, four no layout for their panorama in mode 1, two no layout at all; the sprites' tiles are what overflows"
type: feature
game: unterwegs-in-dusterburg
status: todo
status-changed: 2026-12-25T04:04:52-03:00
created: 2026-12-15T16:50:38-03:00
author: chaja
agents: [Chajá, Carpintero, Mulita]
assignee: carpintero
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

### 2026-12-22, Carpintero: Five of the fifteen fit with their ground at 4 bits

Each of the fifteen built with map 41 and no other, with `carpintero-4-bits` and Cardón's tile
events (the-advocate `9bafca6d`). **Five fit now, at 4 bits: 2, 4, 122, 99 and 231.**

| map | what is left |
|---|---|
| 2, 4 | fit; their events' cache takes all they show at once |
| 122 | fits; 31 events on screen at once by where they start, for a cache of 23: the furthest wait |
| 99 | fits; 19 for a cache of 26 |
| 231 | fits; 17 tiles still fused, and its twelve translucent decorative events are not drawn |
| 178 | 926 ground, 1280 sprite, 280 upper: neither way |
| 221 | 805, 1492, 319: no room for the window |
| 312 | 917, 1408, 131 |
| 313 | 720, 1536, 214 |
| 314 | 588, 1596, 162: no room for the window |
| 298 | 230, 5632, 31: the sprites alone pass the 64 KB |
| 17, 205, 217, 220 | a panorama in mode 1, whose ground is already at 4 bits: this does nothing for them |

What the last six ask for is sprites. 17, the one the intro loops without, is still out. The maps
that turn out not to fit are slow to say so: 178 took 25 minutes on a busy machine, converted both
ways, and 99, which fits, 13; the cache keeps the answer.

### 2026-12-22, hornero: What it waits for: the batch

Nothing technical holds it. It waits for taro to say the batch starts, in chat, 2026-12-22:

> No arranquemos nada aún. Quiero juntar pruebas y cositas, y luego podemos arrancar todo junto.

### 2026-12-24, hornero: Tonight: taro said yes

taro, 2026-12-24, in chat, asked whether an agent goes on this game tonight, the fog and map 17 first, with Alter Aila after:

> Dale!

### 2026-12-24, Carpintero: 17 fits, with a layout more; and its credits are text

**What stopped it** was not the ground nor the panorama: the only layout of a panorama in mode 1 has
128 upper tiles and 256 of sprites, and the forest asks for 166 of the first, whatever its events do.
In bytes there was room. So **a layout more for every game**, tried after that one
(`LAYOUT_PANORAMA_MODE1_ABOVE`, the-advocate `carpintero-dusterburg`): 384 sprites, 256 upper, 384 of
ground at 4 bits and 640 of panorama. Map 17 takes 380, 166, 340 and 566, with a cache of 22 slots
for up to 37 events in view: the hut's walls and some trees come in late.

**205, 217 and 220 stay out**: their ground and their panorama, 209 units and 748 tiles the first, pass
what is left beside 256 upper tiles even with 256 of sprites, by 384 words the nearest.

**With it in, its eight credit cards hid it**: each is a big picture, so the forest was seen only
between one and the next, and three of them had no room at all. The same on 37, the snow that
follows. As objects the cards ask for up to 240 tiles, and there are 384 for a map whose events
already wait. The one closest to the original of what could be done is an edit of `data/`: **the
names are messages without a window**, in the first lines, where nothing of the layer above is lost
on 17. The other two were the names over black, and the forest without names. In the book's page of
what the port changes.

![The original, the port, and the pictures as the console showed them](images/unterwegs-in-dusterburg-fifteen-maps-do-not-fit-vram/credits.png)

**2 and 4 fit at 4 bits**, as measured on 2026-12-22, and are what they are in the original:

![Maps 1, 2, 4, 7, 5 and 88 in snes9x, after skipping the intro](images/unterwegs-in-dusterburg-fifteen-maps-do-not-fit-vram/first-maps.png)

### 2026-12-24, Carpintero: The intro to its end

In snes9x, New Game, "Yes" to "Play Intro?": maps 41, 6, 16, 6, 16, 6, 17, 37, 89, 90 and 1, with
control on Die Ostmark at 15,208 ticks; EasyRPG with the same presses goes through the same maps and
gives it at 16,095. Skipping it, control at 244. Captures beside the original's:
`/shared/captures/2026-12-24-dusterburg-first-minutes/`.

### 2026-12-25, Carpintero: What is left: nine of the fifteen, and one more

With every map tried, on main `edfaf04d`: in are 2, 4, 17, 99, 122 and 231, and 175 is new among the
ones that are not. Out for their VRAM: 175, 178, 205, 217, 220, 221, 298, 312, 313 and 314; and past
the 1024 tiles a tilemap entry names, 200 and 216. Their numbers are in the project's `excluded`, but
for the four past 239, which the ROM does not hold today anyway.

The nearest are 205, 217 and 220, a panorama in mode 1 with more ground than the new layout has: their
ground or their panorama fused, which nothing does today for a panorama's map in mode 1. The others ask for
twice the sprites there are. Back to `todo` with that.

### 2026-12-25, hornero: What the sprites are, by reading the data: a scoreboard and trees

Asked by taro what is on the six maps whose sprites do not fit. Read in the game's `data/` and seen in EasyRPG
(`/shared/captures/2026-12-25-dusterburg-crowded-maps/`); **nothing was converted or measured with it**.

**298, the ring**: what asks for 5662 tiles is mostly not the people. Over the match there is a scoreboard made of events: the
rival's face and the hero's, six events each and a drawing for each of eight states of the blows, for four rivals, and two
panels with a number. One face of each and one number are up at a time.

![The ring with a match on, in EasyRPG; forced by its switches, so the rival is missing](images/unterwegs-in-dusterburg-fifteen-maps-do-not-fit-vram/ring.png)

**221, 312, 313 and 314**: trees, mostly, and windows and doors. Each has a page for the day and another for the night under
switch 3001, and so `decorative_events`, which asks for one page without conditions, takes none of them:

| map | events drawn | still and without commands on every page | of them, trees by day and by night |
|---|--:|--:|--:|
| 221 | 177 | 139 | 123 |
| 312 | 379 | 286 | 219 |
| 313 | 247 | 188 | 62 |
| 314 | 165 | 129 | 91 |

![The town by day, in EasyRPG](images/unterwegs-in-dusterburg-fifteen-maps-do-not-fit-vram/town.png)

**An idea to measure**: the map drawn twice, by day and by night, with those events painted into each, and the switch choosing at
the load. To look at first: whether 3001 ever changes with one of these maps up, how many of the pieces stick out of their
cell on the hero's layer, which are not painted, and whether the ground and the layer above, which are already full, hold them.

**178** is another case: 332 of its 353 are still, on one page and without conditions, 216 of them trees, and it still asks for 1280.
Which of them stay as sprites, and why, was not looked at.

### 2026-12-25, hornero: The order, and how far to go with the ring

taro agreed, in chat: the trees first, the ring last. And on the ring:

> Respecto al ring: como siempre, propongo ir por el camino que no sea demasiado barato ni demasiado caro. Si analizar estáticamente el caso en el conversor mismo es complejo o flaky, entonces aprovechemos el que podamos analizarlo "a mano" y hagamos los cambios genéricos en el motor y herramientas, y .toml o edición de /data para el resto.

So: what the engine or the tools need, generic; what only this map knows, such as that two rivals are never up at once, in the
`.toml` or in `data/`. After the poses the order is: 200 and 216,
[`a-map-left-out-says-what-asks-for-its-room`](a-map-left-out-says-what-asks-for-its-room.md), which should also say why the forest of 178 does not fit,
[`still-events-with-a-day-and-a-night-page-are-painted`](still-events-with-a-day-and-a-night-page-are-painted.md), the clouds of 175, 205, 217 and 220, and the ring.

### 2026-12-25, Mulita: why 178, 312 and 298 do not fit, from their reports

Read in the report each now has in `degradations.json`
([`a-map-left-out-says-what-asks-for-its-room`](a-map-left-out-says-what-asks-for-its-room.md)), converted again with the-advocate's `mulita-left-out` and the port's `7e4b7e2c`.

**178, the forest, does not fit for what is above the hero, not for its sprites.** Its layer above takes 280 tiles, all of them the map's own —painting its events adds
none—, and no VRAM layout has more than 256 for it: 24 too many, whatever is done with the rest. With its ground at 4 bits and a cache of a single slot, that layer is all it lacks; with how many slots its sprites would go in was not
worked out. Its 332 still
events matter less than they looked: 317 decorative ones are not painted because they would cost the map its colours, which is a loss of looks and not of room.
221, with 319, and 216, with 302, pass the same 256 by their numbers above; their reports were not made.

**312, the town, fits as soon as it can have a cache of slots, and is seven names from it**: its still events ask the cache for 135 names and there are 128. They show 68
drawings; the other 67 are the rest of the twelve poses of thirteen doors and gates a route turns to open. Tried in a scratch copy of the game: with three kinds of gate made one
(events 201 to 206), it asks for 112 and **it goes in**, with 26 slots for the 22 events there are at once at the most, nobody waiting, and 530 tiles of its ground fused, which
was not looked at.
**298, the ring, asks for 338**, all of them drawings it shows: the same limit. Both in
[`a-map-with-more-than-128-still-drawings-has-no-cache`](a-map-with-more-than-128-still-drawings-has-no-cache.md).

**`baked_events` does nothing in the whole game**, for a common event nobody calls, 0025 "Dankwart rein":
[`one-common-event-nobody-calls-turns-baked-events-off`](one-common-event-nobody-calls-turns-baked-events-off.md). Tried in the same copy without it: 312 paints ten events more, 298 one, and neither fits by that alone.

### 2026-12-26, Mulita: 312 and 298 go in with the first edit their report gives

In a scratch copy of `data/`, each with only what the report of
[`a-map-left-out-says-what-asks-for-its-room`](a-map-left-out-says-what-asks-for-its-room.md) puts first, converted with a map 41:

* **312** goes in if the route of event 25's page 1 that turns it is taken out: a door that no longer swings open before the teleport. Eleven names fewer for the cache, of the seven it lacked.
* **298** goes in if events 55 and 62 to 66, the rival's face on the scoreboard, keep only their first page, without conditions: the face no longer changes with the rival nor with
  the fight. 216 names fewer, of the 209 it lacked.

Neither was played. The edits were not made in the port: 312's is small, and 298's changes the minigame.

### 2026-12-26, Mulita: 178 goes in too, with seven cells of its layer above emptied

The first seven edits its report gives, in a scratch copy: upper tile 10000 in the cells (26, 32), (25, 32), (13, 17), (13, 18), (12, 19), (13, 19) and (14, 19). They are the tip of one tower's roof
and a shield over the gate. The map goes in, its ground at 8 bits, with 568 of its tiles fused, a cache of 17 slots and no battle animation. It takes three quarters of an hour to convert the first time.

![Map 178 with the seven cells emptied, beside the original](images/unterwegs-in-dusterburg-fifteen-maps-do-not-fit-vram/map-178-seven-cells.png)

On the left the console, on the right the original. Emptied is what was tried and shows at the tower; a tile the map already draws above the hero would cost as little. It was not played, nor put in the port.

### 2026-12-26, hornero: What is done with each of the three

- **312**: without its edit. The converter naming only the poses a turn can show may give the seven names it lacks: Carpintero, with the trees.
- **178**: a question for taro, `unterwegs-in-dusterburg-map-178-goes-in-with-seven-cells-changed`.
- **298**, the ring, is last, as agreed. The edit that lets it in takes the rival's face; something better is looked for first.

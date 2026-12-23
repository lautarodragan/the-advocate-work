---
name: "Of several pictures under one number the map keeps one, and loses the rest"
description: "The rule that draws still pictures into the map keeps the one shown most under each number; the others, and a scene's, have their commands accepted without being done, and the build does not say so"
type: bug
status: testing
status-changed: 2026-12-19T01:40:07-03:00
created: 2026-12-18T22:59:16-03:00
assignee: taro
author: taro
agents: [Hornero, Tijereta]
links:
  found-in: [desert-nightmare-the-shadow-at-the-warehouse-window-does-not-walk]
  relates: [desert-nightmare-the-locks-pictures-are-drawn-into-their-rooms]
  found: [a-light-that-changes-is-drawn-beforehand-and-swapped-by-cells]
---

taro, 2026-12-18, in chat:

> Me parece buena idea decidir mostrarlas como sprites si son chicas, pero por lo que analizaste, hay un bug en el análisis estático que tenemos que arreglar, de una u otra. El algoritmo tiene que poder entender si hay varios ShowPicture's haciendo referencia al mismo número de imagen con distintos parámetros — si cambia el x, y, opacidad, o nombre de archivo, entonces no podemos hornearlo; al menos no en un solo lugar. tendríamos que pre-hornear distintas versiones si no hay movimiento, lo cual tiene cierta complejidad pero no es una locura (la sombra quieta en el medio de la ventana podríamos hornearla para mostrarla y esconderla, usando el nombre de archivo además del número de picture como clave, o lo que haga falta)

**What happens**, in `decide` of `rm2k-snes/convert/src/map_pictures.rs`: of the
shows of a number on a map, told apart by name and corner, the one shown most is
drawn into the map. The rest are lost, and so are the ones their page erases,
which are a scene's and are not drawn at all. Only two cases are spared:
drawings of one place that differ in a part (`Parts`), and what a `ChangePBG`
brings with it.

**How many**, counting for each map the numbers shown with the map and whether
every show has the same name, place and transparency, over the two ports that
set `map_pictures`:

| port | one way | several ways | maps with several |
|---|--:|--:|--:|
| Desert Nightmare | 171 | 10 | 7 |
| Sunset Over Imdahl | 84 | 50 | 19 |

Not told apart yet: the ones never seen together, one per branch or per state
of the game, and the ones a page swaps before the player's eyes.

**And nothing says it**: none of Lagerhaus' three pictures is in the build's
`degradations.json`.

## What to do

1. **The analysis**: a number whose shows change name, place or transparency is
   not one still picture. Each show is known by its number, name and parameters.
2. **Each one goes the best way it can**, in this order:
   * small ones, as objects, where the map has room;
   * ones that stay still and are too big for that, in versions drawn into the
     map beforehand, shown and hidden by their commands: only the cells that
     differ. **To research first**: tiles, the cells' upload in a vblank, and
     what exists already for `ChangePBG`;
   * and what fits neither way stays as today, one drawn. A light over a whole
     room that changes with a door, as this same scene's `Lichteffekt_Lager1_1`
     to `_2`, may be one: losing it altogether would be worse than keeping one.
3. **What is lost is listed** in `degradations.json`, with its map and why.

## Log

### 2026-12-18, Tijereta: the analysis, the small ones as objects, and the losses listed

**The count, read as the converter reads it.** Most of Sunset's 50 are one
picture: it is shown after a `Teleport`, at a place on the screen that depends
on where the hero lands, and always at the same place on the map. What is left,
where two shows really are two drawings:

* Desert Nightmare: 21 (the figure that faces in; the room's light before and
  after the door closes), 26 (dark, then lit), 28 (the silhouette's other two
  drawings), 60 (a light that blinks), 95 (the dream's black), 115 and 161 (the
  locks), 170 (a light that changes).
* Sunset: the flags that wave on 30, 53, 60 and 65, a ceiling on 9, two lights
  that trade numbers on 13, three arrivals from black on 34; the rest are the
  same file with another tone or a mist at another place.

**What it does now**, in `decide` of `map_pictures.rs`:

* a show is its number, name, place, transparency and tone. A number shown in
  more than one way, or in a scene, leaves **its small ones to the objects**,
  if the map has room besides its own pictures and loses nothing for them;
* on a map of one screen they go with the map, unscaled —the flags hang where
  they hang—, unless it also shows a big picture with the screen;
* an erase reaches every picture its page showed under that number, not only
  the last: **map 21 had the scene's light drawn over its own**;
* a light stays the map's when the number's other pictures are small;
* and with no room, the map has the one shown most drawn, as until now. That is
  a second conversion of those maps, and only of those.

Not taken as objects: a translucent one of more than fifteen colours, and one at
less than 25 % transparency, which they would draw whole.

**What changes on the screen**, map by map; every other map of the two ports
draws the same pictures as before:

| map | before | now |
|---|---|---|
| Desert Nightmare 21 | the wall and the shadow that faces in, lost; two lights drawn, one over the other | the scene whole, the light its own: 32 of luminance where the original has 33, and it had 23 |
| Desert Nightmare 121 | a night piece drawn in | the same piece, a mask |
| Desert Nightmare 171 | a scene's blocker lost | an object. No difference in the captures looked at |
| Desert Nightmare 185 | the credits' "End" on the screen from the start | not until its turn |
| Sunset 30, 65 | a flag drawn still | it waves |
| Sunset 51 | a piece of floor lost | shown, a mask |

![Sunset's map 30: the original, before, and now, some fifteen ticks apart](images/of-several-pictures-under-one-number-the-map-keeps-one-and-loses-the-rest/flag-original-before-after.png)

On Desert Nightmare's 28, 115 and 161 and Sunset's 53 and 60 there is no room:
they stay as they were. **The flag on 65 is brighter than when it was drawn
in**: the mist is in the map, not over the objects.

**What is lost is in `degradations.json`**: `still-picture-not-drawn`, and
`still-picture-one-way` for the same file at another place, transparency or tone.

### 2026-12-18, Tijereta: research: the big ones as versions drawn beforehand

Measured, not built.

**What exists already does most of it.** A painted map carries several paintings
in the same palettes and swaps between them by the cells that differ, with the
screen on —`paint_swap`, for `ChangePBG`—. Every map of Desert Nightmare with a
big one lost is painted. A version costs 32 bytes for each cell that differs and
2,400 for its table of cells (a 320x240 room has 1,200).

The cells that differ, with each drawing blended into the room's panorama and
compared at 15 bits:

| map | the drawings | cells | ROM | to send |
|---|---|--:|--:|---|
| 60 | the bar's light, blinking | 18 | 3 KB | one frame |
| 21 | the light before and after the door closes | 36 | 4 KB | one or two frames |
| 26 | dark and lit | 112 | 6 KB | two or three |
| 170 | a house's light | 158 | 7 KB | some three |
| 21 | the same light at 45 and at 55 | 172 | 8 KB | some three |
| 95 | the dream and its black | 732 | 26 KB | some ten, from left to right |

The frames are worked out from what `paint_refresh` takes of a vblank, not run.
RM2k changes it from one frame to the next.

**What it would need**: an opcode that swaps to the version of what is up,
since one number changes while the others stay —a version per combination, not
per picture: map 21 has three lights under two numbers—; the colours of all of
them in the same seven palettes, which costs the room some; and the erase of a
scene's light, which is one version more. A scene that fades in a tone over time
would still jump.

**Where it is worth it**: 21, 26, 60 and 170 are cheap and are what the player
sees change. Sunset's are not these: theirs are the same picture arriving from
black.

### 2026-12-19, Tijereta: merged with Calandria's titles over the map

Both add a set of pictures that goes in only if the map loses nothing. On a map
with the two, they are tried together; if that does not go, the small still ones
are settled first, and the titles only where those did not go in. Desert
Nightmare's 171 is the one map with both in the three ports built: its blocker
goes in, and its title does not fit, as before. The test game's casement has the
two together, and the mask still hides.

Run on the merged tree: the crates' tests; the test game's cases of both and the
hub's; and, on Desert Nightmare, the boot tests of the shadow and the titles.
The whole suites were not run again after this merge.

### 2026-12-19, hornero: Merged

the-advocate `331d05ac`, ports `c11f4fda`, with the whole verification
green on the merged tree: boot 311, A Blurred Line 660, the test game 2,190. All
thirteen ROMs change, since the move is in the runtime they share. It goes in
the delivery of today.

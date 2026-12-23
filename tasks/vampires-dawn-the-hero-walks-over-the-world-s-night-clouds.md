---
name: "Vampires Dawn: the hero walks over the world's night clouds"
description: "On the world map the night clouds are a holed veil drawn by colour math on the map and the objects, which reaches only sprite palettes 4 to 7: the hero and the vehicles, in 0 to 3, are drawn over the clouds, where RM2k draws the picture over them. Giving them 4 to 7 on such maps could put the clouds back on top"
type: bug
game: vampires-dawn
status: draft
status-changed: 2026-12-07T01:56:08-03:00
created: 2026-12-07T01:56:08-03:00
author: hornero
agents: [Hornero]
links:
  found-in: [vampires-dawn-the-world-goes-black-under-its-night-clouds]
---

Seen by taro on 2026-12-07 in Mesen2, from main (the-advocate
`ed71788a`), reaching the world —map 1— with a switch set from the
debugger: the clouds no longer cover the map, but they pass under the
hero instead of over it.

It is the known cost of
[`vampires-dawn-the-world-goes-black-under-its-night-clouds`](vampires-dawn-the-world-goes-black-under-its-night-clouds.md)'s
holed veil (Mulita, 2026-11-29): the map and the characters on the main
screen, the clouds alone on the subscreen, the math on BG1 and the
objects. The console applies colour math only to objects in palettes 4
to 7, and the hero and the characters take 0 to 3, so they come out whole
over the clouds. The book's divergence for the veil says so.

**What could fix it**: on a map with a holed veil, the characters —on the
world, few: the hero and the vehicles— take sprite palettes 4 to 7, which
the math reaches. To measure first: what else holds 4 to 7 on map 1 and
must stay out of the math; whether the hero looks tinted where there is
no cloud (the hole adds the black fixed colour, without halving, so it
should come out whole); and which other maps have a holed veil.

## Log

### 2026-12-07, Hornero: opened as a draft

At taro's word, closing the world's black clouds.

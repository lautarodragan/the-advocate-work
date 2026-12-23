---
name: "Vampires Dawn: a debug map"
description: "A room of the port's own where the debug build starts, with a door to the game's start and one to Valnar's room in the castle, map 87, as in a saved game of taro's"
type: tooling
status: doing
assignee: Hornero
author: taro
agents: [Hornero]
links:
  relates: [zounds-a-debug-map]
---

taro, in chat, on 2026-12-22, with a `.srm`:

> te puedo pedir que agregues un debug map a VD, con una puerta que me deje en el mapa 87? Sería (más o menos) este srm. (Y una puerta que te deje al comienzo del juego también, obviamente)

Like Zounds' ([`zounds-a-debug-map`](zounds-a-debug-map.md)): map 1000 of
`vampires-dawn/data/maps/`, in the debug build only, entered by `[maps]
debug_start`.

**Doors**:

* the game, from its start;
* Valnar's room, map 87, with the switches, the variables and the party of
  the save's second slot: Valnar a vampire, alone, level 1, no gold and no
  items, about to be woken by Asgar and Alaine.

## Log

### 2026-12-22, hornero: Taken; what the save holds

The `.srm` has three games. The second is on map 87, at (14, 11), saved by the build `eabf6343` /
`7d717e32` of 2026-12-13; its format is not today's, so today's build shows it as empty, and it was read
by hand. Switch 127 is on and 128 off: the scene where Asgar and Alaine come in is still to be played,
and the escape was the choice on the balcony, switch 1542.

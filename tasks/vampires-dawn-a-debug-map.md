---
name: "Vampires Dawn: a debug map"
description: "A room of the port's own where the debug build starts, with a door to the game's start and one to Valnar's room in the castle, map 87, as in a saved game of taro's"
type: tooling
status: testing
status-changed: 2026-12-22T23:56:08-03:00
created: 2026-12-22T23:20:09-03:00
assignee: taro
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

### 2026-12-22, hornero: Done, on main; it goes in the morning's delivery

Ports e8a3467c 6bd3e90e . The right door leaves Valnar in map 87 at (3, 6) with the save's
switches, variables and party, and the scene with Asgar and Alaine plays; the left one starts the game's intro.

Run: test_vampires_dawn_*.py, test_zounds_debug_map.py and test_debug_screen_room.py, all green, on the debug
build. The clean build compared with the one from before, .sfc and .msu: equal but for the id. The save's
signature is that of taro's saved game of 2026-12-22, slot 1, which goes on loading; slots 2 and 3 are of an
older build and already did not.

Three goldens changed because the session is some ticks longer: fires and flowers at another frame.

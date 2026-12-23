---
name: "A page that asks for the battle or save counts is left out"
description: "ControlVars' Other operands 3 to 7 did not compile. Vampires Dawn's own menu, common event 25, and two pages of its ending ask for them"
type: bug
status: testing
status-changed: 2026-12-23T06:45:36-03:00
created: 2026-12-23T02:27:07-03:00
author: tijereta
assignee: taro
agents: [Tijereta]
game: vampires-dawn
links:
  found-in: [vampires-dawn-and-the-longing-ribbon-played-against-the-original]
---

Read from the build's `culprits.json`: common event 25 (saves, victories and escapes, in the
menu's status), and with it the calls to it from map 87, event 26, and from common 26;
map 231, event 88, and map 69, event 1, which note the escapes at the end of the game for a
new one. Each page was out whole for that command.

EasyRPG: `ControlVariables::Other`, 3 saves, 4 battles, 5 victories, 6 defeats, 7 escapes;
`Scene_Battle::EndBattle` counts them, and they are in the saved game.

## Log

### 2026-12-23, Tijereta: Found and taken

### 2026-12-23, Tijereta: Counted, saved, and the game has its ends back

the-advocate `tijereta-vampires`: `a90dca9b`, the counts; `b1405a25`, in the saved game, on top of
`carpintero-weather-save`, which changes the same table.

**Two of its pages stopped the game**, more than the menu this was opened for:

* **Map 231, event 88: the book in the grave**, which divides the escapes by Alaine's affection
  and by that, and by the humanity left, goes to one of the four ends. Before: he walks up to it
  and nothing happens, so the game could not be finished. After, the four ways lead to 242, 246,
  235 and 234 (`test_the_book_in_the_grave_decides_the_end`).
* **Map 69, event 1: the credits**, black and still before; after, they run and go to 70.
* **Common event 25, the game's own menu**: before, its key did nothing; after, it opens, shows the
  counts and closes.

The saving, in the test game: `counts-saved`, five counts saved and loaded, on both cores; red
without the line in `save_table`.

### 2026-12-23, Tijereta: Handed over

the-advocate `tijereta-vampires`, on top of `hornero-night`: 13 bytes of FAR2, 13 of FAR3, 77 of FAR4, 10
of far RAM and one of low RAM, and 16 less of CODE. The debug cartridge of Vampires Dawn links with
831 bytes of bank 0 and 849 of bank 1.

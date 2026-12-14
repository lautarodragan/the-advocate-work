---
name: "The debug screen opens the pause menu"
description: "A row on the debug screen's state page that leaves it straight into RM2k's pause menu, like Save now does the save screen, even in games whose own menu replaces it or forbids it"
type: feature
status: doing
assignee: cardon
author: hornero
agents: [Hornero, Cardón]
links:
  relates: [the-debug-screen-lets-the-game-save-anywhere]
---

Asked by taro on 2026-12-14:

> Y un nuevo feature para el debug menu: como el save, pero para el menú
> común — una opción que permita abrirlo directamente. Eso me ayudará a
> debuggear cosas en juegos como TFW y TW.

The Frozen World and The Way build their own menus with events and keep
RM2k's closed, so the party, items, equipment and conditions as the
engine holds them cannot be looked at. Like `Save now`
([`the-debug-screen-lets-the-game-save-anywhere`](the-debug-screen-lets-the-game-save-anywhere.md)):
A on the row closes the debug screen and opens the pause menu, whatever
`ChangeMenuAccess` (or the game's own menu) says; the ban stays as the
game left it. taro's rule for the debug screen holds: no guards or
runtime cost to make every moment safe —the user takes the risk—, a bug
in what it does is still a bug, and it yields room to the game.

To find out first: whether a game whose menu is never open still carries
RM2k's pause menu in its cartridge (the converter may leave it out), and
what it costs to keep it there only with the debug screen.

## Log

### 2026-12-14, Hornero: Opened and taken by Cardón

Opened from taro's request; launched Cardón from the-advocate 03be4d07, ports 53a045ae. Hurón is on the menu's faces (ChangeActorFace) meanwhile.

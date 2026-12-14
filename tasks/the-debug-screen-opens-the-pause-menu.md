---
name: "The debug screen opens the pause menu"
description: "A row on the debug screen's state page that leaves it straight into RM2k's pause menu, like Save now does the save screen, even in games whose own menu replaces it or forbids it"
type: feature
status: doing
assignee: taro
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

## Comments

### 2026-12-14, Cardón: a question for taro

Where does `Open menu` go? The state's page has ten rows and all ten are
taken: the five state rows, `Save now`, and the four the cursor does not
reach —the build, the loaded save's build, the map and the hero's cell—.

1. **Actions on the left**: the left window reads `State`, `Save now` and
   `Open menu`, one under the other; A on `State` goes into the list as
   now, and A on an action does it at once and leaves. The list keeps the
   five state rows and the four below, with a free one. `Save now` costs
   one press instead of six, and the next actions have eight places.
2. **A seventh row, the hero's cell on the map's row**: `Open menu` under
   `Save now`, and `Map 0054: Outfitter (10, 7)`: a long map name is cut
   sooner.
3. **A seventh row, the two counts on one**: `Range / time over  0  0`,
   and A on it zeroes both.

I recommend **1**: it takes nothing away from the page, and it is the
fewest presses. I am building it as the first version; any other answer is
a small change on top.

## Log

### 2026-12-14, Hornero: Opened and taken by Cardón

Opened from taro's request; launched Cardón from the-advocate 03be4d07, ports 53a045ae. Hurón is on the menu's faces (ChangeActorFace) meanwhile.

### 2026-12-14, Cardón: Every cartridge carries the pause menu; the state page has no free row

From the-advocate 03be4d07 and ports 53a045ae, branches `cardon-debug-menu`.

* **The pause menu is in every cartridge**, The Frozen World's and The
  Way's too: `runtime/menu.s` is assembled unconditionally (`hero.s` calls
  `menu_screen` with no `.if`), and the converter writes the menu's labels,
  blocks and face slots whatever the game does with `ChangeMenuAccess`
  —The Frozen World's last release build has `menu_screen` in its `.dbg` and
  the `MENU_*` constants in its `mapdata.inc`—. So opening it costs no menu
  that a game without it would not carry: only the request and its call,
  in `FAR4` with the rest of the screen.
* **The state's page is full**: ten list rows, six of the state's
  (`Tint`, `Timer`, `Weather`, `Range over`, `Time over`, `Save now`), then
  the build, the save's build —shown only when another build wrote the
  loaded save, but its row is reserved—, the map and the hero's cell. A
  seventh state row does not fit. So the row's place is a choice for taro:
  see the comment.

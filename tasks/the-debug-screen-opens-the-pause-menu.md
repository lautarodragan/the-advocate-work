---
name: "The debug screen opens the pause menu"
description: "A row on the debug screen's state page that leaves it straight into RM2k's pause menu, like Save now does the save screen, even in games whose own menu replaces it or forbids it"
type: feature
status: done
status-changed: 2026-12-15T02:04:20-03:00
created: 2026-12-14T12:00:16-03:00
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

### 2026-12-14, taro: an answer: (1)

> (1)

### 2026-12-14, Hornero: noted

Option 1 is what was built and delivered: the actions on the left, under `State`. Nothing to change.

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

### 2026-12-14, Cardón: Built as option 1: the actions on the left; tested

the-advocate `cardon-debug-menu`: `c6184cfa` (the code and the tests),
`94e071e6` (the goldens). Ports `cardon-debug-menu`: `eeb01eb5`. Book
`cardon-debug-menu`: `3a3a382`.

* **`Open menu`** —`STATE_ACTIONS` in rm2k-snes-screens, "The actions" in
  `runtime/debug_switches.s`—: A on it leaves the screen with a request in
  `dbg_off` ($20, next to `Save now`'s $40); `dbg_keys`, after
  `big_back_far` has brought the map back, calls `dbg_menu`, which calls
  `menu_screen` as B's path does, without reading `ChangeMainMenuAccess`
  nor whether a page runs. It is easyrpg's `Scene_Debug` `Open Menu`
  (`DoOpenMenu`). **The menu's own code is not touched**: no line of
  `menu.s`, `slots.s` or `custom_menu.s`.
* **Both actions in the ranges' window**, under `State` (my recommendation in
  the question; another answer is a small change on top). On the state
  page the three ranges show the same five rows, and share one block, so
  moving among them reads nothing from the `.msu`. `Save now` is now one
  press from `State` instead of six.

#### What it costs, measured with `space.json` on the test game

| cartridge | bank 0 | bank 1 | FAR2 | FAR3 | FAR4 | RAM |
|---|---|---|---|---|---|---|
| `debug`, base → after | 2656 → 2656 | 739 → 739 | unchanged | unchanged | 19726 → 19666 | none |
| `lint`, base → after | 1778 → 1778 | 40 → 40 | unchanged | unchanged | 14207 → 14147 | none |
| `release` (no screen) | `advocate compare`: equal but for the id | | | | | |

60 bytes of FAR4, only with `[debug] debug_screen`; the `.msu` gains the
letters of `Open menu`.

#### What was run, on my tools

* Red first, on the base build (global tools at 03be4d07): the three new
  cases fail —the page has no actions—.
* `just crate-test screens`, `just crate-test mapdata`, `just test`,
  `just lint` (with `FluidR3_GM.sf2`): green.
* The test game whole: 1724 passed, 54 skipped, 1 xfailed.
* Ports `just boot` (builds every game): 265 passed.
* New cases in `test_debug_screen.py`: `Open menu` at the camp whose night
  watch closed the menu (B stays closed there; the menu opens; B closes it
  and the ban is still the game's), on snes9x and bsnes; and inside the
  hourglass's page, where the page goes on after the menu closes.
* The six state-page goldens change only in the left window and the lost
  list row (1088 pixels each); one new golden, the menu at the camp.

Captures: `/shared/captures/2026-12-14-debug-menu/` —The Frozen World and
The Way, the state page, the menu opened and the map back; the test game's
goldens before and after—.

#### Not covered

* No test opens the menu from a game with its own menu in the suite: The
  Frozen World and The Way were only captured by a throwaway script.
* Using an item, a skill or changing equipment from a menu opened while a
  page runs is not tested: no guard, the user's risk (taro's).

### 2026-12-14, Cardón: ABL's suite green; to testing

A Blurred Line's suite on my tools (ports `cardon-debug-menu` at
`eeb01eb5`): 659 passed, 2 skipped. `abl.sfc` sha256 `c00adfac5f48f0a5…`.

`main` of the three code repos had not moved from 03be4d07, 53a045ae and
3f73a9a, so there was nothing to merge there. To install when merging:
`advocate` (the screens and mapdata crates change). Build the test game
with `FluidR3_GM.sf2`, as CI does.

taro's question about where `Open menu` goes is open in the comments; the
branch carries option 1.

To try it: START on the map, left to the last page, down to `Open menu`,
A.

### 2026-12-14, Hornero: Merged and verified

Merged as the-advocate 944a23f3, ports f91add46; main had not moved, so the merged trees are the branches' byte for byte (checked) and Cardón's run stands: test game 1724, ports boot 265, ABL 659. Looked at The Frozen World's state page and its pause menu opened from it. Delivered with option 1 as the first version; taro's question stays open.

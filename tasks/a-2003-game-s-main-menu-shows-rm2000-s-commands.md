---
name: "A 2003 game's main menu shows RM2000's commands"
description: "RPG Maker 2003 lets a game choose its menu's commands (System.menu_commands); the console's menu shows RM2000's five whatever the game chose: LISA's is Item and Quit, and ours offers Skill, Equip and Save too"
type: bug
status: done
status-changed: 2026-12-17T01:47:39-03:00
created: 2026-12-15T13:47:34-03:00
author: mulita
game: [lisa-the-first, zounds]
agents: [Mulita]
links:
  found-in: [lisa-the-first-what-it-takes-to-port]
  relates: [ditto-does-not-read-the-2003-fields]
  found: [a-2003-game-s-menu-leaves-out-status-row-order-and-wait]
---

Seen by Mulita on 2026-12-15, measuring LISA: The First with the-advocate
`dc2d6352` and the ports `814eebb4` (branch `mulita-lisa`, not merged:
the game is not in the repo), against the game's own runtime, `Lisa.exe`
(RPG Maker 2003), under Wine.

![The menu at the start: the original left, ours right](images/a-2003-game-s-main-menu-shows-rm2000-s-commands/the-menu-original-and-ours.png)

**What is seen**: B on the first map opens, in the original, a menu of
two commands, Item and Quit; ours opens Item, Skill, Equip, Save and Quit.
LISA saves only where it chooses to —one `OpenSaveMenu`, on map 5— and
its skills are never used from a menu, so the console gives the player a
save anywhere the game did not.

**Why**: `System.menu_commands` is RPG Maker 2003's list of the main
menu's commands —LISA's is `[1]`, Item; Quit always comes last—. Ditto
reads it since it reads the 2003 fields, and nothing in `rm2k-snes/`
does: the menu is RM2000's. Zounds' list is Item, Skill, Equipment,
Status, Wait, Save, in that order (the Zounds study), which the console's
menu does not follow either.

**How to reproduce**: new game, B for the menu, in both.

## Log

### 2026-12-15, hornero: Promoted to todo

Promoted by Hornero: seen in LISA against RPG_RT under Wine and EasyRPG's source, the fix is doing what RPG_RT does, and it changes what is seen only towards it. Engine-wide, so it holds whether or not LISA is ported (Zounds levels up too).

### 2026-12-15, hornero: Taken by Mulita

Taken by Mulita, in a series of engine fixes taro asked for on 2026-12-15 (all the existing bugs and missing features of the engine, leaving the hardware limits aside for now), one after the other from the-advocate's local main 26846bf1.

### 2026-12-15, mulita: The menu walks System.menu_commands

the-advocate `d1d6c58e` on `mulita-fixes` (from `26846bf1`). The
converter writes `menu_cmd_order`, the column's commands in order, and
`menu_rows_build` walks it. RPG_RT's order comes from easyrpg's
`Scene_Menu::CreateCommandWindow`: `System.menu_commands` (1 Item,
2 Skill, 3 Equipment, 4 Save, 5 Status, 6 Row, 7 Order, 8 Wait), then
Quit.

- A 2000 game keeps its fixed five, with the custom menus before Save.
- A 2003 game gets its own list. The custom menus go before Save, or
  last if it has no Save. LISA's menu is now Item and Quit.
- Status, Row, Order and Wait are left out: the console has none of
  them. Zounds asks for Status and Wait. That is
  [`a-2003-game-s-menu-leaves-out-status-row-order-and-wait`](a-2003-game-s-menu-leaves-out-status-row-order-and-wait.md).

Verified:

- `menu_order`'s unit tests in `rm2k-snes-mapdata`: the 2000 column, a
  2003 list, and one without Save. These are new, together with the
  function.
- The test game's menu goldens did not move.

No ROM test runs a 2003 order, because the test game is a 2000 one.

### 2026-12-16, Hornero: Merged and verified

Mulita's series is merged into main: the-advocate d037a8b3, ports 138dd61b. Verified on the merged tree, together with Carpintero's series, with the merge's tools: cargo fmt; just test; the screens, mapdata, convert, wally and events crate tests; just lint; just test-game on both cores, with Carpintero's patched bsnes core (1752 passed; one bsnes flake, the-name-box-and-items-screen-test-is-flaky-in-bsnes, which passed alone four times); the ports' just build and just boot (269 passed); and ABL's suite (659 passed). The book's divergence on a 2003 game's battle commands now describes each actor's own list.

### 2026-12-17, Hornero: Closed

taro, in chat:

> La posible de Ib está bien. Y el lag del tint dentro de la casa también está resuelto. Las otras: no les presté atención, pero si con las capturas que te pasé alcanza, podemos cerrarlas.

Enough with Hornero's capture of the same build: LISA's menu shows Item and Quit, and nothing else.

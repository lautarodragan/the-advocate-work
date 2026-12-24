---
name: "A 2003 game's menu leaves out Status, Row, Order and Wait"
description: "RPG Maker 2003's System.menu_commands can ask for Status, Row, Order and Wait; the console's menu follows the list since 2026-12-15 but has none of the four, so it leaves them out: Zounds asks for Status and Wait"
type: feature
status: queued
status-changed: 2026-12-24T14:12:38-03:00
created: 2026-12-15T19:07:52-03:00
author: mulita
agents: [Mulita]
game: [zounds]
assignee: hornero
links:
  found-in: [a-2003-game-s-main-menu-shows-rm2000-s-commands]
---

Found by Mulita on 2026-12-15 while doing
[`a-2003-game-s-main-menu-shows-rm2000-s-commands`](a-2003-game-s-main-menu-shows-rm2000-s-commands.md),
with the-advocate `mulita-fixes` from `26846bf1`.

**What happens**: since that fix, a 2003 game's pause menu follows
`System.menu_commands`. Commands 5 to 8 —Status, Row, Order and Wait— are
left out of the column, because the console has no screen or setting for
any of them. Zounds' list is Item, Skill, Equipment, Status, Wait, Save,
so its menu shows four of those six, plus Quit.

**What RPG_RT does**, from easyrpg's `scene_menu.cpp`:

- Status opens `Scene_Status` for the actor chosen.
- Row flips the chosen actor between the front row and the back row,
  but never leaves the whole party in the back. Those rows belong to the
  2003 battle, which the console does not have.
- Order opens `Scene_Order`.
- Wait toggles the active-time mode (`ToggleAtbMode`) and rewrites its
  command with `terms.wait_on` or `terms.wait_off`.

**To reproduce**: build Zounds and open the menu.

## Comments

### 2026-12-16, Hornero: a question for taro

A 2003 game's menu now follows its list, but four of its commands have nothing behind them on the console. Zounds asks for Status and Wait. Each one is a new screen or setting, with its ROM cost. Row and Wait only mean something in the 2003 battle, which the console does not have.

1. **Status only**: build a status screen, the one that has a use in any game. Row, Order and Wait stay out.
2. **Status and Order**: the two that are screens and work with the 2000 battle.
3. **Leave them out**: the menu shows only what it can do, and the book records it as a divergence.

I recommend 3 for now. No port is blocked by this: Zounds plays without them, and a status screen belongs with the other 2003 battle features.

### 2026-12-24, taro: a comment

> Let's do (2), and create a wishlist task for Row and Wait.
>
> Let's also make `status` optional for rm2k games, as a .toml entry... I think that screen could add value in rm2k games, too. We just need to hide the `class` and whatever else doesn't exist in RM2k.

### 2026-12-24, hornero: Status and Order, and Status in 2000 games too

Taken so, and queued for tonight:

* **Status** and **Order**, as RPG_RT 2003 has them, where `menu_commands`
  asks for them.
* **Status in an RPG Maker 2000 game**, off unless its `advocate.toml` asks
  for it, without the class and whatever else a 2000 actor does not have. As
  RPG_RT 2000's menu has no such command, the name it shows is the
  project's to say too.
* Row and Wait are in [`a-2003-game-s-menu-has-no-row-nor-wait`](a-2003-game-s-menu-has-no-row-nor-wait.md), in the wishlist.

## Log

### 2026-12-24, hornero: What it waits for: an agent free tonight

It touches the pause menu, which no branch at work does.

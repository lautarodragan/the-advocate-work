---
name: "A 2003 game's menu leaves out Status, Row, Order and Wait"
description: "RPG Maker 2003's System.menu_commands can ask for Status, Row, Order and Wait; the console's menu follows the list since 2026-12-15 but has none of the four, so it leaves them out: Zounds asks for Status and Wait"
type: feature
status: draft
author: mulita
agents: [Mulita]
game: [zounds]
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

## Log

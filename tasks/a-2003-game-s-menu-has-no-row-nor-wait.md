---
name: "A 2003 game's menu has no Row nor Wait"
description: "Row and Wait only mean something in RPG Maker 2003's battle, by rows and by active time, which the console does not have: they wait for it"
type: feature
game: zounds
status: wishlist
status-changed: 2026-12-24T14:12:38-03:00
created: 2026-12-24T14:12:38-03:00
author: hornero
---

Split from [`a-2003-game-s-menu-leaves-out-status-row-order-and-wait`](a-2003-game-s-menu-leaves-out-status-row-order-and-wait.md), which does Status and Order, as taro asked on
2026-12-24.

What RPG_RT does, from easyrpg's `scene_menu.cpp`: Row flips the chosen
actor between the front row and the back row, and never leaves the whole
party in the back; Wait toggles the active-time mode and rewrites its command
with `terms.wait_on` or `terms.wait_off`. Zounds' list asks for Wait.

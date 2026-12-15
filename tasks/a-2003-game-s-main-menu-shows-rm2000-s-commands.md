---
name: "A 2003 game's main menu shows RM2000's commands"
description: "RPG Maker 2003 lets a game choose its menu's commands (System.menu_commands); the console's menu shows RM2000's five whatever the game chose: LISA's is Item and Quit, and ours offers Skill, Equip and Save too"
type: bug
status: doing
author: mulita
game: [lisa-the-first, zounds]
assignee: mulita
agents: [Mulita]
links:
  found-in: [lisa-the-first-what-it-takes-to-port]
  relates: [ditto-does-not-read-the-2003-fields]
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

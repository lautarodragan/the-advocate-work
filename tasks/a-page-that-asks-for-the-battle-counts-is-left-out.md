---
name: "A page that asks for the battle or save counts is left out"
description: "ControlVars' Other operands 3 to 7 did not compile. Vampires Dawn's own menu, common event 25, and two pages of its ending ask for them"
type: bug
status: doing
author: tijereta
assignee: tijereta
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

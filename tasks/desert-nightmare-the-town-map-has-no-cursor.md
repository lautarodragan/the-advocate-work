---
name: "Desert Nightmare: the town map has no cursor"
description: "The custom menu's town map (common event 14, Menü 5 aktiv) shows Karte1 but never the Kartencursor that marks where the hero is, not even on the streets its table lists"
type: bug
status: doing
assignee: calandria
author: hornero
agents: [Hornero, Calandria]
links:
  relates: [a-picture-cannot-share-a-palette-with-the-map-s-characters]
  blocks: [desert-nightmare-the-map-cursor-is-shared-on-ten-maps]
---

Reported by taro on 2026-12-14, playing the build of the-advocate
291930a2 / ports c4eff242, on map 2 (Dusty Creek) at (3, 9) and inside the
motel (map 16):

> Esto es lo que veo, tanto dentro del hotel, como fuera del hotel. Es
> cierto que se ve el mapa, pero no veo cursor.

How the game does it, read from `data/db/commonevents.json`: common event
14 sets variable 19 to the hero's map id (`ControlVars` operand 6, event
10001, map id), then a table of `ConditionalBranch` on variable 19 sets
variables 23 and 24 to the cursor's place on the town map —map 2, "Vor
Motel", is (49, 120)—, and if variable 23 ≥ 1 it shows picture 18
`Kartencursor` (7×4 pixels) at variables (23, 24) over picture 17, the
map. On map 2 the cursor should show; inside the motel (16) the table has
no entry and RPG_RT shows none. The map picture itself draws.

To find: which link of that chain breaks —the map id into a variable, the
branch, a picture positioned by variables, the picture's palette or
priority over picture 17—, `git blame` first; fix it with a case in the
test game.

## Log

### 2026-12-14, Hornero: Opened and taken by Calandria

Opened from taro's report; launched Calandria from the-advocate 52e16ee9, ports c4eff242.

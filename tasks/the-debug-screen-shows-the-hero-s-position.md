---
name: "The debug screen shows the hero's position"
description: "Beside the map's number and name, the debug screen's state page shows the hero's X and Y on the map, so a bug report can name the cell"
type: feature
status: doing
author: hornero
agents: [Hornero, Hurón]
assignee: huron
links:
  relates: [the-debug-screen-s-l-and-r-step-ten-ranges-not-a-section, the-debug-screen-lets-the-game-save-anywhere]
---

Asked by taro on 2026-12-13:

> Podés agregarle al debug menu, que además de mostrar el nombre y id del
> mapa, muestre la posición X, Y en la cual estás actualmente?

The state page (Tint, Timer, Weather, …, "Build …", "Map 0088:
Valnarbalkon") gets the hero's cell on the map, in RM2k's coordinates, as
RPG Maker's editor numbers them, so taro can quote it as they quote
events (`at (46, 15)`).

## Log

### 2026-12-13, hornero: Taken for Hurón

Taken for Hurón, from the-advocate eabf6343, ports 7d717e32, docs 14ec302.

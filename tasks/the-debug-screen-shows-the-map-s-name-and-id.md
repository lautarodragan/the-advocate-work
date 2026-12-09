---
name: "The debug screen shows the map's name and id"
description: "The debug screen's page of global state —Tint, Timer, Weather, Range over, Time over— also says which map the hero is on: its id and the name RM2k's map tree gives it"
type: feature
status: doing
assignee: carpintero
author: hornero
agents: [Carpintero]
links:
  relates: [debug-switches-for-the-global-state]
---

taro, on 2026-12-09:

> Otra petición: podés hacer que la pantalla de debug muestre el nombre e ID del mapa actual? lo pondría en la misma pantalla que ya usamos para Range Over, Time Over, etc.

That page is `runtime/debug_switches.s` in the-advocate, the last page of
the debug screen, assembled only with `[debug] debug_screen`. The map's
name is the one in the map tree (`data/` `RPG_RT.lmt`'s names, the
`map.name` mapdata already carries); the ROM holds no map names today, so
they go somewhere only the debug screen pays for —see
[`the-debug-screen-in-the-msu`](the-debug-screen-in-the-msu.md)—.

## Log

### 2026-12-09, Hornero: opened

Taken for Carpintero on opening.

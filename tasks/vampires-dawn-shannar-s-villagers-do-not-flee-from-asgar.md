---
name: "Vampires Dawn: Shannar's villagers do not flee from Asgar"
description: "Once Asgar is found out, the villagers should run from him —pages like EV0063's second, 'Move away from hero' at frequency 8— and they stand still"
type: bug
game: vampires-dawn
status: doing
author: taro
assignee: mulita
agents: [Mulita]
---

taro, on 2026-12-07, in the chat:

> los personajes del pueblo, creo, deberían estar intentando escapar de
> Asgar, pero no se mueven. Eventos como el EV0063, en su segunda página,
> tienen "Move away from hero" con frequency 8. puede que nunca hayamos
> implementado ese feature, y puede que ya tenga tarea.

Movement types 1 to 5 were done in
[`events-that-walk-by-a-movement-type-stand-still`](events-that-walk-by-a-movement-type-stand-still.md),
so this is something else: which map —EV0063 of map 15 has no graphic at
(27, 0); taro may mean Shannar Hinrichtung (57) or another—, frequency 8,
the page's condition, or the event not being loaded. No capture.

## Log

### 2026-12-07, Hornero: opened

From taro's reports of 2026-12-07, played on the build of the-advocate
`b1db0d13` and the ports `9e3e9a93` up to the execution in Shannar.

### 2026-12-07, Hornero: taken

At taro's word on 2026-12-07: the functional ones first, what it takes to
go on in the game. From the-advocate `b1db0d13` and the ports `c84211b8`.

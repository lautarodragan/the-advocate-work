---
name: "An empty route does not stop the one that walks"
description: "A MoveEvent with no commands cancels, in RPG Maker, the route its target is walking; the compiler drops it, so a repeating route goes on until it hits the edge of the map. The Longing Ribbon's heroine jumps two cells at the end of the gate scene"
type: bug
status: testing
status-changed: 2026-12-20T17:30:02-03:00
created: 2026-12-20T17:05:00-03:00
author: taro
agents: [Hornero]
assignee: taro
game: the-longing-ribbon
---

taro, 2026-12-20, playing The Longing Ribbon, with 291 captures frame by frame:

> Cuando termina la escena, y obtenés control del personaje, el personaje parece cambiar de posición automáticamente. Salta la cámara y todo, si recuerdo bien.

![Before and after](images/an-empty-route-does-not-stop-the-one-that-walks/jump.png)

**The scene**, map 7, event 6. The heroine, hidden, walks down behind the camera with a
route that repeats, `MoveEvent [10001, 8, 1, 0, 2]`; the page waits for row 47 and stops
her with **an empty one**, `[10001, 8, 1, 0]`. At the end she walks five cells more, to
row 52, where the Jeannine that is seen stands, and they are exchanged.

**The port**: she does not stop. Followed tick by tick, she passes row 47 and walks on to
54, the last of the map, where the edge stops her: two below. The camera's climb to the
house before that, stopped at row 8 the same way, goes on to row 3 too.

**Why**: `compile_route`, in `rm2k-snes/events/src/compile.rs`, emits nothing for a route
left without commands, since "it neither costs frames nor leaves anything to wait for".
It held while a forced route ran once; since 2026-12-15 a "repeat" is walked lap after
lap, and an empty route is what ends it: EasyRPG's `ForceMoveRoute` replaces the one
there was and calls `CancelMoveRoute`.

**Who has them**: The Longing Ribbon 11, four of them the hero's —maps 7, 11, 17, 37 and
40—; The Way 4, the hero's, on 16 and 45; A Blurred Line 3, on 106 and 128; Sunset 1, on
14; Vampires Dawn 1, on 88.

## Log

### 2026-12-20, hornero: Opened, and taken

Found following taro's captures. The original's scene was played under Wine to its end,
without a capture of the frame she is exchanged on: what says she has to be on row 52 is
the page's own arithmetic, 47 and five, on the cell the other Jeannine stands.

### 2026-12-20, hornero: Fixed in a branch

`hornero-empty-route`: the route is emitted without commands, and stops whoever has one.
The same scene tick by tick: she stops on row 47 and ends on 52; the camera stops on 8.
The test game's `repeats-empty`, on its map 133, red before and green after in both
cores. Being verified whole.

### 2026-12-20, hornero: In main

the-advocate `5da41c41`, ports `e7daecd9`. On the merged tree: `just test` 41, lint, the thirteen
builds —every ROM changes, since the runtime does—, ABL 660, the test game 2525, boot 326
after one golden: The Longing Ribbon's wilderness, its rain a few frames on. Not delivered.

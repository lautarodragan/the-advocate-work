---
name: "Ib: what the build leaves out, and whether it matters"
description: "Every page, command, picture, sound and map the converter gives up in Ib, each one looked at beside the original and sorted by whether it keeps the player from going on"
type: research
status: testing
status-changed: 2026-12-23T01:18:23-03:00
created: 2026-12-22T23:34:04-03:00
author: taro
assignee: taro
agents: [Hurón]
game: ib
links:
  found: [ib-the-rose-in-the-corner-shows-on-58-maps, ib-a-door-s-password-is-told-by-three-colours, ib-mary-changes-colours-in-her-bad-ending, two-big-pictures-up-at-once-show-only-the-higher-one, ib-a-dimmed-map-is-a-black-one]
  relates: [ib-played-from-start-to-end, ib-the-portraits-common-events-show-are-pictures-that-may-not-fit, ib-the-candle-s-circle-in-the-dark-room-is-black]
---

From the build's `degradations.json` and `converter.log`: what is missing, on which map, reached how, and beside
the original in EasyRPG Player or Wine when it can be seen. Sorted: what stops the player, what loses
information they need, what is only looks. It includes on which maps the common events' portraits do not show.

## Log

### 2026-12-22, hornero: Opened at taro's request

taro's, on 2026-12-22, going to sleep:

> Apuntaría a que Ib sea completamente jugable. Me enfocaría en las tareas más simples primero, sobre todo las que no requieren input mío.
>
> Pueden comparar el build de The Advocate contra el original en Wine o EasyRPG Player, "jugarlo", ver dónde probablemente se traba, qué páginas o mapas no entran, etc?

### 2026-12-23, Hurón: The table: nothing stops the player

Measured on the-advocate `94e742b0` and ports `55fbfaae`: 1082 entries in `degradations.json`. Seen on the console
beside EasyRPG unless it says "read". Fixes are in the branches `huron-ib-left-out`; captures in
`/shared/captures/2026-12-23-ib-left-out/`.

**Stops the player: nothing.** Every map page compiles; the three common events that do not, 10, 14 and 25,
are the ones that wait for Shift, which is decided.

**Loses the story or something needed to go on**

| What | Map, and how one gets there | Now |
|---|---|---|
| Both endings with a picture, black | 56 and 1, the last scene with Garry and with Mary | fixed in `data/` |
| The credits, black | 56, after Garry's ending | fixed in `data/`, text by text with the original's times |
| The violet mirror, black | 48, looking in it | fixed in `data/` |
| Garry was not there | 44 and 73, entering through a door in the scene | fixed, `a9072ead` |
| The ball stands still, and "something red is splattered" shows nothing | 57 | fixed in `data/` |
| Mary stands still instead of coming out | 63, with switch 331 | fixed, `80e84379` |
| The password told in three colours has one, green | 21, the yellow door; two inks on 139 | asked: [the draft](ib-a-door-s-password-is-told-by-three-colours.md) |
| The rose in the corner, the health, missing | Ib's fits on 58 of the 146 maps, Garry's on 46 | asked: [the draft](ib-the-rose-in-the-corner-shows-on-58-maps.md) |
| The portraits of common events 24, 27, 28 and 29 | 1, 4 to 9, Mary alone in the gallery | asked: [the task](ib-the-portraits-common-events-show-are-pictures-that-may-not-fit.md) |
| The room in the dark with the candle, all black | 122, second round; found by Mulita, and I had read it as looks | [Cardón's](ib-the-candle-s-circle-in-the-dark-room-is-black.md) |
| The Ib of the hallucination does not walk away | 104, event 15 | [the task](order-34-in-a-page-own-route.md) |

**Looks only, fixed**: Mary in Ib's colours on 107 (`3ed10933`, `03cdd306`); the picture's colours under a face, 92
(`a0a58534`); a box after a reload with the last window's frame, 41 (`b0eb1891`).

**Looks only, left**

| What | Map |
|---|---|
| Mary's colours on 63 and 73, TRASH on 107 | [a draft](ib-mary-changes-colours-in-her-bad-ending.md) |
| A dimmed map is black | 74 and "Return to title?": [a draft](ib-a-dimmed-map-is-a-black-one.md) |
| Two big pictures at once show the higher | 1, 48 and 56 had it, and other games do: [a draft](two-big-pictures-up-at-once-show-only-the-higher-one.md) |
| The black beside a message | 88, 90, 92, 94, 134: Calandria's |
| The open door's frame, for a moment | 134, events 43 and 47; the lady comes out all the same |
| Characters in a lent palette | 4, 30, 62, 94, 121, 133, 147: look right |
| 500 portraits as the message's face | decided |
| Battle animations not drawn | 20, 27, 44, 47, 62, 63, 68, 110, 134; their sounds are in the bytecode (read, not heard) |
| Translucent drawn opaque | 63, 64, 68, 104 (read) |
| A black frame in a transition "none" | 104, 130, 133, 149 (read) |
| The zoom of `pict_pandora` | 90 (read) |
| A route's short of slots | 33, 39 and 66: never so many at once (read) |
| The rain's colours, lent | 34 maps (read) |
| Mary's sound at the door, order 35 | 63 (read) |

No sound is listed as dropped. Without the `.msu` there is no music but `puppet`, as the port's page says.

### 2026-12-23, hornero: In main

the-advocate `4c2b6398`, ports `4ab30121`, with the rest of the night's branches. Run on the merged tree: the
test game, 2633; ABL's suite, 660; just test, rust-test and lint; and the ports' boot, 599 of 601, whose two reds, one
chapter of Ib's walk on both cores, were fixed and all of Ib's 200 run again.

---
name: "Desert Nightmare: the towns run at half speed"
description: "Every map that draws more than ~50 events takes two frames or more per round of the main loop —2.65 on map 62—: the town's streets play at 30 frames a second or less. With no row drawn, map 2 is back at one"
type: bug
status: done
status-changed: 2026-11-20T22:29:10-03:00
created: 2026-11-19T15:25:43-03:00
assignee: taro
author: huron
game: desert-nightmare
agents: [Hurón, Cardón]
---

Seen by Hurón on 2026-11-19, at the-advocate `62b6e5cb` and the ports
`1ea90bf`, for
[`desert-nightmare-what-it-takes-to-be-playable`](desert-nightmare-what-it-takes-to-be-playable.md).

**What is seen**: each map entered with a door's teleport and played 240
ticks (`~/scratch/huron/dn/sweep.py`), counting the frames between two
`ticks`: 2.0 frames a tick on maps 2, 3, 4, 6, 11 to 14, 43, 59 to 61,
67, 68 and 172; 2.55 on 5 and 2.65 on 62; between 1.2 and 1.8 on 10, 15,
17, 35, 63 to 66, 72 and 121; 1.0 on the interiors. The same played: 2.0
on map 2, 3 and 14. Every map at 2 draws more than ~50 events.

**On map 2 played, with every row's +14 zeroed** —nothing drawn, every
page still running— **1.0**; with the first 70 rows drawn, 1.0; with 80,
2.0. The frame's cost is drawing the events, not running them.

What those events are: the towns' buildings and props, cut in 24x32
pieces of CharSets and placed one per cell over the panorama —3,368 of
the game's 3,977 drawn events never change their look and nobody moves
them—. See the book's research
`ports/desert-nightmare/research/2026-11-19-what-it-takes-to-be-playable.md`.

## Fixed, to test (2026-11-19, Cardón)

By [`still-pieces-painted-into-a-painted-map`](still-pieces-painted-into-a-painted-map.md), at the-advocate `cardon-painted-pieces` (`70c3dd8f`) and the ports `cardon-painted-pieces` (`6cb07f1`): the still pieces are painted into the panorama, and the
26 towns of the sweep play at 1.0 frames per tick walking (1.07 on 172,
where a first-visit scene runs; 12 is a scene that leaves the map). Map 35,
the exit, at 1.52: its 27 people walk, and are the draft
[`desert-nightmare-characters-cut-on-crowded-lines`](desert-nightmare-characters-cut-on-crowded-lines.md).

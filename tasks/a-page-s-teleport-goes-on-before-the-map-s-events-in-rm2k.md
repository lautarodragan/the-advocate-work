---
name: "A page's teleport goes on before the map's events in RM2k"
description: "After a Teleport from a foreground page, easyrpg runs that page once when the transition ends and before the frame's map events; the console runs it after them, so what it does next is seen by the map's events a frame later"
type: bug
status: draft
status-changed: 2026-12-17T01:12:29-03:00
created: 2026-12-17T01:12:29-03:00
author: huron
links:
  found-in: [a-map-s-parallel-events-first-run-after-the-fade-in-not-in-its-black]
---

Read by Hurón on 2026-12-17 in easyrpg-player `9e67927`, doing
[`a-map-s-parallel-events-first-run-after-the-fade-in-not-in-its-black`](a-map-s-parallel-events-first-run-after-the-fade-in-not-in-its-black.md);
not reproduced, and not run on RPG_RT.

`Scene_Map::FinishPendingTeleport3` runs `PreUpdateForegroundEvents` when the
transition ends if the teleport came from a foreground page
(`run_foreground_events`), and then `MainFunction` runs a whole
`Player::Update` in the same frame: the page goes on, then the common and
the map's events, then the page again. The console's first tick after the
fade runs `map_events` and then the page, once.

**What would be seen**: a page that after its `Teleport` turns on the switch of
a parallel or autostart page has it start one frame later than in RM2k. To
do first: find a game where it shows, or a test game case that says so.

## Log

### 2026-12-17, Hurón: opened

Found while doing the pass in the black; by reading only.

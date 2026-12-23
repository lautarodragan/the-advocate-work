---
name: "An inn in a parallel page's first run is slept with the screen lit"
description: "In the run of a map's events before it shows, the EraseScreen of a compiled inn does nothing and its night waits for the map, so the night would pass over a lit map; no game is known to do it"
type: bug
status: draft
status-changed: 2026-12-17T01:12:29-03:00
created: 2026-12-17T01:12:29-03:00
author: huron
links:
  found-in: [a-map-s-parallel-events-first-run-after-the-fade-in-not-in-its-black]
---

Seen by Hurón on 2026-12-17 reading, doing
[`a-map-s-parallel-events-first-run-after-the-fade-in-not-in-its-black`](a-map-s-parallel-events-first-run-after-the-fade-in-not-in-its-black.md);
not reproduced, and no game looked for.

`compile_inn` fades the screen out with an `EraseScreen` and then asks for the
night, `OP_INN`. In the pass before a map shows, the first does nothing, as
in RM2k, and the second waits for the first tick (`scene_waits`), when the
screen is lit. In RM2k the inn is `Scene_Map::CallInn`, asked for as a scene,
and fades on its own when the transition is done. It takes an inn that asks
nothing, in a parallel page with no wait before it.

## Log

### 2026-12-17, Hurón: opened

Found while doing the pass in the black; by reading only.

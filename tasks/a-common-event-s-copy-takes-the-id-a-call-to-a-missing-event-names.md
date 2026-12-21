---
name: "A common event's copy on a map takes the id a call to a missing event names"
description: "The copy a map gets of a common event with pictures takes the id after the map's highest; a CallEvent on that map to that id, which RM2k skips because the event does not exist, then runs the copy instead"
type: bug
status: doing
author: calandria
agents: [Calandria]
game: [frozen-world]
assignee: calandria
links:
  found-in: [frozen-world-the-original-b-menu-with-today-s-tools]
---

Found by Calandria on 2026-12-20 while doing
[`frozen-world-the-original-b-menu-with-today-s-tools`](frozen-world-the-original-b-menu-with-today-s-tools.md),
with the-advocate `cb9c33a0` and the ports `0219b7e7`, the global tools.

**What happens**: `common_pages.rs` in rm2k-snes-convert gives a map's copy
of a common event with pictures the id after the map's highest event
(`map.events.iter().map(|e| e.id).max() + 1`, line ~203). Frozen World's map
76 has events 1 to 14, and its event 14 has a `CallEvent` to map event 15 on
pages 1 to 5. RM2k skips that call —the event is not there—, and so does
the converter today: `degradations.json` has five `call-skipped` entries,
"event 15 is not on the map, as in RM2k". **With the original common event
15 put back** (it shows pictures, so 133 maps get its copy), those five
entries are gone: the copy took id 15, and the call now names it. What runs
then was not played; by the ids, the menu copy's page.

**Not seen today in any port**: Frozen World's common event 15 is a
`ShowChoice` since 2026-10-19, so no map gets the copy. It shows as soon as
any game's common event with pictures is copied onto a map that calls a
missing event with the next id.

**To reproduce**: in a ports worktree, `frozen-world/data/db/commonevents.json`
as `just dump` brings it (the game's own), `just build`, and compare
`build/release/degradations.json` with `main`'s: map 76's `call-skipped`
entries disappear.

**The fix is not in doubt**: RM2k skips the call, so the copy needs an id
no `CallEvent` on the map names (or the calls resolved before the copy is
numbered).

## Log

### 2026-12-20, hornero: Promoted by Hornero

Promoted to todo: verified by Calandria on map 76 (the 5 `call-skipped` entries that vanish when
the copy takes id 15), a bug against what RM2k does, nothing to choose, nothing visible changes.

### 2026-12-21, hornero: Taken for Calandria

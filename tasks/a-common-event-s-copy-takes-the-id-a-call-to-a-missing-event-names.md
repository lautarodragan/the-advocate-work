---
name: "A common event's copy on a map takes the id a call to a missing event names"
description: "The copy a map gets of a common event with pictures takes the id after the map's highest; a CallEvent on that map to that id, which RM2k skips because the event does not exist, then runs the copy instead"
type: bug
status: done
status-changed: 2026-12-22T22:40:38-03:00
created: 2026-12-20T21:12:15-03:00
author: calandria
agents: [Calandria]
game: [frozen-world]
assignee: taro
links:
  found-in: [frozen-world-the-original-b-menu-with-today-s-tools]
  found: [a-common-event-s-copy-hides-the-map-s-corner-from-storeeventid]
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

### 2026-12-21, calandria: The id is one no command names

Worktrees from the-advocate `9c556f25` and the ports `34c612ca`.

**What limits the id: nothing.** The console knows its events by index, and
an RM2k id reaches it only as the words of two opcodes: `OP_CALL_BY`'s runs
(a `CallEvent` by two variables) and `OP_EVENT_AT`'s list (`StoreEventID`).
Every table is sized by how many events there are, not by the highest id.
So the copy's id is `COPY_EVENT`, -1, one constant in rm2k-snes-events that
rm2k-snes-convert uses too, instead of each working out the one after the
highest. RM2k numbers events from 1 and its editor writes no negative one.

**By a variable** it could still be reached, a variable can hold -1, so
`OP_CALL_BY` no longer carries the copy at all, nor the test pages' event,
number 0, which an unset variable named. `StoreEventID` carries 0, nobody,
for both.

**The test**: `a_copy_of_the_common_events_answers_to_no_number`, in the event
compiler: for every number from 0 to 300, `CallEvent`, `MoveEvent`,
`ChangeEventLocation` (constant and by variables), `TradeEventLocations` (each
side), `FlashSprite`, `ShowBattleAnimation`, `ControlVars` of its cell and a
branch on where it faces compile to the same bytes and the same losses with the
copy on the map and without it. Red before, on `CallEvent` of the next id.

### 2026-12-21, calandria: Reproduced, played, and what changes in the ports

**Frozen World's own common event 15** put back in a worktree (copied into 133
maps): with `main`'s tools map 76 has no `call-skipped` for event 15; with the
fix, the five are back ("event 15 is not on the map, as in RM2k").

**The test game**: `postcard-not-called`, in `test_shared_copies.py`. The card
rack, map 380, has one event, and its page calls event 2 by its number and by
two variables, and asks `StoreEventID` for (0, 0), where the copy stands. Red
with `main`'s tools on snes9x and bsnes, green with the fix. Numbers used:
switch 3020 and variables 3260 to 3263; no map and no common event of mine.

**The ports**, each built with both tools and `advocate compare`: twelve of
the thirteen the same byte for byte, `degradations.json` too in all. **Ib
changes**: it has copies in its 65 maps and a `StoreEventID` in five —20,
33, 42, 59 and 60—, and in each one's bytecode one byte changes, the copy's
word in the list, from its old id to 0. The rest of what differs in the ROM is
where their compressed code moves what comes after. Desert Nightmare and
Sunset over Imdahl, which have copies too, do not change: the id did not
reach the cartridge.

### 2026-12-21, calandria: Verified, to testing

Branch `calandria-copy-id` of the-advocate: `5d3e1a20`, and `d1f43bc3`, which
merges `main` at `9010a740`. The ports have no commit of mine; run at `8278571e`.

On the merged tree, with its own tools, all exit 0: the crates `events` and
`convert`; `just test`, 41 passed; `just lint`; `just test-game`, 2530 passed,
8 skipped, 1 xfailed; the ports' `just boot`, 326 passed; ABL's `just tests`,
660 passed, 2 skipped. No golden changed. `abl.sfc` (debug), sha256
`ed184edb…`. The `advocate compare` of the ports is from before that merge,
from `9c556f25` to the fix alone.

**When merging**: `just install advocate`. No book page changes. Nothing is
seen in any port, so there is nothing to look for by playing.

**Not covered**: Frozen World with its own common event 15 was built, not
played; what was played is the test game's same case.

### 2026-12-21, hornero: In main

Merged and pushed. The whole verification is Calandria's, on the tree with both changes: `just
test` 41 passed, lint, the test game 2530, `just boot` 326, ABL 660. With the XYZ import alone,
Hornero's: the thirteen ports byte for byte equal, `just boot` 326, ABL, lint, and the crates
xyz, project, cartridge and convert.

### 2026-12-22, hornero: Closed by taro, with what is left of The Frozen World

taro, in chat, of The Frozen World's tasks still in testing:

> Sospecho que todo el resto de las de TFW que quedan en `testing` podrían pasar a `done`. Todas lucen como internas, y como que habría notado algo en el juego a estas alturas. Jugué todo Coast Road sin problemas.

And, with the debug screen's switches and variables, as far as the market and the wizard's tower, map 122.

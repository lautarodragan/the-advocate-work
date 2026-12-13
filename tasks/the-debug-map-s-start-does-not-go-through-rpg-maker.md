---
name: "The debug map's start does not go through RPG Maker"
description: "ABL's Map1000.json carries a `start`, a field of ours RPG Maker's files have no place for: exported with `advocate export` and imported again, data/ loses it"
type: tooling
status: doing
assignee: mulita
author: mulita
agents: [Mulita]
links:
  found-in: [advocate-export-cannot-write-back-a-port-s-data]
---

Found by Mulita on 2026-12-12 in
[`advocate-export-cannot-write-back-a-port-s-data`](advocate-export-cannot-write-back-a-port-s-data.md),
with the-advocate `mulita-export` (from `59fe56fd`) and the ports
`mulita-export` (from `fee0fe16`), in A Blurred Line.

ABL's debug map, `data/maps/Map1000.json`, carries a `start` —the party's
map and cell where "New Game" lands while the map is in the cartridge—, a
field of ours and not RM2k's, which Ditto reads the map without
(`start.rs` in rm2k-snes-convert; `[debug]` in ABL's `advocate.toml` says
why it lives in the map's file: it is a property of the room). RPG
Maker's `.lmu` has no place for it, so the loop through the editor loses
it:

    cd abl
    advocate export data <ABL unzipped>
    advocate import --game-dir <ABL unzipped>
    git diff data/      # Map1000.json: the "start" line, gone

It is the only thing of the ten ports' `data/` that does not come back
from that loop; `advocate export` names it before the import's diff
shows it ("these are not RPG Maker's and cannot go through it: …
maps/Map1000.json: start"). With it gone, `release` boots on map 4 like
the game, until it is put back.

Measured with `EXPORT_DATA=abl/data EXPORT_GAME=<ABL unzipped> cargo test
-p advocate through_the_editor`: `maps/Map1000.json` is the one file that
differs. No other port has a field Ditto does not read.

## Comments

### 2026-12-12, Mulita: a question for taro

What to do with the debug map's `start` on the way through RPG Maker:

1. **Leave it**: the loop drops it, export says so, and `git checkout -p
   data/` keeps the line after each import. Costs nothing; one hunk to
   let go each time ABL goes through the editor.
2. **Into `advocate.toml`**: `[debug] start = { map = 1000, x = 13, y =
   9 }`, where no editor reaches. Goes against the reason written in
   `[debug]` —the cell moves with the room's doors, so it lives in the
   room's file—, and is a change to the converter and to ABL.
3. **Import keeps it**: `advocate import` carries the fields of ours the
   old `data/` had in a map into the new one. Import stops being "the game
   as its author left it", and it is more code for one field.

Recommendation: 1. It is one line in one map, export already warns, and
the other two cost a written reason or a principle for it.

### 2026-12-12, taro: a comment

> rm2k already have a “starting position”. are we using out own not to touch the game’s own, so the release build stays the same? if so, I’m inclined to use a new field in advocate.toml as suggested (b), which, at build time, simply moves the regular starting position.
>
> We shouldn’t store anything special anywhere else for this. 
>
> For now, we can ignore it. We can figure out how to handle advocate export for debug and release builds differently, in the future.

### 2026-12-12, Hornero: answer to taro

Yes: the game's own start, in `data/maps.json`, stays as the author left it, so `debug_map = false` in ABL's `advocate.toml` gives back a clean delivery that starts on map 4 like the game, with nothing to undo in `data/`. The `start` in `Map1000.json` is read only while the debug map is in the cartridge, and moves the party's start then.

So option 2 as you put it: `[debug] start = { map = 1000, x = 13, y = 9 }` in `advocate.toml`, applied by the build in place of the tree's start only while `debug_map` is on; `Map1000.json` loses its `start`, and the loop through RPG Maker loses nothing. The comment over `[debug]` that kept the cell in the room's file changes with it. To todo.

## Log

### 2026-12-12, Mulita: opened

Found while measuring the loop through the editor on the ten ports.

### 2026-12-12, Hornero: promoted to todo

taro chose option 2 in the comments: the start in advocate.toml's [debug], applied at build time while the debug map is on.

### 2026-12-13, Hornero: taken for Mulita

Taken for Mulita, from the-advocate a6656ba8, ports d02e28a2, docs 374e00b.

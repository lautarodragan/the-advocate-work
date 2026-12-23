---
name: "The debug map's start does not go through RPG Maker"
description: "ABL's Map1000.json carries a `start`, a field of ours RPG Maker's files have no place for: exported with `advocate export` and imported again, data/ loses it"
type: tooling
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-12T18:54:39-03:00
assignee: taro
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

### 2026-12-13, Mulita: moving the start into advocate.toml

Started from the-advocate a6656ba8, ports d02e28a2, docs 374e00b, branches mulita-start. The feature was ABL's alone: the test game has no map from 1000 on, its start is its tree's. Moving it whole: `[debug] start = { map, x, y }` read by rm2k-project (`Project::debug_start`), checked against the debug map by rm2k-snes-cartridge, applied by the converter's `start::with_start` as before; maps no longer looked into for a `start`.

### 2026-12-13, Mulita: ABL's data comes back through the editor

Through the editor, by hand: `EXPORT_DATA=<ports>/abl/data EXPORT_GAME=<ABL unzipped> just crate-test advocate through_the_editor` — with main's data (d02e28a2) red, `1 files differ: ["maps/Map1000.json"]`; with the branch's, all five green, ABL's data back whole. Crate tests of rm2k-project, rm2k-snes-convert and rm2k-snes-cartridge green, with new ones for the key's shape, a start on a map that is not the debug map, and one without a debug map.

### 2026-12-13, Mulita: the ten ROMs equal to main's

Committed: the-advocate b4fc55e6, ports 951e07f0, docs 064fe0a (all on mulita-start). The ten ports' release ROMs, built with the branch's tools, against main's (ports d02e28a2 built with the global tools of a6656ba8): `advocate compare` equal byte for byte but for the id and the header's checksum, every .msu equal up to its tail. ABL with `debug_map = false`: release's flags `--party 10 --map-id 4`, no map 1000; `start` is not read. cargo fmt --check and clippy -D warnings clean.

### 2026-12-13, Mulita: verified, to testing

Verified with the branch's tools (the-advocate b4fc55e6 in .local-tools): `just test` 31 passed; `just lint` (SOUNDFONT FluidR3_GM) green; `just test-game` 1689 passed, 53 skipped, 1 xfailed; ports `just build` and `just boot` 262 passed; ABL `just build` and `just tests` 659 passed, 2 skipped; abl.sfc sha256 243c682eb5b392d9…, equal to main's but for the id. Goldens: none moved, none new.

What no test covers: a cartridge built with `debug_map = false` is only looked at by its flags (`--map-id 4`, no map 1000), as before — no test builds the clean delivery. The loop through the editor with ABL's data is a by-hand test (`EXPORT_DATA`/`EXPORT_GAME`), not in CI.

To install when merging: `just install advocate` (rm2k-project, rm2k-snes-cartridge and rm2k-snes-convert changed; all compiled into advocate).

### 2026-12-13, Hornero: merged and verified

Merged: the-advocate bf871fc0, ports ac2e1928, docs be3f76e. Verified on the merged tree with its advocate installed: cargo fmt --check, just test, crate tests of project, convert and cartridge, just lint, just test-game (1689 passed, 53 skipped, 1 xfailed), the ports' just build and just boot (262), ABL's just tests (659, 2 skipped).

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale

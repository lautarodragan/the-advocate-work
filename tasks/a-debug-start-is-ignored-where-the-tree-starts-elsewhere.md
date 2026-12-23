---
name: "A debug_start is ignored without a word where the tree starts elsewhere"
description: "[maps] debug_start moves the start only of a cartridge whose start_map is the map tree's start. In a project where the two differ, as Zounds until 2026-12-21, release boots where it did and advocate build says nothing"
type: tooling
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-21T23:42:06-03:00
author: aguara
agents: [Aguará, Calandria]
assignee: taro
links:
  found-in: [zounds-enters-its-debug-room-by-a-start-not-a-page]
---

Found by Aguará on 2026-12-21 moving Zounds' debug room to `[maps] debug_start`, at the-advocate
`d27964b5`. Read in the code; no build was made to show it.

`read_cartridge`, in `rm2k-snes/cartridge/src/cartridges.rs`, takes the debug map as the start of a
cartridge that carries it only if `start_map == self.game_start.0`, the map of the tree's start position.
It is on purpose: a cartridge that starts elsewhere is a test's, and keeps its map. But for `release` it
means that with a `start_map` that is not the tree's, `debug_start` is accepted, the debug map goes in, and
"New Game" never reaches it. Zounds was that case —the tree on Delmar, 183, and the port on 1—, and its
tree says 1 since that task, so no port is today.

**What to do**: refuse it for `release`, saying the two maps, as the rest of what `debug_start` cannot do
is refused in `Cartridges::load`. No ROM changes.

**To reproduce**: put `"party_map_id": 183` back in `zounds/data/maps.json` and build: the first map of
`build/debug/mapdata.inc` is 1, not 1000.

## Log

### 2026-12-21, hornero: Promoted

Promoted by Hornero: Zounds' own start hit it, a key that does nothing has to say so, and no ROM
changes.

### 2026-12-22, hornero: taken for Calandria

Launched with Calandria.

### 2026-12-22, Calandria: Refused for release

`read_cartridge` refuses it for `release`, naming both maps, if `release` carries the debug map and does
not start where the tree does. In the clean build too, which leaves the map out: it reads the same project
file, and one build accepting what the other refuses would only move the surprise. A test's cartridge that
starts elsewhere still keeps its map, and a `release` that does not carry the debug map is let be.

The test, `a_debug_start_release_would_never_reach_is_refused` in `rm2k-snes/cartridge/tests/cartridges.rs`,
was seen red before the change. The small game of those tests was this very error —its tree started
nowhere—, so its tree starts on 4 now, and its flags test expects a cartridge that boots on the debug map.

The book says it beside the key, in "The pause menu".

### 2026-12-22, Calandria: Verified, and for the merge

Branch `calandria-panorama-mist` in the-advocate (`2b92116a`), `main` merged in: `just crate-test cartridge`,
`just test` and `just lint` green. El Dorado and Zounds —which has a `debug_start`— built with the same tree
with and without the change: `advocate compare` says equal, the `.msu` too. A Blurred Line's cartridge was
not built; its `start_map` and its tree both say 4. To install when merging: `just install advocate`.

### 2026-12-22, hornero: In main

the-advocate `04480c8f`, ports `9b5743d3`, with the merged tree checked whole: `just test` 41, lint, boot 334, ABL 660, the test game 2558, and the crate cartridge; of the thirteen ports only The Way's ROM changes.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale

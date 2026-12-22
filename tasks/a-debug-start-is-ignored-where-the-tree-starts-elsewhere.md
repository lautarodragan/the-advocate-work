---
name: "A debug_start is ignored without a word where the tree starts elsewhere"
description: "[maps] debug_start moves the start only of a cartridge whose start_map is the map tree's start. In a project where the two differ, as Zounds until 2026-12-21, release boots where it did and advocate build says nothing"
type: tooling
status: doing
author: aguara
agents: [Aguará, Calandria]
assignee: calandria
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

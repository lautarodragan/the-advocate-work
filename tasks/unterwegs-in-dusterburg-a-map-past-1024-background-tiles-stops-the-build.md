---
name: "Unterwegs in Düsterburg: a map past 1024 background tiles stops the build"
description: "Maps 200 (KLIPPING, 80x33) and 216 (zeitreise, 55x60) need more than the 1024 distinct tiles a tilemap entry numbers, and Wally stops the whole conversion instead of leaving them out or degrading them"
type: bug
game: unterwegs-in-dusterburg
status: testing
status-changed: 2026-12-26T03:40:32-03:00
created: 2026-12-15T14:41:28-03:00
author: chaja
agents: [Chajá, Carpintero]
assignee: taro
links:
  found: [a-fused-map-could-keep-its-panorama-by-fusing-further, the-tiles-of-the-layer-above-could-be-fused-too]
  found-in: [unterwegs-in-dusterburg-what-it-takes-to-port]
---

Found by Chajá on 2026-12-15 measuring what porting Unterwegs in Düsterburg
1.3 (English) would take.

**What is seen**: `advocate build` stops with

    map 200: wally: the picture needs more than 1024 distinct tiles; a tilemap entry has ten bits for the tile number

and the same for map 216 (and for its ChipSet variant). Nothing of the game
is built. Map 200 is KLIPPING, 80x33 cells with the panorama `meer-1`;
map 216 is zeitreise, 55x60, ChipSet 77. Neither is near the start: the
player first walks on map 1.

The message is Voodoo's (`snes/voodoo/src/convert.rs`), reached from
Wally's background: a whole map's background is numbered as one picture,
and past 1024 distinct tiles no tilemap entry can point at the rest. Other
limits of the same family —a background past what the layouts leave— merge
the tiles most like each other with a warning (`map N: WARNING, N distinct
background tiles were fused…`); this one comes before that and stops.

**How to reproduce**: the-advocate `0bf2118c` on `chaja-uid` (with the
switch table widened, which the game needs to get this far), the ports'
`chaja-uid` `unterwegs-in-dusterburg/` with `GAME_DIR` on the game
unpacked; take 200 and 216 out of `excluded` in its `advocate.toml` and
`just build`.

**What to decide**: whether such a map is merged down like the others, left
out with a warning like a map whose grid does not fit WRAM, or split. The
tiles merged past 1024 would be a change in what is seen; leaving it out, a
map missing.

## Comments

### 2026-12-15, Chajá: a question for taro

Two maps of Unterwegs in Düsterburg, far from the start, stop the whole build because their background needs more than 1024 distinct tiles. What to do with such a map changes what is seen:

1. **Merge**: fuse the tiles most like each other until the background fits, as the converter already does when a background passes what the VRAM layouts leave, with its warning. The map is there, drawn a little worse.
2. **Leave out**: leave the map out with a warning, as a map whose grid does not fit WRAM; a teleport to it shows the box that says the map is missing.
3. **Stop**: keep stopping, and have each game exclude such maps in its `advocate.toml`.

Recommendation: **Merge**, since it is the answer the converter already gives to the same kind of excess and it keeps every map playable. Nothing is decided for this port, which taro has not asked for yet.

### 2026-12-25, hornero: (1): the tiles are fused

Asked in chat on 2026-12-25 whether to fuse the tiles most like each other on maps 200 and 216, though they look a little worse, so that they fit, taro answered:

> Dale.

It is this task's option 1. It waits for Carpintero to finish moving the poses to the `.msu`, on the same game.

## Log

### 2026-12-19, Chajá: Left out, not a stop

It no longer stops the build: since the-advocate `chaja-uid-stops`, "A map the console has no room for is left out, and the rest is built", 200 and 216 are left out, with a line each at the end of `advocate build` and a `map-left-out` in the degradations; a jump to them is the box of a missing map. So what the question asks is now between its 1 and its 2, and 2 is what there is.

Found on the way: 1 has a precedent in Wally, `VEIL_FUSE_FIRST` in `layers.rs`: Vampires Dawn's map 179, flattened under its veil, passed the 1024 too and is fused to 960 tiles first and to the layout's after. The same step before any other way of drawing a map is what 1 would be.

### 2026-12-25, hornero: Promoted by Hornero: taro chose to fuse

Queued behind the poses. The step is the one `VEIL_FUSE_FIRST` takes in `layers.rs`, before any other way of drawing the map.

### 2026-12-25, Carpintero: 200 is in, with 485 of its tiles fused; 216 stays out by its layer above

the-advocate `carpintero-fuse`. **`fused_first`, in Wally's `layers.rs`**: a map that converts in no way at all has its ground fused to the 960 tiles a veil's map is fused to first in the same case, and goes on as any other's: every way of making room, and at the end the fusion to what its layout leaves, from the map as it was. The warning and the `background-tiles-fused` in the degradations say how many.

**200, Klipping, is in**: 485 tiles fused, down to 542. The ground looks a little worse and no more: a door's dark is mottled, the foot of the well and a sack take a neighbour's tile. The three places where most changes, without events, the original on the left:

![The ground, the original and the console](images/unterwegs-in-dusterburg-a-map-past-1024-background-tiles-stops-the-build/ground.png)

**What is seen worse there is not the fusing.** On screen the sea is black, most trees and many passers-by are missing, and some people wear others' colours:

![On screen, the original and the console](images/unterwegs-in-dusterburg-a-map-past-1024-background-tiles-stops-the-build/screen.png)

- **The sea**: no layout with a panorama has room for that ground. Draft: [`a-fused-map-could-keep-its-panorama-by-fusing-further`](a-fused-map-could-keep-its-panorama-by-fusing-further.md).
- **The trees and the people**: 503 events, and the console's memory holds 120. 234 that lose only their looks are left out, 178 of them of the map's 200 trees, every one with more than one page, which is [`still-events-with-a-day-and-a-night-page-are-painted`](still-events-with-a-day-and-a-night-page-are-painted.md). Of those left, up to 19 are in view for 13 slots.
- **The colours**: 29 drawings without a palette of their own, and the layer above short of them: the stall's awning has an orange strip.

**216, zeitreise, is still out.** Its ground, 1,081 tiles, is no longer what stops it: 302 tiles above the hero, 46 more than any layout holds; and 896 of sprites with a slot each, where the one layout with room above has 384. Draft: [`the-tiles-of-the-layer-above-could-be-fused-too`](the-tiles-of-the-layer-above-could-be-fused-too.md). There is no capture of it beside the original, as there is nothing to see.

**What is left with 200 in: 0.33 MB** with everything that may leave out, 9 halves of a bank and 32,431 B. It was 0.35: the map costs 18 KB of what cannot leave.

**Tests**: Wally's `a_background_past_what_an_entry_names_is_fused_too`, red without the step; and in the test game the attic, map 563, 1,161 distinct tiles, with two goldens. The kaleidoscope, 561, is still left out, by the table of its 2,150 blocks, and its test says the same as before; it now takes 42 s of a cold build, since its 10,789 tiles are fused before that is known.

Captures: `/shared/captures/2026-12-25-dusterburg-map-past-1024/`.

### 2026-12-25, Carpintero: What ran, and what is to be installed

With the branch's tools: `just lint`, `just test`, `just rust-test`, the whole test game, the ports' `just build` and `just boot`, and A Blurred Line's suite, all green; the last commit, which only shortens Wally's test, with that test file alone. `advocate compare` over the thirteen ports against `7efd9a08a`: equal, and their degradations too. In Unterwegs in Düsterburg, whole, a jump to 200 and the first maps' walk.

No test looks at 200 itself with a golden, nor walks it to the end; it was seen in snes9x, at five cells.

**To install when merging**: `just install advocate`. The game's branches, `carpintero-dusterburg` in the ports and the book, are not for main; 200 is in there and 216 in `excluded`.

### 2026-12-25, hornero: Merged

On the-advocate `959985b11` and the book `35e4c47`. On the merged tree, all green: `just test`, `rust-test`, `lint`, the test game (2946 passed), the thirteen ports' build and boot (669), and A Blurred Line's suite (666). Looked at the captures and the attic's goldens: the ground is a little worse, as taro accepted; what stands out on map 200 is the people in others' colours and the trees cut or missing.

The build of Unterwegs in Düsterburg in taro's hands is from before this: map 200 is not in it.

### 2026-12-26, hornero: delivered

In the builds to play: the-advocate 072dbc52c, the ports 04765986.

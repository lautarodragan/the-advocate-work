---
name: "Unterwegs in Düsterburg: a map past 1024 background tiles stops the build"
description: "Maps 200 (KLIPPING, 80x33) and 216 (zeitreise, 55x60) need more than the 1024 distinct tiles a tilemap entry numbers, and Wally stops the whole conversion instead of leaving them out or degrading them"
type: bug
game: unterwegs-in-dusterburg
status: doing
status-changed: 2026-12-25T19:30:54-03:00
created: 2026-12-15T14:41:28-03:00
author: chaja
agents: [Chajá, Carpintero]
assignee: carpintero
links:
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

---
name: "A panorama is black beside a message's own frame"
description: "On a map whose panorama is BG2 —mode 3—, the lines of a message framed by the game's pictures lose the panorama across the whole screen, not only under the frame: Ib's crayon maps go black around the portrait"
type: bug
status: testing
status-changed: 2026-12-23T01:09:25-03:00
created: 2026-12-22T07:22:10-03:00
author: mulita
agents: [Mulita, Calandria]
game: ib
assignee: taro
links:
  found-in: [a-message-s-pictures-drawn-over-the-map]
  relates: [a-panorama-is-black-behind-a-message-without-its-background]
---

On the window's lines BG2 is the window, edge to edge. Under a frame narrower
than the screen the ground still shows beside it, because it is BG1; a
panorama in mode 3 **is** BG2, so there it goes away and what is left is
black, above, below and beside the frame.

![Ib's map 90: the original in EasyRPG, and the port](images/a-panorama-is-black-beside-a-message-s-own-frame/ib-map-90.png)

Seen on Ib's maps 88, 90, 92, 94 and 134, on 2026-12-22, the same with the
tools before that day's portraits as with them. To see it: map 90, facing the
box from (20, 8), and the line after the first.

The book says it of the layer above —[What a message's frame does not
model](https://github.com/lautarodragan/the-advocate-docs/blob/main/src/divergences/what-a-message-s-frame-does-not-model.md)—,
and now of the panorama.

**Not measured**: whether BG2 could be the window on the frame's columns
alone. The panorama and the window are two tilemaps of the same layer, so it
would take the window's cells beside the frame to carry the panorama's, as
`message_layer.s` does for the layer above of a bare window.

## Log

### 2026-12-22, hornero: promoted by Hornero: first whether it can be done

Against what RM2k shows, and seen on five maps. First it is measured whether the window's cells beside the
frame can carry the panorama's, as `message_layer.s` does with the layer above; if it costs something to be
chosen, it goes back to taro.

### 2026-12-23, Calandria: the panorama goes on beside the frame

The window's cells beside the frame carry the panorama's own entries: both
tilemaps are BG2's and name the same tiles, so it costs no VRAM, no tile and
no colour. Two vblanks read them while the box's lines go up blanked, a third
writes them, and the box opens on the frame it did, on Ib's map 90 and on the
test game's easel, in snes9x and in bsnes with the vblank probe.
`runtime/message_beside.s`, in the-advocate.

![Map 90, before and after](images/a-panorama-is-black-beside-a-message-s-own-frame/ib-map-90-before-and-after.png)

**What it cannot carry stays black**: a panorama that scrolls on its own or
stops between two cells —in Ib, some places of the doll room, 107—, a veil, a
big picture up, a box over an inn's gold; and the pixels of a cell the frame
covers in part, three columns at the right of Ib's frame and two lines over it
beside a face. While the camera moves under an open box the cells stand still,
and follow when it stops.

Seen on 88, 90, 92 and 94, and 90 beside the original in EasyRPG. On 134 the
boxes looked at were the System's window, the whole width: not one of its frames.
**When merging, install `advocate`.** Captures, before, after and difference:
`captures/2026-12-23-panorama-behind-messages/`.

### 2026-12-23, Calandria: the suites, and a box that opened a frame late

The first version made some boxes **without** a frame open one frame late,
with letters already typed: after the shop or the save menu, on bsnes, 7 of 24
over six phases of the frame. That vblank may end right at the last line the
HDMA may be turned on in, and two calls for nothing put it past. A box without
a frame does not make them now, and none of the 24 does it. That vblank had no
room to spare before this either.

Run on the-advocate's `calandria-panorama`, `a0d6158e`: `just test-game`, `just
lint`, `just test`, the ports' `just build` and `just boot`, and ABL's `just
tests`, green but for Ib's golden `ib-frame`, which changes as wanted and is
its own commit. `just rust-test` ran on an earlier commit of the branch, with
the same Rust. The test game's music tests need FluidR3_GM in `SOUNDFONT`, CI's:
with Microsoft's, thirteen are red.

**No test covers** a veil, a gold window over a framed box, nor the camera
moving under one.

### 2026-12-23, hornero: In main

the-advocate `4c2b6398`, ports `4ab30121`, with the rest of the night's branches. Run on the merged tree: the
test game, 2633; ABL's suite, 660; just test, rust-test and lint; and the ports' boot, 599 of 601, whose two reds, one
chapter of Ib's walk on both cores, were fixed and all of Ib's 200 run again.

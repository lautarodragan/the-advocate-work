---
name: "A big picture that replaces another blinks black"
description: "Showing a picture of the whole screen over another one is two to four frames of black, measured over the 75 changes of Ib's storybook; part of it is the tilemap, which is decompressed with the screen already off"
type: feature
status: doing
author: mulita
agents: [Mulita]
game: ib
assignee: mulita
links:
  found-in: [ib-the-storybook-s-movie]
---

Seen by Mulita on 2026-12-21, on the-advocate's branch `mulita-movie`
(`09ae6409`), in Ib's storybook: map 28, from the cell under the book,
*Read*. Its movie is 76 `ShowPicture`s of the whole screen under one number,
one every second or so. In RPG_RT each takes the place of the one before
with nothing in between; on the console each change is black for a moment.

**Measured**, in frames of black per change, the same on snes9x and bsnes
but for one of them: 2 in 41 of the 75, 3 in 33, 4 in one. The layers are
18 KB of tiles or less, whose DMA is about a third of a frame.

**Where it goes**, read in the code and not measured apart: `big_load`, in
`runtime/big_picture.s`, turns the screen off first of all, and then sends
the tiles, **decompresses the tilemap** —`big_unpack`, on the CPU— and
sends it, stamps the window's, empties the layer above and changes the
registers; the brightness comes back in the next vblank after all that.

What could shorten it, none tried:

* decompress the tilemap before turning the screen off;
* when the picture that goes is a big one too, skip what is already done:
  the window's tilemap, the layer above and the mode are as they were left.

With both, the black may be a single frame. None at all would need the old
picture to stay in VRAM while the new one goes up, and two of 18 KB with
their tilemaps do not fit beside the message window's.

## Log

### 2026-12-22, hornero: Promoted, and to Mulita

Promoted by Hornero: measured, with its file and its cause, and nothing to choose: less black
between two big pictures is towards RM2k, and the other two change no ROM.

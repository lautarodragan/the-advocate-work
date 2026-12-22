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
  found: [a-box-over-a-big-picture-is-not-seen-on-a-map-with-a-panorama, a-big-picture-is-gone-after-a-battle-and-the-map-comes-back-broken, a-big-picture-that-brings-the-sprites-back-overwrites-the-carried-page]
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

### 2026-12-22, mulita: one black frame, on the test game

What the change does, in `runtime/big_picture.s`:

* the tilemap is decompressed, and the palette built with its tone, before
  the screen goes off;
* the screen goes off at the first line of a vblank and not wherever the beam
  is, so what is left has the vblank and the whole next frame;
* a picture that takes another's place leaves alone the window's tilemap, its
  HDMA's table and the layer above. **Not whenever a picture is up**: a
  battle, a shop or the slot screen load the map's VRAM again with the picture
  still marked as up, so `BIG_SET` says whether they are in place, and
  `anim_buf_clear`, which all of those call, clears it.

The test, `test-game/tests/test_big_takes_its_place.py`, on both cores: three
changes of a picture of some 700 tiles, one black frame each. With the
palette still built in the black there were two.

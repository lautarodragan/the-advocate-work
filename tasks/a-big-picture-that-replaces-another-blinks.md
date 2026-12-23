---
name: "A big picture that replaces another blinks black"
description: "Showing a picture of the whole screen over another one is two to four frames of black, measured over the 75 changes of Ib's storybook; part of it is the tilemap, which is decompressed with the screen already off"
type: feature
status: testing
status-changed: 2026-12-22T05:50:01-03:00
created: 2026-12-21T23:41:49-03:00
author: mulita
agents: [Mulita]
game: ib
assignee: taro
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

### 2026-12-22, mulita: the storybook, and what else goes through big_load

**The storybook's 75 changes**, in black frames, the same on snes9x and bsnes:

| black frames | before | after |
|---|---|---|
| 1 | 0 | 74 |
| 2 | 41 | 1 |
| 3 | 33 | 0 |
| 4 | 1 | 0 |

The one with two is the first that needs the map's sprites moved out of its
way. The tilemap goes up before that move now, so it is decompressed once.

A change takes two frames in all, half a frame more than before: the old
picture stays up while the new one is made ready. So the `Wait`s of Ib's page
are counted again, and its start: against the sound, on snes9x with the MSU-1,
no shot is more than 0.07 s off.

**What else was compared**, the test game with the old runtime and the new, on
both cores, every still screen equal at 15 bits:

* a tint in progress under three changes of picture, and the map tinted after;
* a battle with a picture up, another shown after it, a box over it, and the
  map after;
* changes of picture on the lookout and the haze, the two layouts whose
  panorama is where the picture's tilemap goes.

Those cases were for this and are not in the test game. The slot screen and a
box open while the picture changes are, in `test_big_takes_its_place.py`; the
pieces, in `test_pieces.py`. The third case of the new test is red if
`anim_buf_clear` does not clear `BIG_SET`.

Three things seen and not fixed, all from before this change, are drafts:
[a box over a big picture on a map with a panorama](a-box-over-a-big-picture-is-not-seen-on-a-map-with-a-panorama.md),
[a big picture after a battle](a-big-picture-is-gone-after-a-battle-and-the-map-comes-back-broken.md)
and
[the page carried from another map](a-big-picture-that-brings-the-sprites-back-overwrites-the-carried-page.md).

### 2026-12-22, mulita: Ib's menu test, and every frame of the storybook

`just boot` came out with one red, `test_the_menu_comes_on_whole` of
`test_ib_ib_and_garry_s_menus.py`: it took any bit of `BIG_FLAGS` for the
picture being up, and now `BIG_PENDING`, the palette ready, is set a frame
before the map goes. Traced frame by frame on both cores, the menu comes on
whole and stays the same, after three black frames. The test asks for `BIG_ON`
now.

The palette ready before the screen goes off could have shown the old picture in
the new one's colours: it does not, since `flush_video` runs from the main
loop and not in the wait of `big_dark`. Checked on the storybook, every lit
frame of its 76 stretches between blacks: each is one single image, in snes9x
and in bsnes. That check was a loose script, no test does it.

### 2026-12-22, mulita: What ran, and where it is

Branch `mulita-big-pictures`: the-advocate `255f4a5f`, the ports `51ab1672`,
the book `b7021f1`, each with `main` merged as of 4:36 that morning. On that
tree, with its own tools: `just test`, `just lint`, `just test-game` (2550
passed, 8 skipped, 1 xfailed), the ports' `just boot` (332 passed) and ABL's
`just tests` (660 passed, 2 skipped). `main` moved again after it, with the
pause menu: it merges without conflicts, and nothing was run on that merge.

### 2026-12-22, hornero: In main

the-advocate `4a9c63c9`, ports `5307ffad`, with the merged tree checked whole: `just test` 41, lint, boot 334, ABL 660, the test game 2558, and the crate convert.

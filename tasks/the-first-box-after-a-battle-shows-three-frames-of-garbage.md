---
name: "The first box after a battle shows three frames of garbage"
description: "The message window opens over the map with what the battle left in its text tiles: red and white noise in the lines below the first, one line less each frame, for three frames"
type: bug
status: done
status-changed: 2026-12-22T22:24:17-03:00
created: 2026-12-22T04:31:07-03:00
author: hornero
assignee: taro
agents: [Hornero, Cardón]
game: abl
links:
  relates: [an-msu-1-video-player-tried-on-ib-s-storybook]
---

Seen by Hornero in a frame of the clip Aguará recorded for the MSU-1's video, and reproduced on
A Blurred Line built from the-advocate `d1584d06`: the playthrough's `tangle` play
(`test_playthrough_tangle_golden`), recorded field by field in snes9x with
`abl/experiments/msu-video/record.py` of the ports.

![The six fields from 3658 to 3663](images/the-first-box-after-a-battle-shows-three-frames-of-garbage/six-fields.png)

After the battle, the guards' "Bring us up!" opens at field 3660 with three lines of noise; 3661
has two, 3662 one, and 3663 is clean. It looks like the text's tiles being blanked one line a frame
with the window already up; that is a reading of the picture, not of the code.

**What to find out**: whether it is every first box after a battle, and whether anything else that
reloads the VRAM —a map, a big picture, the menu, the shop— leaves the same; since when. A golden
taken with the text already written does not see it.

**What it has to do**: no frame shows the window with tiles that are not its own. RM2k opens it empty.

## Log

### 2026-12-22, hornero: opened

Verified, and towards RM2k with nothing to choose: taken without asking.

### 2026-12-22, Cardón: the cause, and the fix

A regression of the-advocate's `812965ea`, 2026-12-09, "A box the page opens on the tick it closed
the one before keeps the window". `msg_held` says the box was closed on this very tick, and only
`events_tick` clears it; a battle runs inside the page, with no tick, so it was still set on the way
back. The next box "kept" a window that was no longer up: `msg_open` at once, over the scene's
drawings in the text's tiles, and its four lines blanked one a vblank. Before that day every box
blanked its lines first and opened after.

**It needs a box right before the battle**, with nothing between them that ends the tick. A battle
after a `Wait`, or with no box before, opened clean.

**Who else**: every command that opens a screen inside the page. The shop, the save menu, the name
screen and a custom menu do not touch the text's tiles, so what showed was the box of before, whole,
going one line a frame. A teleport, the pause menu and an erased screen end the tick, and a big
picture leaves the text's tiles alone: with those the window is kept or opened as in RM2k.

**The fix**: `scene_waits`, where all five go through, clears `msg_held`. 3 bytes of bank 0. The
inn's choice also asks it and keeps the window of the box before, so it goes in by another label.

**A Blurred Line, the `tangle` play, field by field** in snes9x, above before and below after,
fields 3659 to 3665:

![Before, three fields of noise; after, none](images/the-first-box-after-a-battle-shows-three-frames-of-garbage/before-and-after.png)

| | window up | clean | first letters |
|---|---|---|---|
| before | 3660 | 3663 | 3664 |
| after | 3663 | 3663 | 3664 |

The window shows three fields later, when it is clean, and **the text on the same field**. Showing
it at 3660 already empty would take uploading the 7,680 bytes of the text area with the screen off,
and RM2k takes longer: its window opens with an animation of some eight frames.

Test game: the case `boxes-around-screens`, at the end of the tester's board, and
`test_boxes_around_screens.py`, which looks at every frame of the four openings. Red on both cores
and the four screens before; green after. The custom menu is not in it.

### 2026-12-22, Cardón: to testing

Branches `cardon-box`, with `main` of 2026-12-22 merged: the-advocate `ee444f61`, the ports
`2e6482a5`, the book `dc0d298`. To install when merging: `advocate`.

Run on that tree, all green: `just lint`; `just test` 41 passed; `just test-game` 2560 passed, 8
skipped, 1 xfailed, with FluidR3 GM; A Blurred Line's `just tests` 660 passed, 2 skipped (`abl.sfc`
`9f65191d…`); the ports' `just boot` 336 passed. The crate rm2k-snes-mapdata's own tests, before
the merge. No golden changed.

A first round of the test game, before the merge, gave 13 reds in `test_music_package`,
`test_msu_versions` and `test_shared_song`: it was built with Microsoft's SoundFont, whose samples
are lighter, and those cases ask for a package that does not fit.

Not covered by any test: a custom menu between two boxes, which goes through the same `scene_waits`.

### 2026-12-22, hornero: In main

the-advocate `317c2bf6`, ports `dc274b6f`, with the merged tree checked whole: the same tree, file by file, as the branch's, on which Cardón ran `just test` 41, lint, boot 336, ABL 660 and the test game 2560.

### 2026-12-22, hornero: Played by taro, and closed

taro, in chat, on A Blurred Line in Mesen:

> No vi el error. Acabo de probarlo, por si las dudas, en los Back Alleys que llevan a los Rat Tracks, y no hubo glitches visuales luego de la batalla, al hablar con el Bum que funciona de Inn.

That last battle does not meet the bug's condition, a box right before the battle. The Hover Tram's scene does, map 311 event 1 —"There he is! Get him!", the battle, "Bring us up!"—, and taro had just played it too and saw nothing wrong. `test_boxes_around_screens.py` looks at every frame of it in the test game.

---
name: "A picture zoomed under a pixel stops the build"
description: "A ShowPicture whose zoom leaves the picture less than a pixel high or wide on the console is an error that stops the build, where RM2k draws nothing; The Way's opening shows three at 1% and one at 6%"
type: bug
game: the-way
status: doing
author: tijereta
assignee: tijereta
agents: [Tijereta]
links:
  found-in: [the-way-ported]
  blocks: [the-way-ported]
---

Seen by Tijereta on 2026-12-10 while porting The Way, with the global
tools of the-advocate `2f91ccdb` and the ports at `b92837e9` plus the
branch `tijereta-the-way`.

**What happens**: `just build` in `the-way/` stops with

    map 15: rm2k-snes-images: a 458x60 picture centred at (160, 150) is 4x0 on the console's screen

and, with map 15 left out by hand,

    map 32: rm2k-snes-images: a 24x32 picture centred at (160, 104) is 0x2 on the console's screen

The message is an `Err` in `rm2k-snes/images/src/show_picture.rs` (the
zoomed path, `if w <= 0 || h <= 0`) and its twin in `background.rs`: a
size that rounds to zero after the zoom and the 320x240 to 256x224 scale
is taken as a mistake, and the whole build stops.

**What the game has**: the opening, map 15 ("Opening"), shows
`CrestfallenlogoWay`, `ProudlyPresents` and `WayIntroCreatorof` at **1%**
zoom and grows them with a `MovePicture` to 65–1000%: a logo that comes
out of a point. Map 32 ("E1IntroMap6") shows `Rhue` at 6%. In RM2k the
first frame is a dot or nothing. The others at small zooms —15% on map
16, 10% in common events— are big enough and convert.

**Reproduce**: `just build` in `the-way/` of the branch: map 15 is the
first error. With `excluded = [4, 5, 15, 32, 49, 51]`
and `start_map = 21` to see the rest build.

## Log

### 2026-12-10, Hornero: promoted and taken for Tijereta

Promoted by Hornero: reproduced by Tijereta with its case and its line, and RM2k draws nothing there, so the fix is not in doubt and goes towards RM2k. It blocks the build taro asked for; taken for Tijereta.

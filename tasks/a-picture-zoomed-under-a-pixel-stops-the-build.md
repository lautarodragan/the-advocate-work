---
name: "A picture zoomed under a pixel stops the build"
description: "A ShowPicture whose zoom leaves the picture less than a pixel high or wide on the console is an error that stops the build, where RM2k draws nothing; The Way's opening shows three at 1% and one at 6%"
type: bug
game: the-way
status: done
status-changed: 2026-12-10T22:53:31-03:00
created: 2026-12-10T19:05:51-03:00
author: tijereta
assignee: taro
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

### 2026-12-10, Tijereta: fixed: under a pixel draws nothing

the-advocate `55225832` on `tijereta-the-way`. `convert_shown` in `rm2k-snes/images/src/show_picture.rs`, its zoomed path, and `background::convert` both answer one transparent pixel where the picture lands, instead of an `Err`. The rest of the pipeline takes it as any picture. The plain path at 100% (`show_picture::convert`) is not touched: a picture one pixel wide at 100% can still round to zero there, and nothing has met that.

Test `zoomed_under_a_pixel_it_draws_nothing`, in both modules, with the two cases of The Way (458x60 at 1%, 24x32 at 6%). It was shown red first: both failed on the old `Err`. `just crate-test images` is green.

It does not reach the runtime, so there is no test-game case. What the three logos look like now, never grown, is the draft [`the-way-pictures-that-grow-are-not-drawn`](the-way-pictures-that-grow-are-not-drawn.md).

### 2026-12-10, Hornero: merged and delivered

Merged on the-advocate da493806, ports 9058fa0d, docs cfb8caa. Verified on the merged tree: crate-test images, wally and convert, just test 31, just lint, test game 1659 passed 52 skipped 1 xfailed, ports build and boot 258 (The Way's included), ABL 665 passed 2 skipped. Every game delivered to /shared/builds/, The Way for the first time.

### 2026-12-10, Hornero: done, by taro

taro closed it on 2026-12-10.

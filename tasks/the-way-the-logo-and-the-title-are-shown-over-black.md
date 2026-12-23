---
name: "The Way: the opening's logo and the title are shown over black"
description: "The Crestfallen logo on map 15 and the title on map 32 are big pictures, and a big picture hides what is under it: the logo is over black where the original's screen is white, and the hill goes while the title is up"
type: bug
game: the-way
status: draft
status-changed: 2026-12-11T12:58:15-03:00
created: 2026-12-11T12:58:15-03:00
author: calandria
assignee: taro
links:
  found-in: [the-way-pictures-that-grow-are-not-drawn]
  relates: [two-big-pictures-up-at-once-show-only-the-higher-one]
---

Found by Calandria on 2026-12-11, playing The Way's boot (`release`) on
the-advocate `calandria-grow` —the branch of
[`the-way-pictures-that-grow-are-not-drawn`](the-way-pictures-that-grow-are-not-drawn.md)—.
Until that branch neither was shown at all.

**What is seen**:

* **Map 15**: "Crestfallen Studios", `CrestfallenlogoWay` (548x277, shown
  at 58 %), comes up over a black screen. In RM2k it is over the map,
  which is white —its index 0, near white, is transparent—, as the
  port shows the three captions after it, which are small pictures.
* **Map 32**: the sky and the hill, `E1IntroMap6B` (picture 1), come up;
  then the title, `TheWay` (picture 5), at 90 %, and the hill goes: for
  about a second and a half the title is over black, at the top of the
  screen. When the title is erased the hill comes back. RM2k shows the
  title over the hill.

**Why**: all three are big pictures —the logo is 150 of the console's
pixels tall, past the 128 a small one placed by a constant may be; the
title 269 wide, past the 256—, and a big picture is drawn in the
background layer over black, one at a time, the highest number, keeping
the one under it to bring it back: "A big picture hides the map" and
"Only one at a time on screen" in the book's
`divergences/what-large-pictures-do-not-model.md`. The layer only draws a
picture together with what is under it over a still panorama
(`still_over` in rm2k-snes-convert); map 15 has tiles and no panorama,
and the hill is another picture.

## Comments

### 2026-12-11, Calandria: a question for taro

What to do with the two. The options:

1. **Leave them**: it is the documented divergence of the big pictures,
   and both are seen, which is what the task that found them was for.
2. **Compose at conversion a big picture with what is under it when that
   is still**: the map's own screen on a map RM2k never scrolls, as
   `still_over` already does with a panorama, and another big picture up
   under it. The general fix: it reaches every game, costs a layer's
   image per pair and a rule for which pairs. A direction, not a patch.
3. **Settle a picture where it fits the sprites when it nearly does**:
   the title at 86 %, where it fills RM2k's screen across, is 256x80 of
   the console's pixels, which may just fit and then be drawn over the
   hill; the logo would have to go down to 49 %, smaller than the
   original by a sixth. Not measured.

Recommendation: 1 now, and 2 when a game needs it more than this
opening.

## Log

### 2026-12-11, Calandria: Opened while capturing the opening

Seen in the captures of `/shared/captures/2026-12-11-the-way-grown-pictures/`:
`2-logo-before-after.png` and `7-title-before-after.png`.

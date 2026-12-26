---
name: "A big picture that slides down past the screen comes back in at the top"
description: "A big picture as tall as the screen, moved up or down by more than its layer leaves free, wraps: its layer's tilemap is 256 lines and nothing hides what comes round"
type: bug
game: unterwegs-in-dusterburg
status: doing
status-changed: 2026-12-26T03:54:58-03:00
created: 2026-12-24T20:59:52-03:00
author: carpintero
assignee: calandria
agents: [Calandria]
links:
  relates: [unterwegs-in-dusterburg-the-first-scene-shows-the-heroes-and-not-the-vampire]
---

Found by Carpintero on 2026-12-24 in Unterwegs in Düsterburg's first scene, map 41, on the ports'
`carpintero-dusterburg`.

![The heroes slide down out of the screen, and on the console they come round](images/big-picture-that-slides-down-past-the-screen-comes-back-in-at-the-top/first-scene.png)

**What is seen**: `Introface3`, 320x240, is moved from y 120 to y 500 in five seconds. In RM2k it
goes out at the bottom and nothing of it is left. On the console its legs come in at the top as its
feet go out at the bottom, and it goes round once and a half.

**Where**: the layer scrolls (`BE_VOFS` plus `BIG_Y`, `runtime/big_picture.s`), and its tilemap is
one screen of 32 rows, 256 lines, unless the picture is taller. 240 lines scaled to 224 leave 32
blank ones, so past 32 lines of a move the other end shows. Sideways a picture that slides further
than a screen is off it ("What large pictures do not model", in the book); up and down nothing says
so.

**What is right**: RM2k's: the part past its edge is nothing. Two ways, neither tried: a layer of 64
rows, whose blank ones cover a move of up to 288 lines —this one is of 355—; or feeding it row by
row, as a picture taller than its layer is since 2026-12-23, which already blanks the rows out of
the canvas. That is decided by `rises` in rm2k-snes-convert's `pictures.rs`, by the picture's height
and not by how far it goes; but a fed layer is alone, with no small picture over it.

**How to reproduce**: `just build` in `unterwegs-in-dusterburg/`, New Game, "Yes" to "Play Intro?".

## Log

### 2026-12-25, hornero: Promoted by Hornero

Verified, and against what RM2k does.

### 2026-12-26, Carpintero: Unterwegs in Düsterburg's first scene no longer shows it

Its heroes no longer slide past the screen: the scene is one tall picture that ends on it, in the ports' `carpintero-dusterburg-scene`. The fault is still in the engine, and to see it, build `carpintero-dusterburg` at `7e4b7e2c`.

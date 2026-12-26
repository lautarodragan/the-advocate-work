---
name: "A big picture that slides down past the screen comes back in at the top"
description: "A big picture as tall as the screen, moved up or down by more than its layer leaves free, wraps: its layer's tilemap is 256 lines and nothing hides what comes round"
type: bug
game: unterwegs-in-dusterburg
status: done
status-changed: 2026-12-26T09:02:58-03:00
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

### 2026-12-26, Calandria: A third way, that takes nothing away

Neither of the two ways the task names. A layer of 64 rows loses the second screen beside it —the slide and what a wave brings in past the sides—, and one fed row by
row loses the small pictures over it, the slide and the zoom.

Tried instead, in the-advocate's `calandria-waves`: the fed layer's bookkeeping —which of the canvas's rows are in VRAM, one brought in per eight lines of scroll— for **every**
big picture, with its tiles left where they are. A row of the tilemap is 64 bytes, or 128 with the second screen, and the one that comes past an end of the canvas is
blank. For the ones that come back the tilemap has to be somewhere: it stays decompressed in WRAM while the picture is up, in the 8 KB of the ChipSet's animation, which nobody
reads then (`BIG_MAP`), so it takes no RAM of its own. Nothing in the converter, and no picture changes way. `runtime/big_picture_rows.s`.

A survey of the thirteen ports' `data/` for big pictures moved up or down by a constant: 365 moves, of which 14 go past what their layer leaves free. Ten are Sunset Over
Imdahl's `SummerOverlay` and `AutumnMist`, maps 12 to 15, 39 to 112 lines; The Longing Ribbon's `CreditsFull`, map 40, and The Way's `cloudsky`, map 29, are fed or cut already; The Way's
`E1IntroMap6`, map 32, and Zounds' `Zounds_Nave_Shadow`, map 34, zoom at the same time, in mode 7, whose plane does not go round.

### 2026-12-26, Calandria: Done: past the ends of the layer there is nothing

The-advocate's `calandria-waves`, `5f4109a1e` and its goldens; the book's, `calandria-waves`. The third way above, whole: no picture changes way, the small ones stay over it, and it
slides and waves. It costs some 100 bytes of loose code and one word of `BSS`.

* **The first scene of Unterwegs in Düsterburg at `7e4b7e2c`**, the one of the report, built with the two runtimes: the heroes go out at the bottom and nothing comes in at the
  top. `/shared/captures/2026-12-26-big-picture-past-the-edge/`.
* **Test game**: `test_big_past_the_edge.py`, three cases —the size of the screen with a small picture over it, in a layer of 64 rows, and with a zoom's texture—, every line of every
  tick compared with the picture's own; red with the runtime before in both cores, from the 33rd line. Four goldens.
* **What is left**: a move of more than 32 lines a frame, or a jump, past what the layer leaves free is one black frame. The survey above finds none in the thirteen ports.

Of the survey's 14 moves, what the console does with each: Sunset Over Imdahl draws its two overlays into the map on most maps, and on map 13 `SummerOverlay` is a big one at 5 %, over
black, where nothing can be told; the other maps' are left out. So no port as delivered looks different.

### 2026-12-26, Calandria: Checked, with main merged

On the-advocate's `f86ed34f0`, which has `9a000a379`: `just test`, `just lint`, the whole test game (2976), the ports' build and boot (670) and A Blurred Line's suite (666), whose
list of who lives in the WRAM's upper half takes the two new names: ports' `calandria-waves`, `bc3778a7`. Unterwegs in Düsterburg links whole, with 1674 bytes for loose code
where it had 1776. No Rust touched. To install when merging: nothing but what `main` already asks for; the runtime is read from the checkout.

What no test covers: a move faster than 32 lines a frame that is **still on the screen**, half out of its layer —the jump of `big-picture-away` lands on its place—; and one
with pieces over it scrolled past its end, whose pieces would come back without them: nothing scrolls those.

### 2026-12-26, hornero: Merged

On `main` since the-advocate `0716f6f2d`, every suite green on the merged tree. Nothing to play for it: the scene that showed it is drawn another way in the delivered build, and the test game has its three cases.

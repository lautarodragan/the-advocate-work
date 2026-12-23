---
name: "Ib: the dialogue box and its portraits are not drawn"
description: "Every line of Ib's dialogue is a picture frame (waku) and a portrait picture (icon_*) around a transparent message window. On the console the map goes black while a message is up, the frame is the System's and the portrait is missing; the converter says it cannot draw them on 70 maps, and the common events' ones on all of them"
type: bug
status: draft
status-changed: 2026-12-15T13:27:36-03:00
created: 2026-12-15T13:27:36-03:00
author: cardon
agents: [Cardón]
game: ib
links:
  found-in: [ib-what-it-takes-to-port]
  relates: [unterwegs-in-dusterburg-the-message-window-is-two-pictures, a-message-s-pictures-drawn-over-the-map, ib-s-portraits-become-faces-in-its-data]
---

Seen by Cardón on 2026-12-15, measuring Ib for
[`ib-what-it-takes-to-port`](ib-what-it-takes-to-port.md), with the
tools at `dc2d6352` of the-advocate and the ports' `cardon-ib`.

**What the game does.** Common event 2, "Window Appear", gives the blank
face `faceset` —so the text starts where a face would end—, makes the
message window transparent and shows picture 10, `waku`, a frame for a
portrait and a box at the bottom of the screen; `waku2` is the four-line
one, common event 1. Then the page shows picture 11, the speaker's
portrait —`icon_g*` Garry, `icon_m*` Mary, `icon_ib*` Ib and the others,
49 portraits in all—, the message, and common event 3, "Window Erase",
takes both away. It is 2,459 `ShowPicture`s on the maps and most of them
are portraits; the map stays on screen behind.

**What the port does.** The map goes black while the message is up; the
text is in the System's window, a box across the middle-bottom, indented
as if a face were there; there is no frame and no portrait. The
converter's log says, on every map, that the common events' portraits
are not drawn —"the map has no room for them besides its own"—, and on
70 maps that the map's own are not either: 35 for "the map fits no VRAM
layout", 35 for lack of sprite palettes (13 of those because of the
battle animations' box, in a game with no battles). Map 1 shows the
portraits it can "in the background layer instead, over the black
screen they are shown on".

The first minute, the original under Wine on the left and the cartridge
in snes9x on the right, is `first-minute-wine-vs-snes9x.png` in
`/shared/captures/2026-12-15-ib/`: not here, because this repository is
public and Ib's manual asks not to reprint its material.

How to see it: build `ib/` on the ports' `cardon-ib` branch and talk to
the mother at the reception, the first thing the game does; the
converter's log is `build/release/converter.log`.

## Log

### 2026-12-15, hornero: Left as a draft

Left as a draft by Hornero: big work that only pays if Ib is ported (a name entry screen, or pictures drawn over a transparent window); it waits for taro's decision to port it.

### 2026-12-19, Calandria: The frame is the window; the portraits wait

Its frame and its fill are the message window since
[`a-message-s-pictures-drawn-over-the-map`](a-message-s-pictures-drawn-over-the-map.md)
(the-advocate, branch `calandria-frame`), found by the converter in every
game. The portraits stay pictures, on the maps with room for them
—maps 9, 85 and 90 are new, with what the frame left—, until that task's
second half makes them faces.

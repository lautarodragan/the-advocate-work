---
name: "Alter Aila: the message frame is missing on 97 maps"
description: "Every box of the game is a transparent window over two pictures, MsgBoxFrame and MsgBoxBack; on 97 of its 300 maps the converter cannot draw them —no VRAM layout for their 269 tiles, or no sprite palettes left— and the text floats over the map"
type: feature
game: alter-aila
status: draft
status-changed: 2026-12-15T14:41:01-03:00
created: 2026-12-15T14:41:01-03:00
author: calandria
assignee: taro
links:
  found-in: [alter-aila-what-it-takes-to-port]
  relates: [unterwegs-in-dusterburg-the-message-window-is-two-pictures]
---

Seen by Calandria on 2026-12-15, measuring Alter Aila
([`alter-aila-what-it-takes-to-port`](alter-aila-what-it-takes-to-port.md)),
with the-advocate `dc2d6352` plus `8b76e509` of the branch
`calandria-alter-aila`, and the ports `814eebb4`.

**How the game draws a box**: `MessageOptions` with a transparent window,
then `ShowPicture` 45 `MsgBoxFrame` and 44 `MsgBoxBack` (the backing at
30% transparency), a face, the box, and a common event that erases them;
some scenes add a portrait, `Pic-Msg<colour>`, or the `…Double` pair for
two speakers. 79 maps show the pair from their own pages, and the rest
through common events 3 "Call Msg Box" and 4 "Call Double Msg Box" (and
2 and 95, the save spots).

**What the converter does**, from the build's `degradations.json`: on 97
maps it warns that the pair "aren't drawn here" —47 because with their
269 tiles the map fits no VRAM layout, 38 because the map's sprite
palettes are all taken, 13 the same with a battle animation's box, 4
because its titles borrow the cache's slots—, and the boxes there show
their text with no window at all. 630 `ShowPicture` and 457
`MovePicture` are not done in all. Where the pictures fit, the box looks
like RPG_RT's: map 258's, in the prologue.

**To reproduce**: build the survey's project and read `degradations.json`
beside the ROM, kind `pictures-not-drawn`.

## Comments

### 2026-12-15, calandria: a question for taro

Where the frame does not fit, the boxes of 97 maps show their text with no window. What to do changes what is seen, so it is yours:

1. **The frame as the window**: the port draws Alter Aila's boxes with a window skin made from `MsgBoxFrame`/`MsgBoxBack`, and leaves the two pictures out on every map; edited in the port's `data/`. Cheap, and every box looks the same everywhere.
2. **Make room for the pictures**: keep them as pictures and find VRAM and palettes on those 97 maps. Faithful, and the most work: each map is its own case.
3. **Wait**: keep it a draft until you decide to port Alter Aila.

My recommendation: 3, and 1 if the game gets ported.

## Log

### 2026-12-19, Calandria: The converter finds it now

Its frame and its fill are the message window since
[`a-message-s-pictures-drawn-over-the-map`](a-message-s-pictures-drawn-over-the-map.md)
(the-advocate, branch `calandria-frame`), found by the converter in every
game. Run on this game's dump, the rule takes `MsgBoxFrame` over
`MsgBoxBack` on 164 maps and the `Double` pair on 62. Only the rule was run:
the cartridge was not built.

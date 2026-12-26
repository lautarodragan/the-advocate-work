---
name: "Fifty characters on one screen go at half speed"
description: "Unterwegs in Düsterburg's map 348, a room of one screen with some fifty characters drawn, takes 1.4 frames a tick, over half of it to build the OAM"
type: optimization
game: unterwegs-in-dusterburg
status: draft
status-changed: 2026-12-26T01:13:22-03:00
created: 2026-12-26T01:13:22-03:00
author: calandria
---

Found by Calandria on 2026-12-26 in [`unterwegs-in-dusterburg-map-2-runs-at-half-speed`](unterwegs-in-dusterburg-map-2-runs-at-half-speed.md), measuring
the game's maps with the most walkers: `just profile unterwegs-in-dusterburg 348:9:14`, the-advocate's branch `calandria-half-speed`.

Map 348 is 20x15 with 114 events, and some fifty of them are characters on screen at once. A tick's work was 1.57 frames, and 1.38 with that branch's cuts; at 2.0 frames a tick before and after. The OAM is most of it:
fifty-five rows placed, each asking the sprite cache for its slot.

What would bring it under a frame was not found: it takes a third less, and no single routine has it. Rows that did not move, on a screen that did not either, are built again on every tick; keeping last tick's objects for them is the
one idea with that much in it, and it is a change to how the OAM is built.

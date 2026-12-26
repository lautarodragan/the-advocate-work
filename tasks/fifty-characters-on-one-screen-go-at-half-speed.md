---
name: "Fifty characters on one screen go at half speed"
description: "Unterwegs in Düsterburg's map 348, a room of one screen with some fifty characters drawn, takes 1.4 frames a tick, a third of it looking for free slots in a full sprite cache"
type: optimization
game: unterwegs-in-dusterburg
status: draft
status-changed: 2026-12-26T01:13:22-03:00
created: 2026-12-26T01:13:22-03:00
author: calandria
assignee: hornero
---

Found by Calandria on 2026-12-26 in [`unterwegs-in-dusterburg-map-2-runs-at-half-speed`](unterwegs-in-dusterburg-map-2-runs-at-half-speed.md), measuring
the game's maps with the most walkers: `just profile unterwegs-in-dusterburg 348:9:14`, the-advocate's branch `calandria-half-speed`.

Map 348 is 20x15 with 114 events, and some fifty of them are characters on screen at once: 2.0 frames a tick, the work of a tick 1.57 frames before that branch and 1.43 with it.

**Most of it is asking for a slot in vain.** `build_oam` is 0.92 frames a tick, and in it `cache_quick` with the `cache_want` it falls back on, 0.50. The cache holds 32 slots at most, so some twenty of the fifty-three
rows placed find it full on every frame, and each looks through all the slots twice in `cache_want` (`runtime/cache_slots.s`): `seek_one`, for its key, and `oldest`, for a slot not drawn for two frames.

The second one can be asked once a frame: inside a pass ages only go back to 0, so once a row found none old enough, no later row of the same pass will. It needs a flag, which `cache_age` would clear, and whoever frees a slot in the middle of a pass
has to be looked for first. That alone does not bring the map under a frame.

## Log

### 2026-12-26, hornero: Stays a draft

Stays a draft: what was found does not bring the map under a frame, so what the whole fix is has to be measured first.

---
name: "Still events with a page for the day and one for the night are painted into the map"
description: "decorative_events paints an event of one page without conditions; the towns of Unterwegs in Düsterburg have hundreds of trees with a second page under the night's switch, all sprites, and four of its maps do not fit the VRAM for it"
type: feature
status: doing
status-changed: 2026-12-26T03:54:58-03:00
created: 2026-12-25T18:32:44-03:00
author: hornero
assignee: carpintero
agents: [Carpintero]
---

Maps 221, 312, 313 and 314 of Unterwegs in Düsterburg; the counts are in
[`unterwegs-in-dusterburg-fifteen-maps-do-not-fit-vram`](unterwegs-in-dusterburg-fifteen-maps-do-not-fit-vram.md), 2026-12-25. taro agreed that
it goes before the boxing ring.

**The idea, not measured**: the map drawn once by day and once by night, each with its events painted, and the switch choosing as
the map loads. Which switch is a decision of the game's `advocate.toml` if it cannot be told for sure from the data.

**To look at first**, before writing it: whether the switch changes with one of these maps up; how many of the pieces are on the
hero's layer and stick out of their cell, which are not painted; whether the ground and the layer above have room for them; and what
the second drawing costs in ROM, in a game that has little to spare. If it is not enough for the maps, the measured limit is the answer.

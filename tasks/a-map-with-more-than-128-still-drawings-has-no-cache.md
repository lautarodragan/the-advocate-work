---
name: "A map whose still events show more than 128 drawings has no slot cache"
description: "The cache names a still drawing in seven bits, so a map with more, however few are in view, is left out for its sprites: 312 of Unterwegs in Düsterburg has 135, 298 has 338"
type: feature
status: draft
status-changed: 2026-12-25T21:34:44-03:00
created: 2026-12-25T21:34:44-03:00
author: mulita
---

Found by Mulita on 2026-12-25, from the report of the maps left out
([`a-map-left-out-says-what-asks-for-its-room`](a-map-left-out-says-what-asks-for-its-room.md)), at the-advocate `959985b11`.

**What happens.** The cache of slots gives one only to what is in view, and is what makes a crowded map fit. `STILLS_MAX` in
`rm2k-snes/wally/src/sprites/cache.rs` is 128: the console keeps what a slot holds in a byte, a still drawing below 128 and an event's own slot as 128 plus
the event. Past it, `convert_unsaid` in `map.rs` makes no cache, and the map is weighed with a slot for each drawing.

**What it costs.** Unterwegs in Düsterburg, with nothing else in the way of trying it:

| map | still drawings, at the fewest | sprite tiles with a slot each, at the least |
|---|--:|--:|
| 312, a town | 135 | 1298, of 512 |
| 298, the ring | 338 | 5560, of 512 |

312 is seven drawings over: its trees have a page by day and one by night, and each is a drawing. The six maps of
[`unterwegs-in-dusterburg-fifteen-maps-do-not-fit-vram`](unterwegs-in-dusterburg-fifteen-maps-do-not-fit-vram.md) like it were not looked at one by one.

**Not worked out**: whether 312 fits with a cache, and how many of its events would wait for a slot. Two ways to have more names, neither measured: a
second byte for the ones past 128, which costs RAM and cycles in `runtime/cache_slots.s`; or not to count the drawings that no two moments
have at once, as a tree's by day and by night, which the converter would have to know.
[`one-common-event-nobody-calls-turns-baked-events-off`](one-common-event-nobody-calls-turns-baked-events-off.md) may take enough of them out first.

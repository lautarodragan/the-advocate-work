---
name: "A map with much above the hero gives up its panorama though a layout holds both"
description: "In mode 1 the first layout its ground fits in is the only one tried, whatever goes above the hero; four maps of Unterwegs in Düsterburg go black for it"
type: bug
game: unterwegs-in-dusterburg
status: draft
status-changed: 2026-12-26T20:12:14-03:00
created: 2026-12-26T20:12:14-03:00
author: carpintero
---

Found by Carpintero on 2026-12-26, the-advocate `10c9d955b`, in `convert_ways` of Wally's `layers.rs`: a panorama in mode 1 takes the first layout that holds the ground's tiles, which has 128 for what goes above the hero. With more there, the map does not fit and goes without its panorama, black, though `LAYOUT_PANORAMA_MODE1_ABOVE` has 256.

Tried: taking the first that holds both. Maps 2, 122, 231 and 362 get their panorama back, and pay for it with the ground, which that layout gives 384 tiles: 233, 151, 401 and 346 of them fused into others, where 0, 0, 17 and 0 were; 2 and 122 also lose their battle animations. Not looked at on the screen, and taken back.

**What is missing**: to weigh the two, the panorama that is not seen against the ground that is fused, in one measure. `waits.rs` has one, how far each pixel is from its colour.

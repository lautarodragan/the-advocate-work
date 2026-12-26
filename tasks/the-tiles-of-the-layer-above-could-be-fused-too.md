---
name: "The tiles of the layer above could be fused too"
description: "A map with more than 256 tiles above the hero has no VRAM layout, whatever its ground and its sprites: Unterwegs in Düsterburg's 216 has 302, and stays out though its ground is fused"
type: feature
game: unterwegs-in-dusterburg
status: draft
status-changed: 2026-12-25T20:23:23-03:00
created: 2026-12-25T20:23:23-03:00
author: carpintero
assignee: taro
links:
  found-in: [unterwegs-in-dusterburg-a-map-past-1024-background-tiles-stops-the-build]
---

Map 216, zeitreise, 55x60. Its ground, 1,081 tiles, passes the 1,024 a tilemap entry names and is fused since the-advocate `carpintero-fuse`; it is still left out:

    map 216: it spends 965 background tiles, 896 sprite tiles and 302 upper tiles

**The layer above is 46 over**: 256 is the most any layout holds, and only "+above" does, with 384 of ground and 384 of sprites. The 302 are the map's own: the same with `baked_events`, `decorative_events` and `unreachable_above_below` off. With no layout for them no cache of sprite slots is worked out, so whether its characters fit in 384 is not known: one slot each, they ask for 896.

Past 256 above are also 178 (280), 205 (270), 220 (268) and 221 (319), which are over on something else as well.

Nothing fuses the layer above today: `fuse_lower` in Wally's `background/fuse.rs` is the ground's. Its tiles are 4 bits with holes: two that differ in their edge are a different silhouette over the hero.

To reproduce: the ports' `carpintero-dusterburg`, 216 out of `excluded`, `just build`.

## Comments

### 2026-12-25, Carpintero: a question for taro

Map 216 is out because it has 302 tiles above the hero and the most there is room for is 256.

1. **Measure it**: fuse the 46 most alike, see whether its characters fit then, and leave the captures if they do.
2. **Leave it out**: a door to it goes on showing the box that says it is missing.

Recommendation: **Measure it**, after the trees with a day and a night page, which may take tiles off the same maps.

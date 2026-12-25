---
name: "A fused map could keep its panorama by fusing further"
description: "Unterwegs in Düsterburg's 200, and five more of its maps, show black where the original shows the panorama: the ground is fused only to what the roomiest layout leaves, and none of the ones with a panorama is that roomy"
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

Seen on map 200, Klipping, in with its ground fused since the-advocate `carpintero-fuse`: the sea to the left of the cliff, 6 % of the map, is black.

![The original and the console, at the cliff](images/a-fused-map-could-keep-its-panorama-by-fusing-further/sea.png)

The ways that show a panorama are tried before the ground is fused; over what their layouts hold, the map goes black, and then it is fused to what the layouts *without* a panorama leave: 542 tiles here. With one, what there is, read in `vram.rs` and not tried: in mode 3 flattened, 448 at 8 bits, with 256 sprite tiles, and what is above the hero drawn into the ground too; in mode 1, 512 at 4 bits, the panorama at 2. Fusing it first to 740 instead of 960 changes nothing: it is still over.

In that game, black too are maps 2, 79, 122, 231 and 321, by `its panorama goes black` in the converter's log; The Frozen World has three. How they would look fused further was not measured.

To reproduce: the ports' `carpintero-dusterburg`, `just build`, and a jump to map 200, cell 10, 12.

## Comments

### 2026-12-25, Carpintero: a question for taro

A map whose ground is already fused shows black where the original shows its panorama. More of the ground fused, it might show it.

1. **Try it on 200**: convert it both ways and leave the captures side by side, the sea with a plainer town or the town with a black sea; you choose looking at them.
2. **Black stays**: the ground is what is walked on, and the panorama a corner.

Recommendation: **Try it on 200**. It is six maps in this game, and nobody has seen what the sea costs.

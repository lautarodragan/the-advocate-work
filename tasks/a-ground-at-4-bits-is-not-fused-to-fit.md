---
name: "A ground at 4 bits is not fused to fit"
description: "A map that fuses hundreds of its ground's tiles at 8 bits, and at 4 passes the layout by fewer, stays at 8: Unterwegs in Düsterburg's map 178 fuses 596 of 961, and at 4 bits would have to lose some 150 to 200"
type: feature
game: unterwegs-in-dusterburg
status: queued
status-changed: 2026-12-26T05:56:14-03:00
created: 2026-12-26T05:56:14-03:00
author: hornero
assignee: mulita
---

Seen by Hornero on 2026-12-26 on Unterwegs in Düsterburg's map 178, with its layer above brought down to 254 tiles. At 8 bits the one layout with 256 above leaves 365 to its ground, and 596 of its tiles are fused into others: a tower's roof ends in
steps instead of a point. The build says `with its ground at 4 bits it fits no VRAM layout either`, and in `four_bits` (Wally's `map.rs`) nothing is fused at that depth: the
layouts in mode 1 with 256 above hold 768 and 704 tiles of ground, and the map has some 920. **Read in the code and the reports, not tried.**

**What is asked**: that a ground at 4 bits that does not fit be fused to what its layouts leave, as at 8, and compete as a ground at 4 bits does today: by itself if the map fits no other way, and when it fits by fusing at 8, listed in `[graphics] four_bit_ground`,
with both distances in the log.

**Who else would gain**: 200, Klipping, which fuses 485; the maps the log says "fits no VRAM layout either"; and 312 not, for a map that swaps its ChipSet has no 4 bits.

Waits for `the-layer-above-keeps-one-palette-and-loses-its-hues`, which is in the same code and moves the colours of what is compared.

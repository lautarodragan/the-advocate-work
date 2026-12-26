---
name: "A layer above that fills its layout gets no rows"
description: "The ground's colours go in rows for the layer above only while its tiles fit where they fitted, and with more hues two tiles that were one are two: a map with none to spare gets fewer rows, or none"
type: feature
game: unterwegs-in-dusterburg
status: draft
status-changed: 2026-12-26T13:01:03-03:00
created: 2026-12-26T13:01:03-03:00
author: mulita
---

Found by Mulita on 2026-12-26, in [`the-layer-above-keeps-one-palette-and-loses-its-hues`](the-layer-above-keeps-one-palette-and-loses-its-hues.md), the-advocate `7f0053137` on its branch, ports `6cdaca1c`.

`arrange`, in Wally's `background/rows.rs`, tries every row of the ground's and then one fewer each time, and takes the first whose tiles fit every layout they fitted. In Unterwegs in Düsterburg's towns, whose
layer above is full of painted trees:

* **310 by night** has 128 tiles, all its layout holds, and gets none: not even its own palette chosen again fits.
* **312 by day** has 253 of 256 and draws with one row alone: from 143.1 to 41.3 of the game's drawing, where its night, 251 of 256, gets five and goes from 42.7 to 3.2.

Over the thirteen ports and these towns, 310 by night is the only one left with none for its tiles. Whether another took fewer rows than it could the log does not say; the ones within three tiles of their
layout's end are The Frozen World's 50, Vampires Dawn's 120, and here 200, 310 and 311 by day and 311 and 312 by night.

**What could be done**: with all the rows, draw the few tiles past the room with the one most like each, as the ground's are fused (`adeleine::merge_least_visible_tiles`), if the whole is still nearer than with
fewer rows. Which tile to draw as another is seen, so it is measured and looked at.

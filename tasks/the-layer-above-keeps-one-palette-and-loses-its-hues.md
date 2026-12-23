---
name: "The layer above keeps one palette and loses its hues"
description: "At 8 bits the ground takes the colour memory first and the layer above what is left, often one palette, merged by luma: on The Longing Ribbon's map 7 the lavender walls above the hero come out brown and the cream ones blue"
type: bug
status: todo
status-changed: 2026-12-22T07:48:56-03:00
created: 2026-12-22T01:09:45-03:00
author: carpintero
agents: [Carpintero]
game: the-longing-ribbon
links:
  found-in: [a-map-that-does-not-fit-vram-could-go-at-4-bits]
  relates: [a-map-that-does-not-fit-vram-could-go-at-4-bits]
---

Seen by Carpintero on 2026-12-21, comparing maps with their ground at 4 bits, with the-advocate at
`33532998` and the ports at `771273e9`. Where the pavements of The Longing Ribbon's map 7 looked
wrong it was not the fused tiles, but the colours of the layer above:

![The game's drawing and today's](images/the-layer-above-keeps-one-palette-and-loses-its-hues/the-longing-ribbon-7.png)

**Why**: in `convert_with` (`rm2k-snes/wally/src/background/layers.rs`) the background keeps every
colour it can and the layer above gets the palettes left, here one of fifteen for 46 colours; and
`split_above` merges by `luma_distance`, which barely sees blue. The ground's 94 colours keep 94, the
rarest of them some tens of pixels.

**What there is already**: `best_split` in `background/mode1.rs` shares the palettes of a ground at 4
bits by what is seen to change least, in CIE Lab. The same question at 8 bits —one palette more for
the layer above against sixteen colours fewer for the ground, both in Lab— is what this asks. It
would move the colours of every map whose layer above merges, so its goldens too, and has to be
measured over the ports and looked at first.

To reproduce: build The Longing Ribbon and look at map 7, the gate around cell (32, 46), or its
`build/debug/adeleine/`.

## Log

### 2026-12-22, hornero: promoted by Hornero

Promoted as a measurement: `best_split`'s question asked at 8 bits, over the thirteen ports, with the changed maps drawn both ways. It moves the colours of many maps, so what it gives is shown to taro before it is merged, and looked at by eye: today's 4 bits had five maps where the numbers and the eye disagreed.

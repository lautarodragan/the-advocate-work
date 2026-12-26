---
name: "A map with bare messages keeps the layer above in its own palettes"
description: "The ground's colours are not put in rows for the layer above on a map whose messages without a background go over it: some of those maps lose the text's place there anyway, and could have the colours"
type: feature
status: draft
status-changed: 2026-12-26T06:25:56-03:00
created: 2026-12-26T06:25:56-03:00
author: mulita
---

Found by Mulita on 2026-12-26, in [`the-layer-above-keeps-one-palette-and-loses-its-hues`](the-layer-above-keeps-one-palette-and-loses-its-hues.md).

In mode 3 the ground's colours are put in rows of colour memory that suit the layer above. **Not on a map that shows messages without their background whose letters go over that layer**
—`layer_under_letters` in Wally's request—: there the text's colours have to be at fixed entries of the palette each cell with letters is drawn with, and a row of the ground's has no room for them.

By the ports' builds of 2026-12-25 those are 26 maps whose layer above loses colours: 9 in A Blurred Line, 14 in The Frozen World and 3 in The Book of Three. **Only 11 of them get the text over the
layer** —4 and 7—: on the other 15 `bake` in rm2k-snes-mapdata's `layer_text.rs` finds no room for the text and no near colours to merge, and the letters go over nothing either way. Those 15 could
have the rows with nothing lost.

Wally does not know which is which: what the text takes is known once the screens are drawn, after the maps. Two ways: the converter asks the window's entries first and tells Wally, with the
question `bake` asks moved to where both can ask it; or such a map is asked of Wally twice.

And a third, for the 11: letters over a cell drawn with a row, over nothing in that cell alone, as it is today where a map has no room.

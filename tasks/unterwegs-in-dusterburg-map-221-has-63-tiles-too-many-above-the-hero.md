---
name: "Unterwegs in Düsterburg: map 221 has 63 tiles too many above the hero"
description: "Schöppelbrunn is out by day and by night for its layer above, 319 tiles where a layout holds 256; its trees could be painted in the room left once some 24 cells are drawn in the ground"
type: feature
game: unterwegs-in-dusterburg
status: draft
status-changed: 2026-12-26T06:46:27-03:00
created: 2026-12-26T06:46:27-03:00
author: carpintero
---

Found by Carpintero on 2026-12-26, the-advocate `carpintero-day-night`, a cartridge of maps 41 and 221 with `[[maps.by_switch]]` on it: neither side goes in, and whole it does not either.

**What it lacks.** Its own tiles above the hero are 319, by day and by night, before any event is painted, and no layout has room for more than 256: 63 too many. Its ground, 805 tiles at 8 bits, would be fused or go at 4 bits, as
[312's](unterwegs-in-dusterburg-fifteen-maps-do-not-fit-vram.md).

**What would let it in.** The report of the map gives the cells: the first 18 of its edits, 24 cells, save 63 tiles. Twelve of them are the only cell of the map with that tile. If the hero cannot get to them, they can be drawn below him with no
difference seen, as was decided for [`unterwegs-in-dusterburg-map-178-goes-in-with-seven-cells-changed`](unterwegs-in-dusterburg-map-178-goes-in-with-seven-cells-changed.md): an edit of ChipSets 67, by day, and 74, by night. **Not looked at**: which of them he
reaches, and whether other maps use those ChipSets.

It has 126 trees on one page and 139 with one for the night, all of them over the hero or past their cell, so painting them asks for more room above than those 63 tiles.

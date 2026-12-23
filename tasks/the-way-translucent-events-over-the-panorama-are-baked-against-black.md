---
name: "The Way: translucent events over the panorama are baked against black"
description: "On The Way's mode-3 panorama maps, a translucent event whose cell shows the panorama is blended against black, not against the panorama: the lower layer Wally bakes against is drawn without it"
type: bug
game: the-way
status: todo
status-changed: 2026-12-13T02:00:21-03:00
created: 2026-12-13T01:59:30-03:00
author: aguara
assignee: hornero
links:
  found-in: [translucent-events-that-move-are-baked-opaque]
---

Found by Aguará on 2026-12-13, measuring
[`translucent-events-that-move-are-baked-opaque`](translucent-events-that-move-are-baked-opaque.md)
on the-advocate `a6656ba8` and the ports `d02e28a2`, from the Wally answers
the 2026-12-12 `release` builds left in the conversion cache. **Not seen
on screen**: shown from the palettes.

**What happens**: a translucent page's graphic is baked against "the lower
layer of the map it stands in" (`lower_layer` in
`rm2k-snes/wally/src/sheets.rs`), which asks `draw` for a
`LayersRequest::default()` —no panorama—. Where the map's lower tile is
transparent and the panorama shows through it, the lower layer is
transparent, and `translucent` in `rm2k/rm2k-render/src/charset.rs`
blends with its `[0, 0, 0, 0]`: the event comes out at 160/255 of its own
colours, darkened, instead of over the panorama.

**How it shows**: on The Way's map 37 (E1Map7, panorama in mode 3), the
baked graphics of events 3, 41 and 45 —`WayAnimScenery` 0 and 4 at (4, 3)
and (5, 10), `WayAnimatedObjects` 1 at (22, 2), all on tile 5143, wholly
transparent— have in their palettes every colour of their CharSet blended
with black (1/1, 6/6 and 10/10 of them); the same on maps 36, 38 and 45.
The check is a throwaway script: each CharSet's colours ×160/255 at 15
bits, against the palette the answer gives the event.

**Where**: The Way's panorama maps with translucent events over panorama
cells: 7, 13, 16, 17, 20, 31, 36, 37, 38, 40 and 45 —about 140 pages,
most of them `WayAnimScenery`—. Their panoramas are the map's own size and
do not loop, so they stand still against the map, and a blend baked
against them would be exact. Sunset over Imdahl's and Desert Nightmare's
maps, whose panorama goes painted, do not show it: their palettes do not
match the blend with black. Not checked: Vampires Dawn's maps 27 and 242
and ABL's 95, whose panoramas move against the map, where no bake is
exact.

**The fix that seems right**: bake against the lower layer with the
panorama under it, as the console shows it, when the panorama stands still
against the map; towards RM2k, nothing to choose.

## Log

### 2026-12-13, Hornero: promoted to todo

The blend against black is read off the palettes on maps 36, 37, 38 and 45, with its line in sheets.rs (lower_layer draws the map without its panorama); baking against the panorama, still against the map there, goes toward RM2k with nothing to choose.

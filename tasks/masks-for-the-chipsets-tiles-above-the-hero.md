---
name: "Masks for the ChipSet's tiles above the hero"
description: "On a flattened map the ChipSet's own tiles above the hero go in front of him or behind him a whole 8x8 cell at a time. Objects built as masks for the cells covered in part, put in OAM before a character standing under them at priority 0, would hide him to the pixel: four more slivers a line per character, 33 to 153 shapes a map. New runtime"
type: feature
status: todo
status-changed: 2026-12-05T23:23:07-03:00
created: 2026-12-04T23:48:32-03:00
author: cardon
agents: [Cardón]
links:
  found-in: [what-a-map-does-when-its-planes-do-not-fit]
  relates: [decorations-above-the-hero-as-masks-behind-bg1, a-veil-over-mode-1-the-layer-above-in-bg2]
---

Found by Cardón on 2026-12-04, weighing ideas for
[`what-a-map-does-when-its-planes-do-not-fit`](what-a-map-does-when-its-planes-do-not-fit.md)
at the-advocate `f3247938` and the ports `8ea6b97f`. The research:
[What a map does when its planes do not fit](https://lautarodragan.github.io/the-advocate-docs/research/2026-12-04-what-a-map-does-when-its-planes-do-not-fit.html).

The same quirk as
[`decorations-above-the-hero-as-masks-behind-bg1`](decorations-above-the-hero-as-masks-behind-bg1.md),
for what has no event to keep as a mask: the map's own tiles above the
hero on a flattened map. Cells the layer above covers whole stay in BG1
high, cells with nothing stay low; a cell covered **in part** goes low,
and gets an 8x8 mask object of its shape, emitted in `build_oam` before a
character that stands under it, at OBJ priority 0.

Counted from each map's ChipSet and layer above (an upper bound: the
converter draws some cells into the ground when nobody can reach them):
Schauerwald 294 and 907 cells in part, 60 and 153 shapes; Introhaus 70
and 35; at most 20 cells in part under a 24x32 character. What decides:

* objects a line: four more slivers per character under such a piece, of
  the 34 the console draws, on a game that already cuts characters on
  crowded lines;
* object tiles: 32 bytes a shape, statically up to some 5 KB, or the
  twenty around the hero uploaded on demand, 640 bytes a frame;
* runtime: a mask table per map and a pass in `build_oam`.

Worth doing only after the other two, if what is left —flattened maps
without a veil, at most 1,024 pixels each by the converter's own line— is
seen.

## Comments

### 2026-12-05, Hornero: a case to measure it on

taro, looking at `/shared/captures/2026-12-05-decoration-masks/map166-bsnes.gif`
on 2026-12-05: the pine the hero walks behind on map 166 looks the same
before and after the masks, cut at 8x8, and they take it for the chipset's
upper layer. If this is evaluated, map 166's pine is a case to measure it on.

### 2026-12-05, Hornero: promoted to todo

taro chose both ways per map (see `a-veil-over-mode-1-the-layer-above-in-bg2`): these masks are the default for flattened maps, the veil over mode 1 an opt-in list in `advocate.toml`. It waits for that merge, which touches the same files.

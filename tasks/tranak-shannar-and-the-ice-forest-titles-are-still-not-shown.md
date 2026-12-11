---
name: "Tranak's, Shannar's and the ice forest's titles are still not shown"
description: "After the titles went in alone and borrowed the cache's slots, three of Vampires Dawn's titles still stay out: Tranak's tiles land past BG2's reach, Shannar and the ice forest have no background palette left for a band"
type: bug
game: vampires-dawn
status: draft
assignee: taro
author: calandria
agents: [Calandria]
links:
  found-in: [a-title-the-vram-cannot-hold-is-not-drawn]
---

Found by Calandria on 2026-12-09, doing
[`a-title-the-vram-cannot-hold-is-not-drawn`](a-title-the-vram-cannot-hold-is-not-drawn.md)
(the-advocate's `calandria-titles`). Its (a) and (b) rescued Klennar's
title, maps 6 and 239, and the earth shrine's, map 321. Three stay out,
each for a reason of its own, which `build/release/converter.log` of
Vampires Dawn says on the map's line "aren't drawn here":

- **Tranak, map 126**: its title alone fits the sprite bank, 110 tiles
  from tile 192, but the map is in a "+above" layout, whose BG2 reaches
  only the bank's first 256 tiles, and a band's cells are BG2's. Wally
  does not take that fit (`bands_reached` in `rm2k-snes/wally/src/map.rs`).
  The map has no slot cache, so nothing can be lent either.
- **Shannar, map 150, and the ice forest, map 399**: the title fits in
  the cache's lent slots, but the band needs a background palette of its
  own, and none is left: the map's cells use palettes 2 to 6, the layer
  above's starts at 7, and with shades in BG3 palettes 0 and 1 are BG3's
  in mode 1 (`band_palette` in `rm2k-snes/convert/src/pictures.rs`). A
  first try that took palette 6 by the colour count drew the ice forest's
  trunks red; that count is fixed in the same branch.

What is seen: the hero arrives in Tranak, Shannar or the ice forest and no
title fades in; the rest of the arrival is RM2k's.

## Comments

### 2026-12-09, Calandria: a question for taro

What to do with the three that are still out. Options:

- **(a) Tranak: the titles first in the sprite bank.** Wally places the
  pictures after the characters; placed before them, the 110 tiles would
  fall in BG2's reach. A converter change, nothing to see but the title.
  Only Tranak needs it.
- **(b) Shannar and the ice forest: a background palette kept for the
  title.** Adeleine would group the map's colours into one palette
  fewer, so the title has the last one. The map's colours merge more:
  the ground looks a little worse, always, for a title shown four seconds.
- **(c) The title's colours in a palette the map already has**: its reds
  drawn with the nearest of the map's colours. No cost to the map, but
  the title changes colour, likely badly in the ice forest's whites and
  blues.
- **(d) Your (g)**: the name in a custom font, in a small window at the
  top. Costs no palette of the map's, loses the art.
- **(e) Leave them out.**

Recommendation: (a) for Tranak, which costs nothing seen. For Shannar and
the ice forest, (b) only if a capture of the map with one palette fewer
looks fine to you; if not, (d).

### 2026-12-11, taro: a comment

> What does (a) do, exactly? I didn't understand the description.

## Log

### 2026-12-09, Calandria: opened

Split from the titles' task after its fix: what it measured and why each
stays out is above.

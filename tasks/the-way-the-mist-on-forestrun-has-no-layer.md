---
name: "The Way: the mist on ForestRun has no layer left"
description: "Map 3 lays cloudsky over its forest at 260-290 %, 70 % transparent; the forest and its sky take mode 1's three layers, and flattened the trees put 3,453 pixels on the wrong side of the hero, so the mist is left out"
type: bug
game: the-way
status: draft
status-changed: 2026-12-11T18:29:01-03:00
created: 2026-12-11T18:29:01-03:00
author: calandria
assignee: taro
links:
  found-in: [the-way-the-mist-pictures-are-not-drawn]
---

Found by Calandria on 2026-12-11, measuring The Way's `release` on
the-advocate `calandria-mist` —the branch of
[`the-way-the-mist-pictures-are-not-drawn`](the-way-the-mist-pictures-are-not-drawn.md)—
and the ports `d2ecef47`.

**What is seen**: on ForestRun (map 3), a dream forest under a sky, the
original lays a mist over the whole screen, 30 % opaque, breathing between
260 % and 290 % every three seconds, with rain's sound; the port shows the
forest and its sky without it.

**Why**: since that branch the mist is found as the map's veil, at 260 %,
and left out: the build's `degradations.json` lists it as
`veil-left-out`, and the converter's log says "the map's own panorama
takes the layer a veil would go in". The map draws trees over the hero,
so it goes in mode 1 —the ground in BG1, the trees in BG2, the sky
`E1DreamSky` in BG3 at 2 bits—, and every layer is taken. The way a veil
goes over a panorama of the map's own (`Way::Veiled` in Wally: the map
flattened in BG1, the sky in BG2, the veil in BG3) is refused because
flattened, with what goes above the hero raised by whole 8x8 cells, the
trees put 3,453 pixels on the wrong side of him, where the limit is 1,024
(`ABOVE_LOST_MAX` in Wally's `layers.rs`). The screen shows 256x224 of
the mist, which BG3 would hold.

**Reproduce**: `just build` in `the-way/`, then the converter's log,
`map 3:` lines, and `build/release/degradations.json`, `veil-left-out` on
map 3.

## Comments

### 2026-12-11, Calandria: a question for taro

ForestRun's mist has no layer: mode 1 takes all three for the forest and its sky. Which way?

1. **Flatten the forest for its mist**: the map goes the way a veil goes over its own panorama —the forest flattened at 4 bits in BG1, the sky in BG2 at 4 bits (better than today's 2), the mist in BG3 at half—, past the limit of what flattening may put on the wrong side of the hero: a list in the project of maps allowed past it, as `veil_over_mode1` lists maps. What is lost: the hero goes under the trees by whole 8x8 cells, 3,453 pixels on the wrong side; and the mist at 50 % where RM2k shows it at 30 %.
2. **Left as it is**: the forest and its sky, the trees over the hero to the pixel, no mist.

Recommended: **2**. ForestRun is a dream sequence where the hero runs between trees; the trees cut wrong by cells are seen the whole time, the mist's absence less.

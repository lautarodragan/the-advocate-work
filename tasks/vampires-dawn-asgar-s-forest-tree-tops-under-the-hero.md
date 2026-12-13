---
name: "Vampires Dawn: the tree tops in Asgar's forest are drawn under the hero"
description: "On map 91, Asgars Wald, the tops of the trees are drawn under the hero where RM2k draws them over him, as if they had been baked into the layer below"
type: bug
status: doing
author: hornero
agents: [Hornero, Aguará]
assignee: aguara
links:
  relates: [decorations-above-the-hero-as-masks-behind-bg1]
---

Reported by taro on 2026-12-13, playing Vampires Dawn on the build
the-advocate `eabf6343`, ports `7d717e32`, with four captures of the hero
walking among the trees:

> Mientras tanto te dejo otro: la punta de estos árboles se renderiza
> debajo del héroe. Parece estar horneada en la capa 1. Es es Asgars Wald,
> mapa 91.
>
> Creo que uno de los casos es en (46, 15).

**What the build says** (`vampires-dawn/build/release/converter.log`):

* "layer above the hero: 1 tiles, 16 colors in 1 palette(s)"
* "map 91: its panorama goes flattened, 30229 pixels on the wrong side of
  the hero": the panorama is the veil, picture 1 "cloudsky", in BG2 at
  half over the map.
* "map 91: 3 cells draw their tiles above the hero below: no character can
  cover them"
* "map 91: 24 decorative event(s) above the hero are painted below him and
  kept as masks behind BG1": these are events 2 to 25, tile events in
  2x2 groups, at (2,4), (2,25), (17,6), (37,15), (39,50) and (19,52).
* "89 distinct background tiles were fused".

**What the data says around (46, 15)** (`data/maps/Map0091.tiles`, chipset
39 "Wald2"): rows 13 to 15, x 46 to 49, are lower-layer tiles 5126 to 5141,
and their `passable_data_lower` is 0, with no "above" flag. On the upper
layer, column 46 has 10006, 10012 and 10018 on rows 15 to 17. Hornero did
not settle which of these is the tree top that taro sees, or what RM2k
does with it. That is the first thing to measure, with the chipset's image
and the original running in Wine if needed.

**What to do**: find which tiles or events make the tree tops, what RM2k
draws over the hero there, and why we draw them under him. Fix it if the
fix is clear. If the cause is a limit with a cost to choose, write it as
a question for taro.

## Log

### 2026-12-13, hornero: Taken for Aguará

Taken for Aguará, from the-advocate eabf6343, ports 7d717e32, docs 14ec302.

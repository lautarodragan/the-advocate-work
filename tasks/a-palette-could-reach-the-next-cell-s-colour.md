---
name: "A palette could reach its neighbour's colour, so that the grain crosses the border"
description: "Two cells side by side with different palettes make a hard edge no dithering can soften, since neither has the other's colour; palettes chosen to share one would, at the cost of a colour somewhere else"
type: research
status: doing
author: taro
agents: [Hornero]
assignee: hornero
links:
  found-in: [big-pictures-and-panoramas-could-be-dithered]
---

taro, 2026-12-20, in chat, looking at Vampires Dawn's map 128 in Mesen's tilemap viewer,
at a flat cell beside another of another colour:

> comparte paleta con otros tiles que no tienen el color necesario para el dithering en esa dirección
>
> […] me pregunto si se podría distribuir de otra forma.

**That is the reason.** The four palettes of `mountainpan`, besides the backdrop
`#292910`, as the build has them:

| | | | |
|---|---|---|---|
| 1 | `#181000` | `#423921` | `#734a39` |
| 2 | `#635239` | `#845239` | `#b57b52` |
| 3 | `#7b5a42` | `#c6b59c` | `#decebd` |
| 4 | `#efceb5` | `#efded6` | `#f7f7f7` |

The flat cell has the third and the one beside it the fourth: `#decebd` and `#efded6` are
in no palette together, so the picture never mixes them. The cell's own mean, `#d7cfc6`,
is a little lighter than the lightest it has, so it is drawn whole with it. It is also
one tile used in twenty places, but that is not what makes it flat.

**Tried by hand**: the third palette with `#efded6` in place of its brown `#7b5a42`.

![The original, the palettes of now, and the third reaching the fourth](images/a-palette-could-reach-the-next-cell-s-colour/reach.png)

The sky is clearly better, its blocks by the sun are gone. **And the cliff and the ridge
break into steps**: that brown was what the cells with both sky and stone drew the stone
with. The mean hardly moves, 3.06 to 3.12, and does not say any of it.

## What to find out

* A cost that adds, for each pair of neighbouring cells, the jump between them that the
  original does not have. It is what is seen, and `reduce_colors` does not know which
  cells are neighbours.
* Whether it can win in the sky without losing the edges of things, as here. With four
  palettes of three every gain is paid somewhere; looked at, not only measured.
* `big-pictures-and-panoramas-could-be-dithered` has the prototype of palettes chosen for
  mixing, which is the other half of this.

## Comments

## Log

### 2026-12-20, hornero: Opened, from taro's question

Not started. The experiment is `bridge.py` in
`/shared/captures/2026-12-20-panoramas-in-checkers/`.

### 2026-12-20, hornero: Taken: taro asked for it

In chat, 2026-12-20: "vamos con esa investigación".

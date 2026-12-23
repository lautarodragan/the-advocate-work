---
name: "A palette could reach its neighbour's colour, so that the grain crosses the border"
description: "Two cells side by side with different palettes make a hard edge no dithering can soften, since neither has the other's colour; palettes chosen to share one would, at the cost of a colour somewhere else"
type: research
status: testing
status-changed: 2026-12-20T16:41:11-03:00
created: 2026-12-20T11:44:40-03:00
author: taro
agents: [Hornero]
assignee: taro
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

### 2026-12-20, hornero: a question for taro

Does it go into the converter? On a television: `colours-first`, beside the builds, nine
panoramas as the original, today, and this way.

1. **Colours first, tiles after**: a new step in Adeleine and Wally's panorama at 2 bits.
   No more memory and nothing at run time; the conversion takes a little longer.
2. **And the neighbours too**: the same, and the palettes count the jump between cells,
   looked at again once 1 is in. More work, and it may come to nothing.
3. **Neither**: as it is.

I recommend **1**, and leaving the neighbours for later: most of what there was to gain
was in the order.

### 2026-12-20, hornero: taken as a yes to option 1

taro in chat, 2026-12-20: "Genial! Ya son dos mejoras que vinieron de ajustar cosas existentes en
lugar de agregar nuevas, no?". Hornero reads it as a yes to building it, said so there,
and nothing is pushed before taro sees it.

### 2026-12-20, hornero: it was not a yes, and then it was

taro corrected the reading above, in chat, 2026-12-20:

> Ese genial no era un sí, pero igual está bien implementarlo. Los números son mejores y tiene sentido que resulte en algo mejor. Lo veré en la SNES en un rato. En el muy improbable caso de que no mejore, siempre se puede revertir, o construir sobre lo nuevo, sin problemas.

## Log

### 2026-12-20, hornero: Opened, from taro's question

Not started. The experiment is `bridge.py` in
`/shared/captures/2026-12-20-panoramas-in-checkers/`.

### 2026-12-20, hornero: Taken: taro asked for it

In chat, 2026-12-20: "vamos con esa investigación".

### 2026-12-20, hornero: Found: the border helps, and the order of the steps more

A prototype in Python over fourteen paintings, always **inside the tiles each map has**.
"Afar" is CIEDE2000 blurred; "seam", how much the error jumps from a cell to the next.

1. **Palettes that count the jump between neighbours.** With no limit of tiles, the best
   seen: The Way's sky loses nearly all its blocks, and Vampires Dawn's 128 its steps
   without breaking its edges. But it wants a fifth more tiles, and made to fit, part of
   it goes; on that 128 it ends worse. Alone it is not worth it.
2. **The reason is the order.** Today the cells are grouped *before* the colours are
   chosen, by what the original has, so that what comes out fits; the grain then tells
   apart cells again and they are grouped tighter still. Choosing the palettes over the
   whole picture, drawing it, and **only then making one of the tiles that differ least**
   keeps much more. With today's own palettes and nothing else changed:

| | today | colours first |
|---|--:|--:|
| afar, the mean | 1.82 | 1.72 |
| seam, the mean | 1.98 | 1.80 |
| The Way 3, afar | 2.10 | 1.97 |
| The Frozen World 140, afar | 5.07 | 4.77 |
| A Blurred Line 3, seam | 8.64 | 6.91 |
| Vampires Dawn 77, seam | 1.73 | 1.81 |

None of the fourteen is farther from its original, and to see they are better or the
same; the last row is the only seam of them that grows by more than a hundredth.

![The Way 3: the original, today, colours first](images/a-palette-could-reach-the-next-cell-s-colour/first-the-way-3.png)

![The Frozen World 140](images/a-palette-could-reach-the-next-cell-s-colour/first-frozen-world-140.png)

![A Blurred Line 3](images/a-palette-could-reach-the-next-cell-s-colour/first-abl-3.png)

![Vampires Dawn 128](images/a-palette-could-reach-the-next-cell-s-colour/first-vampires-dawn-128.png)

**A trap**: a tile is compared with what was *drawn*, not with the original. Against the
original, a sky the palette cannot reach took a tile with a brown line, nearer in the
mean, and Vampires Dawn's 128 was full of dashes.

All of it, with the prototype, in `/shared/captures/2026-12-20-colours-first-tiles-after/`.

### 2026-12-20, hornero: In the converter, verified, not pushed

Branch `hornero-colours-first`, `0516b366`: `thin_tiles` in Adeleine, `painting` in Wally's
`panorama.rs`. The prototype's numbers to the hundredth, and no panorama takes more than
some five seconds. On the merged tree: `just test` 41, lint, the thirteen builds —six
change, as with the checkers, and seven are equal—, the test game 2523; ABL 656 and boot
325, with five goldens of 10 to 361 pixels, all of the panorama, in
`/shared/captures/2026-12-20-colours-first-tiles-after/goldens.png`.

### 2026-12-20, hornero: In main

taro: "Dale, actualizalas. Lo reviso más tarde." the-advocate `083631be`, ports `bff477bc`, the
book `f160313`. After the goldens: ABL 660, boot 326; the test game's 2523 were green on the
same merge. Not delivered. What was left out, for another day: palettes that count the
jump between neighbours, and those chosen for mixing.

### 2026-12-20, hornero: Delivered, and taro's eyes on the ROM

The thirteen builds, from the-advocate `083631be`. taro, in chat, having seen the test ROM
in Mesen and not on a television:

> en algunos casos luce mejor. En Vampires Dawn 77 honestamente el "TODAY" me gusta más que "COLOUR FIRST". En Frozen World 140, por otro lado, "COLOUR FIRST" queda MUCHO mejor que "TODAY".

Vampires Dawn's 77 is the only one whose seam between cells grew when measured, 1.73 to
1.81, so that measure sees what taro sees: choosing between the two ways by it, picture by
picture, would leave 77 as it was and keep the rest.

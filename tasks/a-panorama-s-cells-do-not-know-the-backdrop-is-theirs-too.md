---
name: "A panorama's cells do not know the backdrop's colour is theirs too"
description: "In mode 1 the screen's backdrop is a fourth colour of every cell of the panorama, and the colours are shared out without it: only its exact pixels get it. Offering it to each pixel takes most of the blocks off The Frozen World's clouds, with no dithering"
type: bug
status: doing
author: taro
agents: [Hornero]
game: frozen-world
assignee: hornero
links:
  relates: [big-pictures-and-panoramas-could-be-dithered]
---

taro, 2026-12-19, in chat, on why the dithering mockups had black specks:

> Supongo que esto también es importante para tener en cuenta en los algoritmos de reparto de colores, no? Para las cuentas de distancia cromática, tenemos que interpretar al color transparente como el color que vaya a estar de fondo en el momento en que se use la imagen, si esa data no está en la imagen misma... y también será importante para el dithering, tal vez...

It is so. `mode1`, in `rm2k-snes/wally/src/background/panorama.rs`, puts the colour the
panorama draws most on the backdrop and takes **its exact pixels** out; `two_bit_palettes`
then asks Adeleine for four palettes of three for the rest, and nothing tells it that
each cell has that colour too. On The Frozen World's map 140 the backdrop is
(176, 184, 192): a cell of a lilac one step away goes to a green or a white, and one of
the twelve entries is spent on (168, 168, 184), nearly the same colour.

**Measured** on 256x224 of that panorama, with the palettes it has today, each pixel sent
again to the nearest colour of its cell's palette (Lab; the jump is the one at the 8x8
edges that the original does not have):

| | error | from afar | jump at the edges |
|---|--:|--:|--:|
| today | 12.2 | 9.6 | 1.9 |
| nearest of its palette's three | 11.4 | 8.3 | 1.7 |
| nearest of those and the backdrop | 10.4 | 7.6 | 1.0 |

So there are two things: the backdrop, which is most of what the blocks lose, and that
today's mapping is not the nearest colour of the palette it ends with. The second one is
measured in the same Lab it chooses by, which favours it: to be looked at.

![Today, and each pixel to the nearest of its palette and the backdrop](images/a-panorama-s-cells-do-not-know-the-backdrop-is-theirs-too/bridge.png)

## What to do

1. **Each pixel to the nearest of its palette's colours and the backdrop**, once the
   palettes are chosen. The smallest change, and what is measured above.
2. **The palettes chosen knowing of it**: Adeleine is given the colour every cell has for
   free, so it neither spends an entry on one like it nor counts as lost what falls on
   it. `reduce_colors` has no such argument today.
3. **The count of distinct cells** has to be measured with each, since it is VRAM, and
   every game with a panorama in mode 1 looked at, not only this one.
4. Where else transparent is taken for black: `group_tiles` and `fuse` of Adeleine count
   it so when they compare cells. A panorama is grouped while it is still whole, so it is
   right there; **to be checked for the map's layers**, whose holes show a panorama or
   the backdrop, when one is known at conversion. Where what is behind changes —a
   layer over a panorama that moves— there is no one colour to take.

A veil is out of this: it has no backdrop of its own, the window's is there.

The dithering already mixes with the backdrop, `dithered_palettes`, but with palettes
chosen without it: 2 is worth to it as well. Do this first, and look at the dithering
over what comes out.

## Log

### 2026-12-19, hornero: Opened, from taro's question

Read in the code and measured with a mockup, not in the converter. Not started: nothing
new is launched for now. The mockup's source is in
`/shared/captures/2026-12-19-dithering-a-panorama/rom/`, `free.py`.

### 2026-12-19, hornero: Taken: taro asked for it

In chat: "Dale, vamos con el 1". This one alone; the pause holds for the rest.

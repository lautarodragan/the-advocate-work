---
name: "A panorama's cells do not know the backdrop's colour is theirs too"
description: "In mode 1 the screen's backdrop is a fourth colour of every cell of the panorama, and the colours are shared out without it: only its exact pixels get it. Offering it to each pixel takes most of the blocks off The Frozen World's clouds, with no dithering"
type: bug
status: done
status-changed: 2026-12-22T22:40:38-03:00
created: 2026-12-19T23:05:15-03:00
author: taro
agents: [Hornero]
game: frozen-world
assignee: taro
links:
  relates: [big-pictures-and-panoramas-could-be-dithered]
  found: [a-small-thing-of-one-shade-can-be-lost-whole]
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

## Comments

### 2026-12-19, hornero: a question for taro

How should a panorama's colours be compared when they are shared out? Knowing of the
backdrop goes in either way; this is what comes with it. Error from afar, in Lab, which
favours the second one:

| | today | backdrop | backdrop and Lab |
|---|--:|--:|--:|
| The Frozen World 140 | 9.6 | 7.5 | 6.0 |
| The Way 3 | 3.4 | 3.5 | 2.4 |
| Vampires Dawn 28 | 5.8 | 5.2 | 4.3 |
| Vampires Dawn 128 | 4.8 | 4.5 | 4.1 |
| A Blurred Line 3 | 12.7 | 11.4 | 9.9 |
| The Longing Ribbon 82 | 3.1 | 2.8 | 2.7 |

On a television: `panorama-colours`, beside the builds. Every sheet is in
`/shared/captures/2026-12-19-panoramas-knowing-the-backdrop/`.

![The Frozen World 140](images/a-panorama-s-cells-do-not-know-the-backdrop-is-theirs-too/frozen-world-140.png)

![The Way 3](images/a-panorama-s-cells-do-not-know-the-backdrop-is-theirs-too/the-way-3.png)

![Vampires Dawn 28](images/a-panorama-s-cells-do-not-know-the-backdrop-is-theirs-too/vampires-dawn-28.png)

![A Blurred Line 3](images/a-panorama-s-cells-do-not-know-the-backdrop-is-theirs-too/abl-3.png)

1. **In Lab**: truer hues, the bridge's stone is golden and its clouds lilac. On The Way
   3 and Vampires Dawn 28 some blocks are told more.
2. **As today, by luma**: softer on those two, and duller on the bridge.

I recommend **1**: the gain is large where the panorama is a painting, and the
checkered dithering, which comes next, is what softens its blocks.

### 2026-12-20, hornero: a question for taro

The change goes in with the test game's moon without its shadow? It is the only capture
of all the suites that looks worse, and it is a picture of ours, drawn for the tests.

1. **It goes in**, and the moon is a task of its own: how to choose colours so that a
   small thing of one shape is not lost.
2. **It waits** until the moon is right.

I recommend **1**: the seventeen panoramas of the games look better or the same.

### 2026-12-20, hornero: taro said yes in chat

"dale", 2026-12-20: option 1. The goldens are updated, and the moon is
[`a-small-thing-of-one-shade-can-be-lost-whole`](a-small-thing-of-one-shade-can-be-lost-whole.md).

## Log

### 2026-12-19, hornero: Opened, from taro's question

Read in the code and measured with a mockup, not in the converter. Not started: nothing
new is launched for now. The mockup's source is in
`/shared/captures/2026-12-19-dithering-a-panorama/rom/`, `free.py`.

### 2026-12-19, hornero: Taken: taro asked for it

In chat: "Dale, vamos con el 1". This one alone; the pause holds for the rest.

### 2026-12-19, hornero: Done in a branch, and one thing to choose

Branch `hornero-backdrop`, not merged. `reduce_colors_over` of Adeleine takes the colour
beneath the tiles; `mode1` gives it the backdrop, dithered or not. The thirteen games
built with it: **27 pictures of 5256 change, all panoramas in mode 1**; the distinct
tiles stay within what each map has. ABL's 3, 6, 32, 105 and 255 are among them, so its
goldens and its patches move: not touched until it is decided.

**A correction**: this task said that today's mapping is not the nearest colour of its
palette. It is, by `luma_distance`, which barely sees blue; the mockup measured in Lab.
So the second finding is which distance to use. Adeleine has `lab_distance`, and the
characters' palettes and the small pictures use it since October.

Run: the tests of `adeleine` and `wally`, and the builds. Not the ROM suites yet.

### 2026-12-20, hornero: Oklab, measured too

taro asked, in chat, whether Lab is what CSS's `oklab` uses. It is its older relative.
Tried on the same seventeen panoramas, all knowing of the backdrop, judged from afar in
CIEDE2000, a measure none of them chooses by. The mean: today 2.42, luma 2.22,
**Lab 2.00**, Oklab 2.16. Oklab is the best on A Blurred Line's 3 (4.65 against 4.85)
and on Vampires Dawn's 77 (1.21 against 1.25); Lab, on most of the rest, the bridge
among them (5.25 against 6.20). The same as it came out in October for the characters'
palettes. Sheets in the captures' folder, `oklab/`.

### 2026-12-20, hornero: taro chose Lab; the suites, and the moon

In chat, 2026-12-20: "dale", to Lab. It is in the branch, for a panorama in mode 1 alone.

Run on the merged tree, not pushed: `just test` 41, lint, the thirteen builds —the seven
games with such a panorama change, the other six equal—, boot 325 and 1 red, ABL 654 and
6 red, the test game with 4 red. **Every red is a golden of a map with one of these
panoramas.** They are in `/shared/captures/2026-12-20-goldens-of-the-panoramas/`.

All but one change little, towards the original. The one: the test game's depot, whose
moon loses its shadow. In Lab its twelve colours go to the blue stars and the dark skies,
and the shadow, 358 pixels, goes with the light. More starts of the search do not help:
with 40 it costs less and the moon comes out in squares.

![The original, by luma, in Lab, and in Lab with 40 starts](images/a-small-thing-of-one-shade-can-be-lost-whole/moon.png)

Also: Lab took the reduction of A Blurred Line's map 3 from 3 to 42 seconds; with its
values in a table it is 3 again, the same answers.

### 2026-12-20, hornero: In main

the-advocate `6418d5ee`, ports `b7468b6d`, the book `3651d8e`. On the merged tree: `just test` 41,
lint, the thirteen builds, boot 326, ABL 660, the test game 2523, all green, with the
goldens of both suites updated in commits of their own. Not delivered yet, and not seen
on the console but for the test ROM's pictures.

### 2026-12-20, hornero: Delivered

The thirteen builds, with tracks and without, from the-advocate `6418d5ee`. CI green.

### 2026-12-20, hornero: taro played some of ABL's and The Way's

In chat, 2026-12-20:

> Probé algunos panoramas de ABL (cielo nocturno con nubes en el primer mapa, el del emitter, el warehouse con cielo anaranjado, el puente con los guardias de la agencia, debajo del puente) y la intro de The Way hasta el tutorial de pelea, y creo que están bien. A simple vista no noto diferencia, lo cual indica que, al menos, nada empeoró.

### 2026-12-22, hornero: Closed by taro, with what is left of The Frozen World

taro, in chat, of The Frozen World's tasks still in testing:

> Sospecho que todo el resto de las de TFW que quedan en `testing` podrían pasar a `done`. Todas lucen como internas, y como que habría notado algo en el juego a estas alturas. Jugué todo Coast Road sin problemas.

And, with the debug screen's switches and variables, as far as the market and the wizard's tower, map 122.

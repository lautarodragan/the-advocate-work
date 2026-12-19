---
name: "A picture's fade jumps between opaque and half transparent"
description: "A small picture is opaque, half transparent or not shown, so a fade is two jumps; its palette, moved towards the map's average colour as it fades, could make them much softer"
type: research
status: todo
assignee: hornero
author: taro
agents: [Hornero]
links:
  relates: [desert-nightmare-two-of-the-intro-s-titles-cover-the-road-with-black, copies-of-a-picture-past-a-line-s-slivers-lose-the-one-in-front]
---

taro, 2026-12-18, on the titles of Desert Nightmare's intro, map 9:

> las imágenes saltan de semitransparente a opaco y luego nuevamente a semitransparente de forma abrupta. supongo que esto no es un bug, sino la limitación de la SNES, respecto a la cual no podemos hacer nada

It is the console's: its colour math gives an object half and half with what
is under it, or a plain sum, and nothing between. The book says it in "What
pictures as sprites do not model": not shown from 76 % of transparency,
half from 25 to 75, opaque below.

**An idea to try, not measured** (Hornero's): the palette can change every
frame, and nothing of the fade is done with it today. With P the picture's
colour, t its transparency and M the average colour of the map under it:

* **below half**, opaque, with each colour at `(1-t)P + tM`: the letters go
  towards the road's colour;
* **from half on**, blended, with each colour at `2(1-t)P + (2t-1)M`, which
  halved with the map is RM2k's result but for M standing for half of the map.

Where the two meet, at half, one shows `(P+M)/2` and the other `(P+B)/2`, B
being the map itself: nearly the same on an even ground like a road. At the end
the letters' place is left as the map at half its contrast, and goes.

## What to find out

1. A mockup of the five titles' fades, frame by frame, beside RM2k's and
   today's, for taro to look at before anything is written.
2. What it costs: one palette per picture a frame; pictures that share one
   palette, or with a character; several copies at different transparencies.
3. Where it looks worse: over a ground of very different colours.

## Log

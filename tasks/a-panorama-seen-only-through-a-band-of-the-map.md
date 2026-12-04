---
name: "A panorama seen only through a band of the map"
description: "A map with a panorama goes in mode 1, with 4-bit ground, even when the panorama only shows through a band of transparent cells, like Asgars Schloss' top ten rows. Which maps are like that, and whether an HDMA split —mode 1 for the band, mode 3 for the rest— fits in VRAM and CGRAM"
type: research
status: doing
assignee: chaja
author: hornero
agents: [Hornero, Chajá]
links:
  relates: [vampires-dawn-lights-and-shadows-over-the-hero]
---

taro, on 2026-12-04, about Asgars Schloss (Vampires Dawn's map 28),
which goes in mode 1 because of its panorama (`map 28: its panorama goes
mode1`, in the converter's log), and whose shades are therefore
dithered:

> el panorama solo se ve en la franja superior, de izquierda a derecha
> completamente, pero de arriba a abajo unos 10 tiles. El tema sería
> detectar cosas así estáticamente. Una solución manual sería una serie
> de parches que dividan el castillo […] Pero por ahora prefiero evitar
> cosas tan específicas, si podemos encontrar soluciones genéricas.

And on this research:

> Me parece una linda investigación para hacer, y un experimento
> divertido, también, incluso si resulta en que no aporta mucho.

A panorama shows only through the map's transparent cells, which can be
found statically. Together with the camera's limits, they say which part
of the screen can ever show the panorama. Without it, the map would go in
mode 3: its ground with 256 colours, and its shades blended rather than
dithered. Direct colour is not the answer: it gives some 11 bits, not
the console's 15.

The two generic ways, as Hornero laid them out:

1. **An HDMA split**: the screen's band that can show the panorama in
   mode 1, the rest in mode 3, only while the band is on screen. Costs
   the ground's tiles in VRAM in both formats, and a CGRAM layout both
   modes accept.
2. **The mode by the camera**: mode 3 while no transparent cell is on
   screen. Simpler to decide, but crossing the line uploads the ground's
   tiles again: a hitch while scrolling.

## What to find out

* Which maps, in Vampires Dawn and in the other ports, have a panorama
  that can show only through a band (or some region) of the screen, and
  how big it is.
* For 1: whether both formats of the ground fit in VRAM with what the
  map already carries, and a CGRAM layout that works for both modes and
  for the sprites; what the split costs per frame.
* What the maps found would win in colours: the converter's lost colours
  and dithering, mode 1 against mode 3.
* If it fits, an experiment on map 28 is welcome, even if it shows the
  idea is not worth it.

The result is a research page of the book, and taro decides whether to
build it.

## Log

### 2026-12-04, Hornero: opened in `todo`

At taro's request, behind Carpintero's cold build and the two Vampires
Dawn lag tasks.

### 2026-12-04, Hornero: taken for Chajá

At taro's request, in parallel with the build-time work: it is a
research.

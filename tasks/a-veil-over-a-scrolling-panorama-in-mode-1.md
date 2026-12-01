---
name: "A veil over a scrolling panorama, in mode 1"
description: "A converter way for a map with a panorama of its own and a veil picture: mode 1 with the map flattened in BG1 at 4 bits, the panorama in BG2 at 4, and the veil in BG3 at 2 with BG3's priority and colour math at half; first mock-ups and the measure of what each map loses"
type: research
game: vampires-dawn
status: doing
assignee: cardon
agents: [cardon]
author: taro
links:
  relates: [vampires-dawn-clouds-over-a-panorama-still-hide-the-map, the-lossy-optimisations-offered-as-decisions]
---

taro, on 2026-12-01, after the clouds were left out of Vampires Dawn's
maps whose panorama takes the veil's layer
([`vampires-dawn-clouds-over-a-panorama-still-hide-the-map`](vampires-dawn-clouds-over-a-panorama-still-hide-the-map.md)):

> Y en los mapas 11 y 12, que tenemos un panorama con auto-scroll en los
> dos ejes, cómo podríamos mostrar la niebla (o cualquier velo, en
> general)? En modo 1 se podría?

Hornero's answer, the same day: in mode 3 there is no layer left (BG1 the
map, BG2 the panorama); mode 1 as the converter uses it puts the map in
BG1 and BG2 and the panorama in BG3. A third layout would hold the three:
the map flattened in BG1 at 4 bits (what goes above the hero by the
tiles' priority bit, as the flattened way does), the panorama in BG2 at 4
bits with its own scroll, and the veil in BG3 at 2 bits, with BG3's
priority bit (the only layer above the sprites in mode 1) and colour math
at half against the rest. The costs: the map from 8 bits to 4 (palettes
of 16), the veil at 3 colours and transparent, half for RM2k's 60 %, the
flattened way's limit (`ABOVE_LOST_MAX`), and three tilemaps in VRAM.

> hmm dale. podrías crear un mock-up de cómo se verían los mapas 11, 12,
> 121, 134 y 135 en modo 3, con y sin velo? ("sin velo" = escondiendo su
> capa, digamos, pero viendo todo con menor cantidad de colores, así
> puedo juzgar más fácilmente, sin que el velo me influencie tanto)

("modo 3" there is the layout above, in mode 1: mode 3 has no third
layer.)

## Log

---
name: "Vampires Dawn: Gebirge shows only its panorama"
description: "On the build of 2026-12-01, with the clouds left out of the maps whose panorama takes the veil's layer, taro arriving on map 11 (Gebirge) by playing sees the panorama and nothing else; Mulita's capture of the same map, from a new game started at its door, shows the map"
type: bug
game: vampires-dawn
status: draft
assignee: hornero
agents: []
author: taro
links:
  relates: [vampires-dawn-clouds-over-a-panorama-still-hide-the-map]
---

taro, on 2026-12-01, playing the delivery of that day (the-advocate
`8cfa3f74`, the ports `4b26fd06`):

> Los mapas Schauerwald (8, 10) se ven muy bien, pero ahora en Gebirge
> (11) no se ve nada. Bueno, se ve el panorama. Nada más. El panorama es lo
> único que se ve.

What is known: Mulita's capture of map 11 with the clouds left out
(`/shared/captures/2026-12-01-vd-clouds-over-panoramas/11/after-f240.png`,
a new game started at the cell its door leads to) shows the map, dark under
the rain's tint, with the hero; and between that build and the delivered
one only map 8's binaries changed (Mulita, measured). So it seems to depend
on how map 11 is reached or what is on before it; not reproduced yet.
Asked taro for a screenshot, the way in, and the `.srm` before it.

## Log

### 2026-12-01, Hornero: opened

From taro's words.

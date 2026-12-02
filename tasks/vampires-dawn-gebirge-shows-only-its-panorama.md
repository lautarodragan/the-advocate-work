---
name: "Vampires Dawn: Gebirge shows only its panorama"
description: "On the build of 2026-12-01, with the clouds left out of the maps whose panorama takes the veil's layer, taro arriving on map 11 (Gebirge) by playing sees the panorama and nothing else; Mulita's capture of the same map, from a new game started at its door, shows the map"
type: bug
game: vampires-dawn
status: doing
assignee: cardon
agents: [cardon]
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

### 2026-12-01, Hornero: how to get there, and a lead; to Cardón

taro, the same day, with a screenshot (only `Night1`: a black sky with
small clouds, no cell of the map):

> SRM no te puedo pasar porque el juego aún no permite guardar en ese
> punto, pero es al principio de la historia. debería poder jugarse hasta
> ahí en menos de 1s.
>
> Empezar -> saltear intro -> caminar a la casa de la doctora -> volver ->
> dormir -> seguir el camino de sangre.
>
> Tal vez poniendo el start / haciendo un goto-map directamente en
> Schauerwald y subiendo la soga, alcance. En RPG Maker 2000 / RPG_RT,
> colocar el comienzo del juego ahí, alcanza para cargar el siguiente
> mapa, aunque también muestra imágenes de la intro como overlay, y no hay
> gráfico de héroe.

The lead, not measured: map 11 is reached climbing the rope of map 10
(`Teleport [11, 10, 29]`), and map 10 shows `cloudsky` as picture 1, its
veil. RM2k keeps pictures across a map change, so the picture is still
shown on 11, where the veil is left out; if the runtime keeps the veil's
state (its layer setup) from map 10, map 11 would be drawn with the veil's
layers and the map off. Mulita's capture, from a new game started at 11's
door, had no picture shown before, and the map showed.

To Cardón, who is on the veil's runtime for these very maps
([`a-veil-over-a-scrolling-panorama-in-mode-1`](a-veil-over-a-scrolling-panorama-in-mode-1.md)).

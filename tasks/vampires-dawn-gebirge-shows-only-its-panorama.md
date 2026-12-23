---
name: "Vampires Dawn: Gebirge shows only its panorama"
description: "On the build of 2026-12-01, with the clouds left out of the maps whose panorama takes the veil's layer, taro arriving on map 11 (Gebirge) by playing sees the panorama and nothing else; Mulita's capture of the same map, from a new game started at its door, shows the map"
type: bug
game: vampires-dawn
status: done
status-changed: 2026-12-02T13:01:53-03:00
created: 2026-12-01T22:16:54-03:00
assignee: taro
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

### 2026-12-01, Cardón: reproduced, the cause, fixed

**Reproduced** with the harness's door jump (`go_to_map`, the ROM's own
door path), main's build (the ports `4b26fd06`, the tools of
`8cfa3f74`), snes9x: a new game, to Schauerwald (10) with its clouds up
(`VEIL_UP`), then to Gebirge (11) at the rope's cell, 60 frames: against
the same map reached from the title, 54407 of 57344 pixels differ, and the
screen is `Night1` alone, as taro's. The same from 10 to 12, 42994; to 136,
27952.

**The cause**: a veil up leaves its main screen in TM —BG2 alone, or the
map with the veil on the subscreen, `VEIL_TM`/`HOLED_TM` in `veil.s`—,
and only `veil_blend` writes the map's back, and only on a map that has a
veil (`VEIL_ON`). `enter_map_no_events` does not write TM, and `pano_ppu`
only when the mode changes. So from a veil map to a map in the same mode
with no veil, the main screen stays BG2 alone: on Gebirge its panorama; on
a map without one, nothing (the test game's ridge came out all black).
Mulita's capture started a new game at Gebirge's door: no veil before.

**Fixed** in `veil_clear`, which every map change runs from `pic_clear`:
if the veil was up, TM goes back to the plain $13; `pano_ppu` writes its
own over it when the next map's mode is another. the-advocate `17b49b1e`
on `cardon-mode1-veil`, its own commit.

**Tests**, each seen red without the fix:

* the test game's canopy (67) has a path below where the guide leaves the
  hero, to the ridge (66), with the canopy's veil up;
  `test_veil_left_out.py::test_leaving_the_canopy_s_veil_up_leaves_the_ridge_seen`
  checks the ridge against its own golden: red in both cores, 57344 of
  57344 pixels off, the screen black; green with the fix.
* the ports' `test_vampires_dawn_clouds_over_a_panorama.py::test_leaving_a_veil_up_leaves_the_map_seen`,
  11 and 136 reached from Schauerwald against reached from the title:
  with the mode-1 veil and without the fix, 136 red (27952 pixels), 11
  green —it goes in BG3 now, and `pano_ppu` writes the main screen—; with
  the fix, both green (the ports `81fccb2e`).

The mode-1 veil's crossings: veil in BG2 → veil in BG3 (10 → 11), veil in
BG3 → mode 3 (`PANO_WAS1`, TM written), veil → no veil (this fix), all
through `pano_ppu` or `veil_clear`. Zounds' ROM changes with the fix: it
has a veil (map 30), so `veil.s` is assembled there.

### 2026-12-02, Hornero: done, by taro

taro, the same day:

> estas pueden pasar a done

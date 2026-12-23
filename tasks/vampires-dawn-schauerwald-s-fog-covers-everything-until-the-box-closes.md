---
name: "Vampires Dawn: Schauerwald's fog covers everything until the box closes"
description: "Arriving on Schauerwald (map 8) from Klennar, at 'Quite foggy out here!', the fog is drawn opaque, with some cells in the wrong palette, and nothing else of the map shows; seconds after the box closes the fog takes its right colours. On map 10, also Schauerwald, the same fog is a translucent veil and plays"
type: bug
game: vampires-dawn
status: cancelled
status-changed: 2026-12-01T15:49:15-03:00
created: 2026-12-01T15:46:30-03:00
assignee: hornero
agents: []
author: taro
links:
  relates: [vampires-dawn-the-hero-s-legs-vanish-on-a-crowded-night-map]
  duplicates: [vampires-dawn-clouds-over-a-panorama-still-hide-the-map]
---

taro, on 2026-12-01, with `vampires-dawn_004.png` and `_005.png` in
`/shared/bug-reports-etc/vampires-dawn/` (the same place, with and without
Valnar's "Quite foggy out here!"):

> La niebla se entiende como niebla en partes, en otros tiles, luce rota.
> Creo que es simplemente una paleta errónea. Pero, en cualquier caso, no
> se ve nada más que la niebla. Tapando capas, la única capa con contenido
> que veo es la 1. La 2 tiene el textbox.
>
> Si paso esa pantalla de texto, _algo_ cambia y, luego de unos segundos,
> la niebla toma su color correcto. Así que sospecho que el problema de
> paleta de algunos tiles de la niebla está asociado a algo en ese punto de
> la pantalla, y que, apesar de que no puedo verlo, la cámara se mueve, y
> eventualmente el espacio en VRAM permite mostrar la niebla correctamente.
>
> Pero en cualquier caso no puedo ver absolutamente nada.
>
> Puedo caminar, así que el juego no está tildado ni nada. Si voy para
> abajo, triggereo el ShowText "I need to find Aysha!", así que todo
> parece andar. Simplemente la niebla aparece opaca y tapa todo.

taro, the same day, with `vampires-dawn_006.png`:

> desde la niebla, puedo caminar hasta el siguiente mapa, y ese también
> tiene niebla, pero se ve translúcida (y es jugable).

And on where:

> En ese mapa, EV0023 te lleva a 0008:Schauerwald (011,013). Ese mapa es
> el que está con la niebla opaca.

Klennar (6) has two twin events, EV0022 and EV0023, whose page 1 teleports
to map 8, `Schauerwald` (`Teleport [8, 10, 13]` and `[8, 11, 13]`), and
then has Valnar say "Quite foggy out here !": the box is shown on map 8.
Going down, map 8 leads to map 10, also `Schauerwald`
(`Teleport [10, 10, 58]`), which is `_006`.

The two fogs, read from the dump and from the converter's log of the
ports' build of 2026-12-01 (`converter.log`):

* **map 10** (plays): `ShowPicture` of `cloudsky` as **picture 1**,
  `[1, 0, 0, 120, 0, 100, 40, 0, …]`, no panorama. The log: "picture 1
  "cloudsky" is its veil, drawn in BG2 at half over the map (RM2k: 60 %)".
* **map 8** (opaque): the same `cloudsky` as **picture 18**,
  `[18, 0, 0, 120, 0, 100, 40, 0, …]`, on a map **with a panorama**,
  `Night2`. The log has no veil line for it, only "its panorama goes
  hidden".

The lead, not measured: on map 8 the fog is not taken as the veil —by the
picture's number, or by the panorama beside it—, and what fills the
screen there is something else until the box closes.

## Log

### 2026-12-01, Hornero: opened

From taro's screenshots and words. It was first opened on the wrong map,
as [`vampires-dawn-klennar-s-fog-covers-everything-until-the-box-closes`](vampires-dawn-klennar-s-fog-covers-everything-until-the-box-closes.md),
because the line lives on Klennar's events, which teleport first; that one
is cancelled.

### 2026-12-01, Hornero: Gebirge2 too, and the panorama is what they share

taro, the same day:

> Gebirge2 (map id 12) también tiene la niebla opaca.

Map 12 shows the same `cloudsky` as **picture 1** —
`[1, 0, 0, 120, 0, 100, 40, 0, …]`, as map 10, where it plays— on a map
**with a panorama**, `Night1`; its log has no veil line either, only "its
panorama goes mode3". So the picture's number is out: of the three, the
two opaque ones (8 and 12) have a panorama and the one that plays (10)
does not. The lead, still not measured: a veil over a map with a
panorama.

### 2026-12-01, Hornero: a duplicate

Mulita found the same on 2026-11-28, on maps 8 and 12 among eight, with
its cause —the clouds pass as a veil in BG2, which a map with a panorama
holds already, so they stay the big picture that takes the map off the
screen— and a question for taro still open:
[`vampires-dawn-clouds-over-a-panorama-still-hide-the-map`](vampires-dawn-clouds-over-a-panorama-still-hide-the-map.md). taro's screenshots and words go there.

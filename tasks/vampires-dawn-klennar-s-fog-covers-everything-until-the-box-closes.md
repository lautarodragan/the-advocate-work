---
name: "Vampires Dawn: Klennar's fog covers everything until the box closes"
description: "On Klennar (map 6), at 'Quite foggy out here!', the fog is drawn opaque, with some cells in the wrong palette, and nothing else of the map shows; after the box, seconds later, the fog takes its right colours"
type: bug
game: vampires-dawn
status: cancelled
status-changed: 2026-12-01T15:46:30-03:00
created: 2026-12-01T15:42:57-03:00
assignee: hornero
agents: []
author: taro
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

The map is 6, `Klennar` (ChipSet 7, 40x60, no panorama): both texts are
in its pages. The converter's log on the ports' build of 2026-12-01
(`converter.log`) says, for it: "the pictures "Valnar1, Valnar3, Valnar2,
Valnar4, Valnar5, klennar" aren't drawn here: with their 256 tiles the map
fits no VRAM layout"; 21 graphics drawn with another's palette; 115 drawn
events against 104; the map redrawn because it does not fit the 64x32
window. Whether the fog is the `klennar` picture, or a layer that stands
in for it, is not known yet: not measured.

## Log

### 2026-12-01, Hornero: opened

From taro's screenshots and words.

### 2026-12-01, Hornero: the next map's fog works

taro, the same day, with `vampires-dawn_006.png`:

> desde la niebla, puedo caminar hasta el siguiente mapa, y ese también
> tiene niebla, pero se ve translúcida (y es jugable).

The two fogs are not made the same way, read from the dump:

* Klennar (6) shows the picture `klennar` with `ShowPicture` parameters
  `[20, 0, 160, 120, 0, 100, 100, 1, …]` —its transparent colour on—, and
  the converter's log says it is **not drawn** there ("with their 256
  tiles the map fits no VRAM layout"), with `Valnar1…5`. So the opaque fog
  taro sees on 6 is not that picture drawn wrong: what is on BG1 there is
  still to be found.
* Schauerwald (8), the next map going down, shows `cloudsky` with
  `[18, 0, 0, 120, 0, 100, 40, 0, …]`: 40 % transparency, which is the
  translucent fog that plays.

### 2026-12-01, Hornero: cancelled, it was the wrong map

taro, the same day:

> No, la niebla opaca es en otro mapa!

> En ese mapa, EV0023 te lleva a 0008:Schauerwald (011,013). Ese mapa es
> el que está con la niebla opaca.

The task goes on, with the right map in its name, in
[`vampires-dawn-schauerwald-s-fog-covers-everything-until-the-box-closes`](vampires-dawn-schauerwald-s-fog-covers-everything-until-the-box-closes.md).

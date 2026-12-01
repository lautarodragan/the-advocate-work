---
name: "Vampires Dawn: Klennar's fog covers everything until the box closes"
description: "On Klennar (map 6), at 'Quite foggy out here!', the fog is drawn opaque, with some cells in the wrong palette, and nothing else of the map shows; after the box, seconds later, the fog takes its right colours"
type: bug
game: vampires-dawn
status: draft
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

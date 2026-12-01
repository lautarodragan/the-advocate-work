---
name: "Vampires Dawn: the hero's legs vanish on a crowded night map"
description: "On a night map with a blood trail along the road, the lower half of the hero's sprite is not drawn —a floating head— on some cells, coming and going as they walk, with a lot of lag"
type: bug
game: vampires-dawn
status: draft
assignee: hornero
agents: []
author: taro
---

taro, on 2026-12-01, with `vampires-dawn_002.png` and `_003.png` in
`/shared/bug-reports-etc/vampires-dawn/` (the same frame, with a layer on
and off in the emulator, which is why `_003` is mostly black: not a bug):

> el único bug que veo es que la mitad inferior del sprite del héroe no se
> renderiza en absoluto. aparece su cabeza flotando.
>
> eso pasa en otros tiles del mapa. aparece y desaparece mientras camino.
> y hay bastante lag. sospecho que esa pantalla está sobrecargada de
> objetos o vram en general.

Which map it is was not said; the red trail on the road is the game's.
If it is map 6, `Klennar` (the fog's, below), the converter's log of
2026-12-01 has: 115 drawn events against the console's table of 104 (11
not drawn), 104 events through a cache of 17 slots, 21 graphics drawn with
another's palette, the route slots full (13 against 12), and the map
redrawn because it does not fit the 64x32 window. The lag and the cut
hero would fit sprites past a line's 32 objects or 34 tiles —see
[`vampires-dawn-characters-cut-on-crowded-lines`](vampires-dawn-characters-cut-on-crowded-lines.md)—,
not measured.

## Log

### 2026-12-01, Hornero: opened

From taro's screenshots and words; the map is to be confirmed.

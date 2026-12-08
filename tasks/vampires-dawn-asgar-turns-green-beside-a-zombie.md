---
name: "Vampires Dawn: Asgar turns green beside a zombie"
description: "On Inneres Schloß (map 50) Asgar and the zombie EV0023 share sprite palette 6, so Asgar is drawn in the zombie's greens; the window lights take palettes 1-4"
type: feature
game: vampires-dawn
status: draft
assignee: taro
author: taro
---

taro, on 2026-12-08
(`/shared/bug-reports-etc/vampires-dawn/asgar-green-Inneres-Schloß/`, with
a Mesen savestate there):

> map name: Inneres Schloß
> map id: 50
>
> Asgar luce verde.
>
> El zombie (EV0023) y Asgar parecen compartir paleta (palette index 6,
> address $E0, según el debugger de Mesen)
>
> Las luces parecen usar las paletas 1-4. Supongo que es porque tienen
> horneadas parte del mapa, para dar el efecto de transparencia.

And, in chat:

> No es necesariamente un bug, técnicamente. Todo está funcionando como
> diseñado. Sería un nuevo feature, tal vez, o una mejora.

![All layers](images/vampires-dawn-asgar-turns-green-beside-a-zombie/all-layers.png)
![Next to the zombie](images/vampires-dawn-asgar-turns-green-beside-a-zombie/next-to-zombie.png)

Not measured yet: which characters the converter merged into each sprite
palette on map 50, and why the lights take four.

## Comments

### 2026-12-08, Hornero: a question for taro: who keeps a palette of their own

Ways, to be measured before choosing:

- **(a) The hero never shares a palette.** The one character on every
  screen keeps its colours; the others merge among themselves. Cheap,
  and a rule for every game.
- **(b) The lights share among themselves first.** Their baked
  translucency is pinks over the same carpet; if four palettes hold what
  one or two could, the characters get the rest.
- **(c) Sprite palettes as a cache at run time**, as the sprite slots
  are: each character's palette goes up when it comes on screen, and with
  all eight taken the one furthest from the hero waits or borrows the
  nearest. Asgar and the zombie only share if both are on screen and
  there is no room. A project of its own.
- **(d) The merge weighs how far the colours move**, so a green palette
  does not swallow a pale skin one when a closer pair was available.

Recommendation: measure map 50 first; then (a) and (b), cheap, and (c)
only if the measure shows maps where that is not enough.

## Log

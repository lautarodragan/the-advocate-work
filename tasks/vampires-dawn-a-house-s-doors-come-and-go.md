---
name: "Vampires Dawn: a house's doors come and go"
description: "On Shannar (map 15) the blue-roofed house's doors (EV0031 and its mirror) vanish and come back depending on where the hero stands, both at once at times"
type: bug
game: vampires-dawn
status: doing
author: taro
assignee: calandria
agents: [Calandria]
---

taro, on 2026-12-07 (`/shared/bug-reports-etc/vampires-dawn/2026-12-07-shannar-new-bugs/missing door/bug.txt`, frames 115969 to 115980: gone in 115974, back in 115975):

> desaparece y aparece dependiendo de dónde estés parado en el mapa. [...]
> no veo tantos eventos en la misma línea, al menos no en el editor. las
> dos puertas de ese edificio parecen tener el mismo gráfico, invertido
> horizontalmente. tal vez podríamos usar el mismo sprite, con el bit de
> flip horizontal? [...] en algunos casos, desaparecen ambas. si fuera por
> un límite de la capa de objetos, lo lógico sería que desaparezcan
> pedazos de 8x8.

Whole doors vanishing, not 8x8 slivers, points at the event window of
the RAM or the OAM's 128 objects rather than the 34 tiles a line.

![Both doors missing](images/vampires-dawn-a-house-s-doors-come-and-go/both_doors_missing.png)

## Log

### 2026-12-07, Hornero: opened

From taro's reports of 2026-12-07, played on the build of the-advocate
`b1db0d13` and the ports `9e3e9a93` up to the execution in Shannar.

### 2026-12-07, Hornero: taken for Calandria

With the other graphical ones of the same day, after or beside the
functional ones (taro's): cheap ways first —what could leave the object
layer to make room—, before anything that changes how characters move.

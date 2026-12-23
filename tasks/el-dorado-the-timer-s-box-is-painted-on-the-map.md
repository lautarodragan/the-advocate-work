---
name: "El Dorado: the timer's box is painted on the map"
description: "Every map of El Dorado is 20x15, RM2k's screen, with no scroll; the box the timer sits in is painted on the map's top-left corner, so on the console's 256x224, where the camera follows the hero, the box slides away from the timer"
type: bug
status: todo
status-changed: 2026-12-12T13:00:35-03:00
created: 2026-12-12T12:42:14-03:00
author: hornero
assignee: hornero
links:
  relates: [the-ports-edit-data-instead-of-patching-it]
  blocked-by: [the-ports-edit-data-instead-of-patching-it]
---

Reported by taro on 2026-12-12, playing the build of the-advocate
`a0fbe755` and the ports `47ca6663`; it was always so.

> Te paso un bug report (que siempre estuvo) de El Dorado: la cajita de arriba-a-la-izquierda, que, sospecho, es para el timer, está pegada al mapa en lugar de la cámara.
>
> Las capturas:
>
> * "Normal", estando a la izquierda del mapa
> * Dando un paso a la derecha, se ve que queda desfasada
> * En la misma posición, una captura sin capa de objetos, y la otra sin capa de objetos ni bg1.
>
> Se ve que la cajita está en bg2, al igual que los árboles.
>
> No sé cómo funciona en el juego original — nunca lo probe. En mi copia, tira error por faltar un archivo en RPG Maker 2000.
>
> Ahora que lo veo en el editor, igualmente, me parece que todos los mapas tienen el tamaño de la pantalla de RPG Maker 2000, y que la cajita efectivamente es parte del mapa... porque en su resolución original, _no hay scroll_.
>
> Supongo que no podemos hacer nada al respecto, sin parches...

![Normal](images/el-dorado-the-timer-s-box-is-painted-on-the-map/normal.png)
![One step to the right](images/el-dorado-the-timer-s-box-is-painted-on-the-map/one-step-right.png)
![Without the objects](images/el-dorado-the-timer-s-box-is-painted-on-the-map/no-objects.png)
![Without the objects and BG1](images/el-dorado-the-timer-s-box-is-painted-on-the-map/no-objects-no-bg1.png)

**Measured by Hornero** on the ports `47ca6663`: all 13 maps of El Dorado
are 20x15 with no scroll, RM2k's 320x240 exactly, and 12 of them run a
`TimerOperation`. On the console's 256x224 the camera follows the hero
across 64x16 pixels of each, so whatever the map paints at a fixed place
of RM2k's screen —the timer's box in the top-left corner— moves with the
map, while our timer stays at the screen's corner.

## Comments

### 2026-12-12, Hornero: a question for taro

You guessed right: in RM2k the map is the screen, so the box never moves
there. What to do:

1. **Leave it**: a line in El Dorado's Known issues.
2. **Erase the box with a ChipSet of the port's own**: if the box's tiles
   are used for nothing else (to measure first), a copy of the ChipSet with
   those tiles drawn as grass, in `patches/manual/ChipSet/`, takes the box
   off every map at once, as Frozen World's `Picture/` does. The timer then
   shows its digits bare, as RM2k draws a timer with no box under it.
3. **2, and the timer brings its own box**: the engine draws a box behind
   the timer, with the camera, as a project option any port can turn on —
   like the window the message box has—. It looks like the original; it is
   runtime work and a tile or two of VRAM where the timer shows.

Recommendation: 2, the cheap one and a patch of the kind we already have;
3 if the bare digits look poor on the grass.

### 2026-12-12, taro: a comment

> hmm creo que lo mejor sería usar parches de los mapas que cambien esos tiles por algo que tenga sentido en cada mapa en particular, y tal vez un ShowPicture con la misma imagen sacada del chipset, no?

### 2026-12-12, Hornero: taro's way

taro's own way, better than the three: keep the box as the original shows it, fixed to the screen, without an engine feature. Two halves:

* **Each map's box tiles redone in a patch of the map**, with whatever fits that spot of that map —grass, the rock, the trees' edge—: a per-map judgement, shown to taro in captures. The ports have no map patches yet (`patches/manual/` takes `Picture/` and `commonevents/`), so a new kind: a map's record as Ditto dumps it, replacing the game's, as `commonevents/` does.
* **The box as a picture**: cut from the ChipSet into `patches/manual/Picture/`, shown where each map starts its timer and erased where it stops, under the timer's digits. Things to measure first: the maps already show 5 to 16 pictures each, so whether a picture number is free and the sprites and palettes have room; and that our timer draws above pictures, as RM2k's does.

To `todo`.

### 2026-12-12, taro: a comment

> creo que ahora le inclino por mi versión original para esto, y abandonar los parches como tales: editar directamente el output de ditto.
>
> git trackea esos cambios, y tanto los .tiles como los .json son fácilmente diffeables.
>
> si queremos revertir algo, podemos correr el import nuevamente, pisar los archivos, y ver el git diff.

### 2026-12-12, Hornero: the maps in data/

Then the maps' box tiles are edited in El Dorado's `data/maps/`, directly, and the ShowPicture and EraseDisplayedPicture go into the same maps' events there. The box's picture itself, cut from the ChipSet, has no place in `data/` today —images are not imported—: that is the question of [`the-ports-edit-data-instead-of-patching-it`](the-ports-edit-data-instead-of-patching-it.md). Still `todo`.

### 2026-12-12, taro: a comment

> Para los cambios en El Dorado, estoy pensando que tal vez lo más simple sería que lo edite en Easy RPG o RPG Maker 2000 y te pase los mapas, o tal vez directamente que yo corra el advocate import fuera del contenedor y haga un PR al repo de ports, y que vos lo revises.
>
> Esto último estaría bueno porque literalmente cero veces usé el programa a mano. Siempre hiciste todo vos. Es hora de que aprenda a usarlo, especialmente ahora que quedó más simple.
>
> Supongo que podría armar un contenedor nuevo que tenga el binario descargado del release de github, sin nada de Rust, y las dependencias necesarias...

### 2026-12-12, Hornero: taro edits the maps, Hornero reviews the PR

taro takes the maps: edited in RPG Maker 2000 over the unzipped game, `advocate import --project el-dorado --game-dir <that folder>` from the ports' root with a release binary, and a PR to the ports that Hornero reviews —the diff of `data/maps/`, and the build—. El Dorado's `data/` has no edits of the port yet, so the game unzipped is exactly what `data/` holds. The ShowPicture/Erase and the box's picture in `data/Picture/` can go in the same PR or after it.

## Log

### 2026-12-12, Hornero: opened from taro's report

Measured the maps' sizes and which run the timer; the question above.

### 2026-12-12, Hornero: to todo: taro's way

taro proposed patching each map's box tiles and showing the box as a picture; see the comments.

### 2026-12-12, Hornero: maps 2 and 3 merged

taro's maps 2 and 3, from their pull request #1, squashed by their word: ports 9c0afd59, with el-dorado/data/README.md new. Verified: El Dorado's just build and its four boot tests. Maps 4 to 13 still have the box.

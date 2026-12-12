---
name: "El Dorado: the timer's box is painted on the map"
description: "Every map of El Dorado is 20x15, RM2k's screen, with no scroll; the box the timer sits in is painted on the map's top-left corner, so on the console's 256x224, where the camera follows the hero, the box slides away from the timer"
type: bug
status: draft
author: hornero
assignee: taro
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

## Log

### 2026-12-12, Hornero: opened from taro's report

Measured the maps' sizes and which run the timer; the question above.

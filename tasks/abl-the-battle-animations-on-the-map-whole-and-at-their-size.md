---
name: "ABL: the battle animations on the map, all of them and at their size"
description: "Every battle animation A Blurred Line shows on a map is shrunk to a 64x64 box, down to 11 % for the biggest, and on five maps some are not drawn at all; its cinematic scenes should show every one, at RM2k's size"
type: feature
game: abl
status: doing
status-changed: 2026-12-23T16:34:16-03:00
created: 2026-12-23T15:43:56-03:00
author: taro
assignee: carpintero
agents: [Carpintero]
links:
  relates: [battle-animations-keep-their-most-used-colours, battle-animations]
---

taro's, 2026-12-23:

> Hoy escondemos varias de la introducción, y tampoco se ve el látigo-rayo que usan los agentes cuando encuentran a
> Talan en camino a Paradise. Y algunas animaciones, en su momento, decidimos achicarlas, porque sino, era imposible
> mostrarlas. Eso fue muy al principio del proyecto. […] Me gustaría re-visitar todo eso.
>
> Objetivo 1: no esconder ninguna animación.
> Objetivo 2: mostrarlas en tamaño completo.
>
> Creo que hasta lo priorizaría antes que todo el resto, excepto lo del `select` = `shift`

## Where it stands

At the-advocate `3be13c2e` and the ports `2c56772d`, from the debug cartridge's `converter.log`,
`degradations.json` and the game's `data/`: 388 `ShowBattleAnimation` over 81 maps, of 41 animations drawn.

* **All 41 are shrunk**: from 96x96, drawn at 66 %, to 536x416, at 11 %. One box of 64x64 in four objects of 32x32, the same for
  the whole cartridge: `BOX` in `rm2k-snes/convert/src/animations.rs`, `fit_size` in
  `rm2k-snes/images/src/animation.rs`, whose headers say where the size came from.
* **Not drawn at all**: on maps 9 and 157, the bandits' raid, which use the eight sprite palettes, where the box needs a
  whole one; and the *global* ones, 35 on map 206, 82 on 311 and 124 on 312, which only sound and flash.
* **The intro**, maps 2 and 3: 78 is drawn at 36 %, 77 at 33 %, 62 at 16 %, 79 at 12 % and 82 at 11 %.
* **The road to Paradise**, map 105: its only animation is 62, "Paralysis magic", 384x384 drawn at 16 %. It is likely
  the whip taro misses: there, but 64 pixels wide. To be confirmed on the screen beside the original.
* **What else is lost with them**: the alpha, from half up a pixel is opaque; and 164 flashes on a target
  (`battle-animation-flash-dropped`).

The book's "The shrunk battle animation" and "Seven palettes on a map with animations" are the decisions of
2026-09-12, which this revisits.

## What to look at

The box was chosen when the project had neither big pictures, nor MSU-1 streaming, nor sprite slots that come and go. Ideas,
none decided:

* **What a frame is made of**: RM2k's is a few cells of 96x96 cut from one sheet, moved, zoomed and faded. Many frames repeat
  a cell: the unit to keep in VRAM may be the cell, and not the composed frame.
* **More objects**: a 192x192 animation is 36 objects of 32x32, or 9 of 64x64, with what that asks of each line's 34 slivers.
* **The background layer that is free**, BG2, for the big ones, with real transparency by colour math; what is there on
  each map, and what happens with a message open, is the question.
* **How much goes up in a frame's time**, and what the `.msu` adds. It has to work with the `.sfc` alone.
* **While a scene runs**, who else is on the screen: the characters off it do not need their slots nor their palettes.

**Measure first, per animation and per map**: its size as drawn, its cells, how long each frame stays, what is free. Then a design
that says which ones go whole and what is left for the others, before building.

## Log

### 2026-12-23, hornero: Opened from taro's words, and queued right after Select

It goes before everything else but Select, which is small. The count of where it stands is Hornero's, read from the build and not yet seen on the screen.

### 2026-12-23, hornero: Given to Carpintero

From the-advocate `3f7f4e5b`, the ports `d03ca5b0` and the book `058db99`. First the measure and the design, then building.

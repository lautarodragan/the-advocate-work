---
name: "A picture with a few colours too many is not drawn at all"
description: "When a map's sprite palettes leave a picture one palette short, Wally drops the picture whole instead of giving up a few of its colours: Vampires Dawn's map 88 runs 46 seconds of fading red words over a screen with nothing on it"
type: bug
status: todo
status-changed: 2026-12-13T15:26:54-03:00
created: 2026-12-13T15:17:46-03:00
author: hornero
agents: [Hornero, Hurón]
links:
  relates: [a-picture-cannot-share-a-palette-with-the-map-s-characters, a-small-picture-s-move-past-255-frames-is-not-done]
---

Reported by taro on 2026-12-13, playing Vampires Dawn on the build
the-advocate `eabf6343`, ports `7d717e32`:

> Map 0088 "Valnarbalkon", event 0003 "EV0003" at (3, 10)
>
> Llega a mostrar el "I'm cursed for all eterny !"
>
> No dije nada. Creo que el problema son los ShowPicture. Dejé corriendo
> el emulador con fast-forward, con el auto-fire-a apretado, y
> eventualmente pasó al siguiente ShowMessage, "Maybe I should flee?"...
>
> No impide avanzar el en juego. Creo que me dio esa impresión porque son
> varias imágenes, y cada una tiene un MovePicture de 5s, sumado a los
> Wait 1s entre cada una. 4 ShowPictures + waits ~= 46s.
>
> Por qué no mostramos ninguna de esas imágenes?

**Why, from the build.** Vampires Dawn's `build/release/converter.log`:

    map 88: WARNING, the pictures "Geboren, verspottet, wieviel, untot"
    aren't drawn here: the map uses 5 sprite palettes and the battle
    animation's box one and they need 3 more

The four are 300x100 red words on black, shown one at a time and faded in
and out with `MovePicture`. At 15 bits they have 31, 31, 31 and 32
colours, 34 between them: three palettes of fifteen. The map leaves two.
Calandria's lending
([`a-picture-cannot-share-a-palette-with-the-map-s-characters`](a-picture-cannot-share-a-palette-with-the-map-s-characters.md))
does not reach it either: it lends free entries of one character
palette, and these need more than one palette's worth.

**How common.** The ten ports' `release` logs, on the same build, have 62
warnings of this kind ("the map uses N sprite palettes … and they need N
more"). 38 are one palette short and 12 are two short. Most of Vampires
Dawn's are the five `Valnar` portraits on maps with seven character
palettes and the box. The ones about VRAM ("fits no VRAM layout") are a
different limit and are not counted here.

**What changes if it is fixed.** Something is drawn where today nothing
is. But every fix costs something you can see or choose, so this is
taro's call.

## Comments

### 2026-12-13, Hornero: a question for taro

How to draw a picture when the palettes left are one or two short.

1. **Fewer colours**: Adeleine merges the picture's closest colours until
   they fit the palettes the map leaves, and the build says how many it
   merged. On map 88 that is 34 shades of red brought down to 30, which
   should not be seen. On a portrait one palette short it is 15 colours
   brought down to 12, which may be. A cap could stop it from merging too
   much and drop the picture instead.
2. **Share the box's palette**: a picture uses the battle-animation box's
   palette on maps whose events never show both at once. That gains at
   most one palette. It fixes the portraits that are one short, but not
   map 88, and it needs the converter to prove the two never meet.
3. **Leave it**: a picture that does not fit is not drawn, as today.

I recommend **1**, with a cap measured on the ports. It is the one that
reaches map 88. Before choosing the cap, it would show the merged
portraits side by side with the originals.

### 2026-12-13, taro: 1

> Vamos con la 1.

### 2026-12-13, Hornero: noted

Option 1, fewer colours, with a cap measured on the ports. In todo until it is launched.

## Log

### 2026-12-13, hornero: To todo

promoted by Hornero: taro chose 1 (fewer colours, with a measured cap).

### 2026-12-19, Tijereta: Two limits found while measuring another task

At the-advocate `331d05ac`, over the thirteen ports: 102 maps now fail for
palettes.

* **Map 88 is not rescued by fewer colours alone.** Its four pictures are 448
  tiles, the characters' blocks take the first 128 of the sprite bank and the
  battle animation's box 64 more: 640 of the 512 tiles objects can name. With
  two palettes, only the first two sentences go in (built and checked). All
  four would also have to take turns in the same tiles. And once drawn they would stay invisible until
  [`a-small-picture-s-move-past-255-frames-is-not-done`](a-small-picture-s-move-past-255-frames-is-not-done.md)
  is fixed: each fades in for 300 frames.
* **95 of the 102 have no palette free**, so there is none to merge a picture
  down to: its colours would have to go in a character palette's free entries.
  Of those one palette short with 192 tiles or fewer, which are the likely
  ones to fit, 25 are Vampires Dawn's, 6 Ib's, 2 The Way's, 1 Zounds' and 1 The
  Longing Ribbon's.

### 2026-12-22, huron: Fewer colours are in; map 88 lacks tiles

Branch `huron-pictures`, with
[`a-picture-reduced-to-fifteen-colours-keeps-the-most-used-ones`](a-picture-reduced-to-fifteen-colours-keeps-the-most-used-ones.md):
a map's pictures now go in as many palettes as its characters leave, down to one, with their colours chosen
together. It has no cap: five of Valnar's portraits in a single palette are still nearer the file than
`main` drew them with more.

**What this task asked about map 88 is not fixed**: its four words get their palettes and are left out for
tiles, as Tijereta measured on 2026-12-19. What is left here is that: the four taking turns in the same tiles.

### 2026-12-22, hornero: In main

the-advocate `4d296312`, ports `45ac15e9`, with the merged tree checked whole: `just test` 41, lint, boot 337, A Blurred Line 660, the test game 2573 and the digit's two goldens after, crates adeleine, wally, images, convert and mapdata

---
name: "A battle animation whose cells are all half transparent is not drawn"
description: "ABL's 142, the tutorial's detect aura on map 58: every cell at 50 %, under the half a pixel is drawn from"
type: bug
game: abl
status: draft
status-changed: 2026-12-23T18:08:14-03:00
created: 2026-12-23T18:08:14-03:00
author: carpintero
assignee: carpintero
agents: [Carpintero]
---

Found while building [`abl-the-battle-animations-on-the-map-whole-and-at-their-size`](abl-the-battle-animations-on-the-map-whole-and-at-their-size.md).

## What is seen

On ABL's map 58 the tutorial shows battle animation 142, `AuraTutorialDETECT`, on events 2 and 3. The original draws a translucent aura. The console draws nothing: its sounds and flashes play, as the compiler keeps them.

## Why

Every cell of 142 has transparency 50, which `rm2k-render` gives an alpha of 127. A console object is opaque or not there, so a pixel is drawn from half its alpha, `ALPHA_MIN` = 128 in `rm2k-snes/convert/src/animations.rs` of the-advocate: 127 is under it, and `rm2k_snes_images::animation::convert` answers that nothing of it is drawn.

Until the-advocate `97f3466a` the cartridge did carry it, by accident: shrunk to 44 % into the 64x64 box, the filter's ringing pushed a few pixels over 127, and the box showed a thin cross and stray dots on five of its 26 frames —the golden `animation-frames-142` that the ports' `01a5a4a5` removed—. At its size no filter runs.

In the RTP's database eight more are all at 50 % or more —23, 30, 31, 43, 57, 59, 100, 110—; ABL shows none of them on a map.

## What the fix would be

Not decided: see the question. A way that needs no choice was not found: drawing it opaque covers the characters it is an aura around.

## Comments

### 2026-12-23, Carpintero: a question for taro

ABL's animation 142 —the tutorial's detect aura, map 58— is 50 % transparent in every cell. The console has no half transparent object without colour math, so today nothing of it is drawn; before, by accident, a thin cross on five frames. What should an animation that is all half transparent do?

1. **Drawn opaque**: a pixel is drawn from an alpha of 127, so exactly half counts as there. The aura shows, solid, and covers what it is around. It also draws the pixels at exactly half of every other animation, which moves their goldens a little.
2. **Dithered**: where the whole animation is half transparent, one pixel in two is drawn, in a checkerboard. Through a CRT or a filter it reads as translucent; raw, as a mesh.
3. **With colour math**: the animation's objects blend with the map. Closest to the original, and the most work: it needs the map not to use colour math for something else.
4. **Left as it is**: not drawn; it stays in the port's known issues.

Recommended: 2, looked at through the NTSC filter first, since it needs nothing from the map; 3 if it reads badly. I have not seen either on the screen.

### 2026-12-23, taro: not known

In the chat, on this and on the size against the frames:

> Respecto a la semitransparencia y el tamaño vs fps: no lo sé. Es difícil... imagino que en algunos casos una puede ser
> más importante que la otra, dependiendo de la escena. En escenas violentas o rápidas, seguramente la fluidez sea más
> importante (el choque en auto en ABL, las explosiones en el emitter room — todo acción), pero tal vez alguna escena en
> algún juego requiera que la animación esté a tamaño completo por estar diseñada para alinear con el mapa o ciertos
> NPCs...

### 2026-12-23, hornero: to be tried, and shown

It cannot be chosen without seeing it, and nobody has. The dithered one and the opaque one are tried on ABL's 142 and on the flame of 78 that fades, through the NTSC filter and raw, beside the original; the captures come back here and the question with them.

## Log

### 2026-12-23, hornero: the same rule leaves outlines on the frames that fade

Seen when merging, in `/shared/captures/2026-12-23-abl-battle-animations/`: on map 2 the last frame of 78, the punch's flame, fades to half in the original, and the console draws only a thin outline of it. It is the same ringing of the filter that drew 142's cross: 78 is shrunk to 85 % there, and only the edge goes over 127. So whatever is chosen here is for every half transparent cell, not only for an animation that is all of them, and the outline goes with it.

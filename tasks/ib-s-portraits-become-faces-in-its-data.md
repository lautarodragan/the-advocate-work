---
name: "Ib's portraits become faces in its data"
description: "A first option for Ib's dialogue: a one-off script turns its 49 icon_* portraits into four FaceSets at 48x48, and each ShowPicture of a portrait before a message into a ChangeFaceGraphic, so the map stays on screen and every line has its face in the System's window"
type: feature
status: doing
author: taro
agents: [Hornero, Mulita]
game: ib
assignee: mulita
links:
  relates: [a-message-s-pictures-drawn-over-the-map, ib-the-dialogue-box-and-its-portraits-are-not-drawn]
---

**Why**: Ib shows each speaker as a picture: `icon_*`, 49 of them, 72x71,
up to 256 colours each. It frames the box with another picture, `waku`,
`waku2` or `waku3`, at 320x80 with 17 colours. Its message window is
transparent, with a blank face. On the console the map goes black while a
message is up, and the portrait is drawn on BG1 or not at all; see
[`ib-the-dialogue-box-and-its-portraits-are-not-drawn`](ib-the-dialogue-box-and-its-portraits-are-not-drawn.md).

**What taro proposed** (2026-12-16) is an edit of the port's `data/`, made
once by a script:
- the portraits, reduced to 48x48, into four FaceSets of 16 faces each;
- each `ShowPicture` of a portrait becomes a `ChangeFaceGraphic` before
  its message;
- common event 2, "Window Appear", loses its blank face, its transparent
  window and its `waku`.

**What is lost**: the portraits lose more than half of their area, and
the face sits inside the System's box, not beside it in its golden frame.

**Done when**:
- `data/` carries the edit, and its why is in `data/README.md`;
- the script reports every portrait it could not turn into a face, such
  as one picked by a variable, and that list is in the task;
- the first minute is captured beside the original.

**Before doing it**, see
[`a-message-s-pictures-drawn-over-the-map`](a-message-s-pictures-drawn-over-the-map.md):
if the engine can draw the original's portrait and frame, this edit is
work thrown away.

## Log

### 2026-12-16, Hornero: Opened from taro's proposal

taro, in chat, on Ib's portraits:

> Oki. Lo más primitivo que se me ocurre es reconocer estos casos estáticamente, que parece que ya tenemos esa data, y convertirlos en un ShowMessage con cara... y eso debería casi ser simplemente un reemplazo de los ShowPicture de la cara por la cara correcta; y armar el FaceSet a partir de estas imágenes, reduciendo su tamaño. 
> Creo que eso debería "resolverlo", no? Es un parche, toca el juego y no el motor, pero me interesa saber si es una primera opción.
> Quiero explorar la posibilidad de mostrar la cara de la misma forma que se hace en el juego original, igualmente. Si es factible sin perder por otro lado, me interesa hacerlo.

### 2026-12-16, Hornero: Taken for Mulita: Map0001 first

taro, in chat:

> hmm hagamos ambas, en paralelo, ahora: la medición, sin tocar código, y el cambio de en /data, solo para el Map0001, así puedo darme una idea de cómo queda. ambas son buenas soluciones para tener en varios juegos.

So this first piece is Map0001 alone, for taro to see how it looks; the rest of the game waits for what taro thinks of it.

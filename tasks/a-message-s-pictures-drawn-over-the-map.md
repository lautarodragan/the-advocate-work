---
name: "A message's pictures drawn over the map"
description: "Ib, Unterwegs in Düsterburg, Desert Nightmare and Alter Aila frame their messages with pictures: a box and a portrait. To measure whether the engine can draw them as the original does: the frame as the message window's own graphic on BG2, and the portrait as sprites over the map while the message is up, borrowing sprite palettes"
type: feature
status: doing
author: taro
agents: [Hornero, Cardón]
assignee: cardon
links:
  relates: [ib-s-portraits-become-faces-in-its-data, ib-the-dialogue-box-and-its-portraits-are-not-drawn, unterwegs-in-dusterburg-the-message-window-is-two-pictures]
---

**Why**: taro wants to explore showing the portrait as the original does
(2026-12-16), if it costs nothing elsewhere.

Four surveyed or ported games frame their messages with pictures:
- **Ib**: `waku*` is 320x80 with 17 colours; the `icon_*` portraits are
  72x71 with up to 256 colours. See
  [`ib-the-dialogue-box-and-its-portraits-are-not-drawn`](ib-the-dialogue-box-and-its-portraits-are-not-drawn.md).
- **Unterwegs in Düsterburg**: `xrahmen` and `xfarbe`. See
  [`unterwegs-in-dusterburg-the-message-window-is-two-pictures`](unterwegs-in-dusterburg-the-message-window-is-two-pictures.md).
- **Desert Nightmare** and **Alter Aila**: the same pattern; their drafts
  are linked from those two.

Today such a picture either takes BG1, so the map goes black, or is not
drawn at all.

**The idea to measure** has two parts:
- **The frame** becomes the message window's graphic, on BG2, where our
  window already lives. Ib's frame fits one 16-colour palette.
- **The portrait** is drawn as sprites over the map while the message is
  up: about 80 tiles at 4bpp, and 2 or 3 sprite palettes, borrowed from
  the characters for as long as the message lasts.

**What to measure**, before any code:
- For each of the four games, on how many maps the portrait fits: VRAM,
  and sprite palettes with the characters' palettes lent or not.
- How a 256-colour portrait looks in 15, 30 and 45 colours, side by side
  with the original, left in `/shared/captures/`.
- How the frame would reach the window: what a game's data says, and how
  the converter would recognise the pattern without knowing the game.
- What it costs at run time when a message opens and closes.

Then a question for taro, with what each option keeps and loses.

## Log

### 2026-12-16, Hornero: Opened from taro's proposal

taro, in chat, on Ib's portraits:

> Oki. Lo más primitivo que se me ocurre es reconocer estos casos estáticamente, que parece que ya tenemos esa data, y convertirlos en un ShowMessage con cara... y eso debería casi ser simplemente un reemplazo de los ShowPicture de la cara por la cara correcta; y armar el FaceSet a partir de estas imágenes, reduciendo su tamaño. 
> Creo que eso debería "resolverlo", no? Es un parche, toca el juego y no el motor, pero me interesa saber si es una primera opción.
> Quiero explorar la posibilidad de mostrar la cara de la misma forma que se hace en el juego original, igualmente. Si es factible sin perder por otro lado, me interesa hacerlo.

### 2026-12-16, Hornero: Taken for Cardón: a measurement, no code

taro, in chat:

> hmm hagamos ambas, en paralelo, ahora: la medición, sin tocar código, y el cambio de en /data, solo para el Map0001, así puedo darme una idea de cómo queda. ambas son buenas soluciones para tener en varios juegos.

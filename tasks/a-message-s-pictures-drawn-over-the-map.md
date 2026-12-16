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

### 2026-12-16, Cardón: The four games' message pictures

Measured at the-advocate `c4dc5f6c` (tools as installed) and the ports
`6582378a`, from each game's dump: Ib's and Desert Nightmare's `data/`,
Unterwegs in Düsterburg (UiD) dumped from Chajá's retouched copy,
Alter Aila (AA) from Calandria's crutched copy, each with the survey's
`advocate.toml` from the branches `chaja-uid` and `calandria-alter-aila`.
Throwaway scripts in `~/scratch/cardon/msgpics/`: `scan.py` (which
pictures come before a message, and the maps that reach them, a page's
own or through a `CallEvent`), `imginfo.py` and `nineslice.py`.

#### The pictures that frame a message

| game | frame | its fill | portrait | maps that show them |
|---|---|---|---|---|
| Ib | `waku`, `waku2`, `waku3`: 320x80, box from x 80, 15 colours at 15 bits, a clean 9-slice (2–3 distinct columns along each edge), black inside | the frame's own black | `icon_*`: 46 used of 49, 72x71, opaque, 135–233 colours at 15 bits (256 in the file); at (40, 200), left of the box | 86 of 146 maps; 2,235 `ShowPicture`s of a portrait, all but 4 right before a message; up to 19 distinct portraits on one map, 6 the median |
| UiD | `xrahmen` (and `-klein`, `-schmal`): 320x80, a gold bevelled frame, 93 colours at 15 bits, not a clean 9-slice (24 distinct columns on the top edge: a light gradient) | `xfarbe`: a dark green texture, 10 colours at 15 bits, shown at 25% transparency | none: faces, `ChangeFaceGraphic`, 19,110 of them | 307 of 356 maps, all through common events 34–41 |
| Desert Nightmare | `TextboxRahmen`, 320x84, 17 colours | `TextboxInnen`, black, 6 colours | none: faces | **already the window**: Hurón's port edit of 2026-11-21 (task `desert-nightmare-own-message-frame`) |
| AA | `MsgBoxFrame`, 305x75, 23 colours, two compartments —a face box and the text box—, so not a 9-slice; `…Double` for two speakers | `MsgBoxBack`, scan lines, 2 colours, at 30% transparency | `Pic-Msg*`: 24 used of 47, **48x48**, 8–29 colours, at (280, 200), right of the box | frame on 176 of 302 maps (78 from their own pages); portraits on 126 maps, 705 `ShowPicture`s, up to 13 distinct on one map, 2 the median |

UiD, DN and AA fade the frame in and out with `MovePicture` (0.2–0.3 s);
Ib shows and erases it at once. AA's and UiD's fills stay translucent.

On the console a screen picture is scaled to four fifths across and
fourteen fifteenths down (`Screens::place` in rm2k-snes-images): Ib's
portrait lands as **57x66** at (3, 154), AA's as **39x45** at (204, 164).
Cut as the converter cuts pictures (32x32 objects, a sparse block as
8x8 ones; `as_cells` in rm2k-snes-convert's `pictures.rs`), Ib's is four
32x32 objects and eight 8x8 ones, **72 tiles**, 80 rounded to the bank's
rows; AA's two 32x32 and six 8x8, **38 tiles**, 48 rounded.

### 2026-12-16, Cardón: A portrait at 15, 30 and 45 colours

Side by side in `/shared/captures/2026-12-16-message-pictures/`
(`ib-portraits.png`, `aa-portraits.png`, and the README says each
column). Adeleine unchanged, driven from a throwaway crate with a path
dependency on `snes/adeleine` (`~/scratch/cardon/msgpics/quant/`), on the
portrait scaled to the console's size and taken to 15 bits.

* **15 colours the way the converter reduces a picture today**
  (`keep_most_used`: black and the 14 most used) **is not good enough**:
  Mary's blue eyes and Ib's red ones go —too few pixels to be among the
  most used— and the skin flattens into one colour.
* **15 colours with `merge_least_visible`** —what the backdrops and the
  battlers already use— keeps the eyes and the skin's shading: a little
  coarser than the original, recognisably the same. One sprite palette.
* **30, one palette of 15 per 8x8 tile** (`reduce_colors`, two palettes):
  hard to tell from the original at the console's size. 45 adds little
  over 30.
* **30 and 45, one palette per 32x32 block**: close to the 8x8 ones; a
  block that holds both eyes and hair has to share, and Mary's eyes go a
  shade greyer.

So the portrait needs **one sprite palette** if the converter reduces it
with `merge_least_visible` instead of `keep_most_used`, and two for a
look close to the original. Alter Aila's portraits have 8 to 29 colours
in the file, so 30 is lossless before the scaling; at 15 with
`merge_least_visible` they lose almost nothing.

---
name: "Ib's portraits become faces in its data"
description: "A first option for Ib's dialogue: a one-off script turns its 49 icon_* portraits into four FaceSets at 48x48, and each ShowPicture of a portrait before a message into a ChangeFaceGraphic, so the map stays on screen and every line has its face in the System's window"
type: feature
status: done
status-changed: 2026-12-17T01:47:39-03:00
created: 2026-12-16T18:19:39-03:00
author: taro
agents: [Hornero, Mulita]
game: ib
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

### 2026-12-16, Mulita: Map0001's portraits are faces

Branch `mulita-ib-faces` of the ports, from 6582378a; the-advocate c4dc5f6c, global tools.

A one-off script, not committed —only its output is, as the ports' rule
says—, in two parts:

- **The faces**: all 49 `icon_*`, reduced to 48x48 (Lanczos) and to 15
  colours each, into `ib/data/FaceSet/icons1.png` to `icons4.png`, 16 to a
  sheet in the order of their names: `g1`–`g17` (no `g13`) in `icons1`;
  `g18`–`g22`, `ibm1`–`ibm5`, `ibp1`–`ibp5` and `m1` in `icons2`; `m2`–`m17`
  in `icons3`; `marvel` in `icons4`. A plain quantizer (median cut or
  libimagequant) spent the 15 colours on skin and hair and turned Mary's
  blue eyes grey: a second pass weights the pixels the first got most
  wrong, and the eyes come back. Index 0, the colour key, is a magenta no
  face uses: the portraits are opaque, as their pictures were.
- **The pages of Map0001**, between a call to common event 2 and one to 3:
  the call to 2 becomes `MessageOptions [0, 2, 0, 0]` —opaque, bottom—;
  each `ShowPicture` 11 of an `icon_*` becomes `ChangeFaceGraphic` of its
  face; each message loses its empty first line and its lines their
  leading space, room the frame and the portrait needed. The call to 3
  stays: it takes the face away and leaves the window opaque. Common
  events 1, 2 and 3 are not touched. The JSON is written with a Python
  copy of Ditto's `pretty`, checked byte for byte against all 165 files
  of the dump before using it.

Map0001: 29 calls to Window Appear, 55 portraits as faces, 59 messages
without their empty line.

#### What the script did not convert

On Map0001, no portrait. It left two messages as they were, both narration
in EV0016 page 1 (the ending at the gallery's exit): `.....?` and
`There's a lighter in your pocket...`. They follow a branch that called
Window Appear and jumps to a label without Window Erase, so the script saw
them "inside the window"; at run time that branch never reaches them, and
they are shown with no face, as in the original. Nothing on Map0001 picks
a portrait by a variable, and no portrait is shown outside 2 and 3.

### 2026-12-16, Mulita: Captured beside the original; the boot suite green

Ports commit 16f3ef18 on `mulita-ib-faces` (`main` merged: it had not moved).

`just build` in `ib/` (no tracks): 52 free data banks, the tightest bank 1
with 757 B left. Played in snes9x through the harness from the title to
the first control on map 1: every line has its face, the map stays on
screen. In `/shared/captures/2026-12-16-ib-faces/`, the original's line
beside the cartridge's, every frame of map 1, and the four FaceSets.

What is lost: the portrait is 48x48 where it was 72x71, less than half
its area, and 15 colours; it sits inside the System's window, at its
left, instead of beside the box in its own golden frame; the box is the
System's, not `waku`.

Tests: Ib's four boot tests (boot, the debug screen's two, the title
first), then the root's boot suite, 277 tests with 2 processes: green.
Each game was built one at a time with its own `just build` and pytest
run directly with `-n 2`, instead of `PROCESSES=2 just boot`, whose
`build` builds all eleven at once. Run that way the audit core was not
in the environment and `test_the_faces_cells_go_up_inside_the_vblank`
(Zounds) was red for that alone; with `AUDIT_CORE` as `machine.just`
gives it, green. No golden moved. No test looks at map 1's dialogue: Ib's
cases stop at the first map, 2.

### 2026-12-16, Hornero: The converter will do it instead

taro chose that advocate does this for every game with the pattern (a-message-s-pictures-drawn-over-the-map, option 1). So the rest of Ib's maps are not edited by hand, and Map0001's edit is undone when the converter does it.

### 2026-12-17, Hornero: Closed

taro, in chat:

> La posible de Ib está bien. Y el lag del tint dentro de la casa también está resuelto. Las otras: no les presté atención, pero si con las capturas que te pasé alcanza, podemos cerrarlas.

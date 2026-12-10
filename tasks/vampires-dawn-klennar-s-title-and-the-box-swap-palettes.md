---
name: "Vampires Dawn: Klennar's title and the box swap palettes"
description: "With the title and Valnar's box up together, one or the other is drawn in the other's palette 0: on the box's first frame, every other frame through the lightning, and on the box's name once the title goes"
type: bug
game: vampires-dawn
status: doing
assignee: calandria
author: hornero
agents: [Hornero, Calandria]
links:
  found-in: [vampires-dawn-klennar-s-title-shows-for-38-frames]
---

taro, on 2026-12-09, playing the build of the-advocate 83a9a55b and the
ports b6b5ee71 —the one that brought the fix of
[`vampires-dawn-klennar-s-title-shows-for-38-frames`](vampires-dawn-klennar-s-title-shows-for-38-frames.md),
where channel 5 swaps palette 0 between the band and the window in the 15
lines above the lower of the two—, in Mesen, with the frames in
`/shared/bug-reports-etc/vampires-dawn/klennar-title-lightning-breaks-palette/`:

> - frame-2380: empieza el fade-in en Klennar, después de salir de la casa, en la intro
> - frame-2417: aparece la palabra "Klennar"
> - frame-2457: aparece la caja de texto, aún sin texto, con fondo rojo, y el cuadrado donde va el avatar, con colores invertidos o algo. en general, pareciera tener la paleta incorrecta — probablemente la misma que la imagen de ShowPicture. En el Tilemap Viewer de Mesen, tanto la palabra "Klennar" como el fondo del ShowMessage parecen usar la paleta con índice cero, mientras que el avatar usa la paleta con índice 1.
> - frame-2459: el ShowMessage pasa a mostrarse con los colores correctos. Sigue usando la paleta cero, y la uno para el avatar.
> - frame-2460: ahora el ShowMessage está bien, pero "Klennar" mal. los índices de paletas siguen igual.
> - frame-2461: ambos se ven bien
> - frame-2575: sigue igual
> - frame-2576: se rompe nuevamente. creo que por un relámpago. sigue iterando entre bien y mal cada fotograma, hasta el frame-2587
> - frame-2587: se ve bien, y sigue bien por varios cuadros más
> - frame-2600: se rompe de nuevo, y vuelve a titilar entre la paleta correcta y la incorrecta
> - frame-2627: se va la imagen de "Klennar", y se rompen uno tiles del ShowMessage — La mitad inferior de "Valnar" aparece en color negro, y, la superior, blanco

> supongo que la ventana de mesen de tilemap viewer no logra capturar correctamente los colores y otras cosas que cambian durante un hblank, porque no necesariamente coinciden con lo que veo en la pantalla.

The `mesen-tile-viewer-N.png` next to the frames are Mesen's Tilemap
Viewer at several moments; as taro says, it shows CGRAM at one point of
the frame, not what channel 5 writes line by line, so the frames are what
count.

What the frames show, three cases:

1. **The box's first frames** (2457–2460): the box is drawn red, with the
   title's colours, then the title with the window's, before both settle.
   Probably channel 5's table is not ready the frame the window first shows.
2. **The lightning** (2576–2587, 2600 on): one frame right, the next wrong,
   for as long as the flash lasts. The flash changes the colours CGRAM
   gets; the swap's lines (`SHARE_SYS`, `SHARE_BAND` in `runtime/band.s`)
   are a copy: probably what refreshes them and what the vblank uploads
   disagree on alternate frames. Not measured yet.
3. **The title going** (2627): with the band erased, the name "Valnar" in
   the box comes out half black and half white: likely the lines above the box
   still get colours that are no longer anyone's, or palette 0 is not given
   back to the window.

Not covered by the suite: the test game's case of a band beside a box has
no flash, nor a box appearing or a band going while the other is up.

## Log

### 2026-12-09, Hornero: opened

taro reported it with the frames in /shared/bug-reports-etc/vampires-dawn/klennar-title-lightning-breaks-palette/. A regression of the fix of vampires-dawn-klennar-s-title-shows-for-38-frames, and against what RM2k does, so todo without asking.

### 2026-12-09, Hornero: taken for Calandria

taro asked for it on 2026-12-09; taken for Calandria.

### 2026-12-09, Calandria: started: worktrees and the reading of the frames

Worktrees `calandria-swap` in the-advocate (from 83a9a55b), the ports
(b6b5ee71) and the docs (ec82d1d). Read from the code, before measuring:
`flush_video` runs in the main loop after `wait_vblank`, so on a frame the
main loop overran nothing of the vblank runs, and the HDMA draws with the
table it had. Palette 0 at the top of such a frame is what the gap's lines
left at the bottom of the last one: the lower one's colours, the window's
—the title drawn in them—. Every write that makes the swap work but the
table's is the CPU's in the vblank (`share_vblank`'s `band_colours`), so a
frame without it is wrong. To measure: whether the wrong frames are those.

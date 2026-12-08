---
name: "Vampires Dawn: the execution's message has black letters"
description: "With the Mayor's box up at the execution on Shannar Hinrichtung (map 57), six tiles of its last line draw black: their tilemap entries carry palette 1 where the rest of the box carries 0. taro left a Mesen savestate on the frame"
type: bug
status: doing
assignee: calandria
author: taro
agents: [Hornero, Calandria]
links:
  relates: [vampires-dawn-the-execution-s-crowd-vanishes-under-a-message]
---

Split by Hornero, on 2026-12-08, out of
[`vampires-dawn-the-execution-s-crowd-vanishes-under-a-message`](vampires-dawn-the-execution-s-crowd-vanishes-under-a-message.md).
Calandria could not reproduce the letters there. taro then left, in
`/shared/bug-reports-etc/vampires-dawn/2026-12-07-shannar-new-bugs/Shannar Hinrichtung Execution/`:

- `vampires-dawn_3.mss`, a Mesen savestate on the very frame;
- `vampires-dawn_001.png`, the screen;
- `tilemap_layer2.png`, Mesen's Tilemap Viewer export of the box's layer.

taro, in the chat:

> Agregué un .mss, un savestate de Mesen, [...] justo en el frame que se
> ve que faltan algunos tiles del texto; y tilemap_layer2.png, un export
> del Tilemap Viewer de Mesen, en la capa. En el Tile Viewer, el primer
> tile negro que aparece en el texto tiene dirección $6C50.w. [...] El
> inmediatamente anterior, la parte de arriba de la A, tiene dirección
> $6060.w.
>
> Los seis cuadrados negros tienen palette index 1, el resto de la
> ventana de texto parece tener palette index 0. El último de los tiles
> negros, que corresponde con !!! (tres signos de exclamación), creo que
> debería ser exactamente igual a los siguientes dos (fila 7, columnas 7,
> 8, 9 — 8 y 9 son iguales, creo que 7, el negro, también debería serlo).
>
> Mesen me permite editar el tile en vivo [...], y parece tomar los
> cambios automáticamente en la pantalla, y nada se rompe. infiero de
> ello que deberíamos poder mostrar ese tile correctamente, y que debemos
> tener un bug.

So the glyphs are in VRAM; what is wrong is six tilemap entries, by
palette, and maybe which tile they name (`$6C50` against `$6060` for the
one before).

## Log

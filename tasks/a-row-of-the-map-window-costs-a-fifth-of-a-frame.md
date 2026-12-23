---
name: "A row of the map's window costs a fifth of a frame"
description: "When the camera moves down or up into a new row of cells, build_row builds it whole in that tick: some 0.2 frames, against ~0.07 for a column. On a map already near a frame of work (Vampires Dawn's Shannar) the tick the camera crosses a row goes over and the picture stutters while walking; taro saw it in Mesen2"
type: improvement
status: todo
status-changed: 2026-12-06T22:02:51-03:00
created: 2026-12-06T22:02:51-03:00
author: hornero
agents: [Hornero]
links:
  relates: [shannar-still-loses-a-frame-now-and-then-drawing-its-villagers, the-mesen2-profiler-could-sample-every-routine]
---

taro, on 2026-12-06, playing `/shared/builds/vampires-dawn-cuts/` in
Mesen2:

> Veo bastantes frames de lag contados por Mesen. Creo que ocurren casi
> siempre mientras camino, y solo si se mueve la cámara. Y creo que solo
> pasa al mover la cámara más de ~3 tiles. Me hace sospechar que está
> relacionado con el streaming del mapa. Puede ser?

**Measured** by Hornero the same day, `just profile vampires-dawn`, 300
ticks each, at the-advocate `ed71788a` and the ports `e71f7c11`:

| spec | frames/tick | ticks over a frame | `stream_map` |
|---|---|---|---|
| 15:17:10, standing | 1.113 | 33 of 299 | 0.003 |
| 15:17:10:walkh64 | 1.207 | 54 of 299 | 0.014 |
| 15:17:10:walkv64 | 1.227 | 64 of 298 | 0.026 |
| 6:20:30:walkh64 | 1.023 | 7 of 299 | 0.013 |

`build_row` is 0.022 frames a tick at 0.1 calls a tick: **about 0.2
frames each**, all in the tick the camera enters a new row of cells
(`one_row` in `runtime/map_window.s` of the-advocate). A column
(`build_column`) is some 19 lines, ~0.07 frames, as the comment on
`sub_bulk` measured on ABL. On Shannar, at ~0.9 frames of work, that
tick goes over, and the lag is a step: it costs two frames.

**What could be done**: the camera's direction is known while the hero
is mid-step, and a step spans several ticks, so the row it will need can
be built in pieces over those ticks into a buffer, and only uploaded at
the crossing; or `build_row` itself made cheaper —see why a row costs
three columns: 33 blocks read across the grid against 16—. Either is
cycles only: nothing seen changes.

**Also seen, not explained**: walking sideways on 15 one tick had 5.2
frames of work. Not streaming —`stream_map` stays small—; find what it
was with the profiler's worst tick.

**What taro's "more than ~3 tiles" is** is not measured: the camera
follows the hero from the first pixel, so it may be when the row's tick
lands on a tick that was already heavy.

## Comments

### 2026-12-06, taro: no buffer off screen?

In the chat, on 2026-12-06:

> El streaming de tiles no tiene un buffer que deja pre-cargado un poco
> off-screen?

### 2026-12-06, Hornero: a margin, but no work ahead of time

Read in `runtime/map_window.s` and `far_ram.s` (the-advocate `ed71788a`):

* **Columns** have a margin: `MARGIN_COLS = 4` cells (two RM2k tiles)
  each side, so the column built is four ahead of the screen's edge
  (`one_column`). **Rows** have none: `VIEW_ROWS = 29`, the screen's 28
  and the one half shown, so the row built is the one coming on screen
  (`one_row`); the window is 32 rows, 3 spare.
* A margin makes a strip ready **before it is seen**, not built **earlier
  in time**: every 8 pixels the camera moves, one strip is built, in that
  tick, whatever the margin. Walking, that is two strips per tile crossed.

So the work to spread is the same, and what helps is building ahead in
the ticks that have room: the margin's next strip —column, or a row in
the 3 spare— while the hero is mid-step, to a buffer the crossing only
uploads. Rows have room for one or two ahead; columns, for the four the
margin already holds.

## Log

- 2026-12-06, Hornero: opened in `todo`: measured, cycles only, nothing
  seen changes.

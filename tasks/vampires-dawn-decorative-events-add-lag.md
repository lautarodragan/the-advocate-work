---
name: "Vampires Dawn: the decorative events add lag"
description: "With decorative_events on, Asgars Schloss (28) and Klennar lag much more than before: over a frame of lag per frame on 28, on average, by taro's eye in Mesen2"
type: bug
game: vampires-dawn
status: doing
assignee: cardon
author: hornero
agents: [Hornero, Cardón]
links:
  relates: [vampires-dawn-klennar-and-asgars-schloss-lag, vampires-dawn-lights-and-shadows-over-the-hero]
---

taro, on 2026-12-04, playing in Mesen2 the build of the-advocate
0b9a27d1 and the ports 300d21d1, the first with `[graphics]
decorative_events = true`:

> el lag en ese mapa se incrementó mucho. Ahora tiene más de un frame de
> lag por frame, en promedio. En Klennar ya había, más o menos, la misma
> cantidad de lag, pero solo mientras llueve. Sin lluvia, igualmente
> había bastante lag, pero no tanto. Ahora, con los eventos decorativos,
> el lag incrementó en ambos mapas.

"Ese mapa" is Asgars Schloss, map 28. Klennar is maps 6 and 9.

Baking should make the per-frame work smaller, not bigger, so something
the setting changes costs frames. Not measured. Guesses, to check first:

* The RAM now leaves the decorations out first, so the slots they freed
  go to events that used to be left out and now run every frame.
* Maps that could not rain before may rain now, with the palettes freed.
  This ROM's log says maps 6, 9 and 28 lend the raindrops a palette;
  what the previous build said is not kept (`conversor.log` in the
  release's `build/` is from October).
* More ChipSet animation: map 95 now animates more water tiles than
  WRAM holds; maps 6 and 28 may animate more too.

What is wanted: the lag per map with the setting off and on, measured
on the ROM (frames per tick or the like, not by eye), on maps 28, 6 and
9, with and without rain; what costs the difference; and the fix, so
that the setting adds no lag. The lag the maps already had is
[`vampires-dawn-klennar-and-asgars-schloss-lag`](vampires-dawn-klennar-and-asgars-schloss-lag.md);
this one is only what the setting added.

## Log

### 2026-12-04, Hornero: opened in `todo`

From taro's report. A regression of a setting turned on this same day,
seen on the ROM: no question to ask.

### 2026-12-04, Hornero: taken for Cardón

After Carpintero's cold build, as taro asked. Cardón wrote the baking
this lag came with.

---
name: "Vampires Dawn: the hero's legs vanish on Klennar at night"
description: "On a night map with a blood trail along the road, the lower half of the hero's sprite is not drawn —a floating head— on some cells, coming and going as they walk, with a lot of lag"
type: bug
game: vampires-dawn
status: doing
assignee: aguara
agents: [aguara]
author: taro
links:
  relates: [vampires-dawn-schauerwald-s-fog-covers-everything-until-the-box-closes]
---

taro, on 2026-12-01, with `vampires-dawn_002.png` and `_003.png` in
`/shared/bug-reports-etc/vampires-dawn/` (the same frame, with a layer on
and off in the emulator, which is why `_003` is mostly black: not a bug):

> el único bug que veo es que la mitad inferior del sprite del héroe no se
> renderiza en absoluto. aparece su cabeza flotando.
>
> eso pasa en otros tiles del mapa. aparece y desaparece mientras camino.
> y hay bastante lag. sospecho que esa pantalla está sobrecargada de
> objetos o vram en general.

Which map it is was not said; the red trail on the road is the game's.
If it is map 6, `Klennar` (the fog's, below), the converter's log of
2026-12-01 has: 115 drawn events against the console's table of 104 (11
not drawn), 104 events through a cache of 17 slots, 21 graphics drawn with
another's palette, the route slots full (13 against 12), and the map
redrawn because it does not fit the 64x32 window. The lag and the cut
hero would fit sprites past a line's 32 objects or 34 tiles —see
[`vampires-dawn-characters-cut-on-crowded-lines`](vampires-dawn-characters-cut-on-crowded-lines.md)—,
not measured.

## Log

### 2026-12-01, Hornero: opened

From taro's screenshots and words; the map is to be confirmed.

### 2026-12-01, Hornero: the map is Klennar

taro, the same day:

> El mapa de la sangre es mapa 6, Klennar

So it is the same map as
[`vampires-dawn-klennar-s-fog-covers-everything-until-the-box-closes`](vampires-dawn-klennar-s-fog-covers-everything-until-the-box-closes.md),
and the converter's lines quoted above are its own: 115 drawn events
against 104, 104 events through a cache of 17 slots, 21 graphics with
another's palette, 13 walkers for 12 route slots, the map redrawn outside
the 64x32 window. Both drafts are best looked at together.

### 2026-12-01, Hornero: the fog is not on Klennar

taro corrected it: the opaque fog is on map 8, Schauerwald
([`vampires-dawn-schauerwald-s-fog-covers-everything-until-the-box-closes`](vampires-dawn-schauerwald-s-fog-covers-everything-until-the-box-closes.md)), not on Klennar. This one is Klennar's alone.

### 2026-12-02, Hornero: the lag measured by taro; to Aguará

taro, the same day:

> Podés probar el mapa de Vampires Dawn, Klennar, con y sin la sangre
> (switch 10)? Con la sangre, tengo 1 frame de lag por cada frame jugable,
> medido por Mesen. (Es decir, frames totales = frames lag * 2, en ese
> mapa).

So with switch 10 on (the blood trail's night) Klennar runs at half
speed. To Aguará: measure it with and without the switch, find what the
frame spends, and whether it is what cuts the hero's legs too.

### 2026-12-02, Aguará: taken; taro's lead

Taken from the-advocate `540cbbb2`, the ports `150f32c1`, this repo
`deb92c8c`; branches `aguara-klennar` (measuring only, nothing to merge
in the code repos).

taro's lead, as Hornero relayed it while this was starting (their words
reached me only through Hornero's English): taro suspects **the blood
itself** —a lot of events, each drawn as an object—, and turning switch 10
on and off from the debug screen is enough to see the difference. Asked
with it: count the trail's events, how many fall on screen and on one line
at once, what drawing them costs per frame, and whether those cells could
be drawn into the background instead —they stand still—, and why the
converter does not do it on map 6 today.

### 2026-12-02, Aguará: half speed reproduced

`release` of the ports' `vampires-dawn/` built from main with the global
tools (the-advocate `540cbbb2`); snes9x through the ports' `games.py`
`Session`: the title, `until_control` from the game's start, then switch
10 written in the bitmap with `refresh` = 1 —as `choose_the_case` writes
a variable— and `go_to_map(6, 19, 38)`, next to the trail's bend. 60
ticks to settle, then 304 ticks of a fixed walk (left 48, right 48, left
48, right 48, down 24, up 24, right 32, left 32) holding one direction per
tick, frames counted one by one until `ticks` moves. Both walks visit the
same cells tick for tick (same trace), with no message open.

    switch 10   ticks   frames   frames/tick   histogram           lost_frames   time over   range over
    off          304     323      1.06         1: 288, 2: 15, 5: 1      19             0          0
    on           304     609      2.00         2: 293, 1: 5, 3: 6      255 (sat.)     609          0

"time over" and "range over" are the debug screen's counters
(`dbg_time_over`, `dbg_range_over`: frames whose `STAT77` had the flag).
With the blood **every** frame goes past the 34 slivers of a line, and
no frame past the 32 objects. So taro's Mesen count holds: one lag frame
per played frame.

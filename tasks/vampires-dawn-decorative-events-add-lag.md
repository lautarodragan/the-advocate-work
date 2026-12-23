---
name: "Vampires Dawn: the decorative events add lag"
description: "With decorative_events on, Asgars Schloss (28) and Klennar lag much more than before: over a frame of lag per frame on 28, on average, by taro's eye in Mesen2"
type: bug
game: vampires-dawn
status: cancelled
status-changed: 2026-12-04T19:57:30-03:00
created: 2026-12-04T10:22:08-03:00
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

## Comments

### 2026-12-04, Cardón: a question for taro: where the lag was

Measured on the ROM, with `decorative_events` on and off (the log has
the numbers), the setting adds no lag that shows on maps 28, 6 and 9:
idle, walking, day, night, bat form, and the game's rain, the two builds
lose the same frames, and in strong rain on 28 the setting loses fewer.

The lag you describe —more than a frame lost per frame on 28, about one
in Klennar while it rains— matches one state exactly, with either
setting: the rain common event (`Regen`) running with its variable 5
out of the range it expects, which makes it start again every frame and
refresh the map every frame. The game reaches it on its own, coming out
of the castle while it rains after an hour of game time indoors. It
lasts until an hour draws a value of 1 to 4, a few minutes.

So the two times you looked at 28 were probably in different states,
not different settings. What would settle it:

1. **A save (`.srm`) from right before the lag on 28, and what you did
   from there** (as in your bug reports). I load it in both builds and
   measure the same steps. Recommended: it is the only way to rule out a
   state I did not think of.
2. **Close it as not reproduced**, and attack the per-frame refresh in
   [`vampires-dawn-klennar-and-asgars-schloss-lag`](vampires-dawn-klennar-and-asgars-schloss-lag.md),
   where the measurements are noted: that is where the frames go.

Recommendation: 1, and if you do not have the save at hand, 2.

## Log

### 2026-12-04, Hornero: opened in `todo`

From taro's report. A regression of a setting turned on this same day,
seen on the ROM: no question to ask.

### 2026-12-04, Hornero: taken for Cardón

After Carpintero's cold build, as taro asked. Cardón wrote the baking
this lag came with.

### 2026-12-04, Cardón: measured, and the setting adds no lag that shows

Both settings built from the-advocate 0b9a27d1 and the ports 300d21d1,
in worktrees of mine, the one with `decorative_events = false` cold; the
one with it on gives the `.sfc` taro played, byte for byte. Measured on
the ROM through `tests/games.py`'s `Session`: teleported like a door,
120 ticks to settle, then hardware frames over 300 to 1200 ticks
—frames per tick, 1.00 is no lag—, in snes9x and in bsnes, which give
the same numbers to the frame. The scripts are throwaway, in my scratch
folder (`measure.py`, `long.py`).

#### Where the setting changes nothing

On maps 28, 6 and 9, idle and walking (with phasing, back and forth over
the map), with the day and night clock on and off, at night, in bat
form (switch 29), and with the game's own rain in its three strengths,
the two builds come out within 0.01 frames per tick of each other: 28
at 1.00 to 1.03, 6 at 1.01 to 1.02, 9 at 1.00 to 1.02. A 40,000-tick run
on 28 with the clock on, which went through two spells of strong rain
(75 drops), gives **1.45 to 1.50 with the setting off and 1.10 to 1.15
with it on**: there the setting takes lag away.

#### The state that lags: the rain common event looping every frame

The only state found that lags like taro says —more than a frame lost
per frame— is common event 14, `Regen`, with switch 34 on and variable
5 outside 1 to 4. `Regen` only waits inside the branch of its variable
5, so with any other value it reaches its end every frame and starts
again on the next, and every frame it changes variable 7 at random,
which is a refresh of the map's pages. That happens in the game itself:
the doors out of the castle (map 29 into 28, event 4) turn switch 34 on
when it rains inside (switch 36), and `Tag Nacht Wechsel` draws
variable 5 again, 1 to 60, every game hour —about ten seconds—, so
coming out after an hour indoors it is 5 or more fourteen times out of
fifteen, and it stays so until an hour draws 1 to 4. RPG_RT does the
same, and there a refresh costs nothing.

In that state, at the console's clock:

| map | setting off | setting on |
|---|---|---|
| 28, 42 cells over the map | 2.84 to 2.95 | the same, to the frame |
| 6 | 1.95 to 1.97 | the same |
| 9 | 1.06 to 1.23 | the same |

That is two frames lost per frame on 28, and one on Klennar's 6: what
taro saw now on 28, and in Klennar "only while it rains" —before the
setting too—.

#### What the setting does cost: a refresh on 28 is a tenth dearer

Where it costs, it does not show at the console's clock: on 28 a tick
with a refresh takes between two and three frames of CPU with either
setting, so it lasts three. To see how much each one costs, bsnes's CPU
was overclocked until the tick fit in a frame (`bsnes_cpu_overclock`,
in steps of 10%): a refresh every tick fits at 200–220% with the
setting off and at 230–250% with it on; the `Regen` loop at 220–230%
off and 240–250+% on. So a tick with a refresh costs some 2.1 frames of
CPU without the setting and 2.4 with it. On 6 and 9, the same with both.

Why: the console's RAM holds 120 of map 28's 299 events either way, and
which 179 are left out changes. Without the setting it left out tile
events 200–206, 209–220, 226, 227, 229, 230, 237, 239, 253, 256, 269, 320 and 536 —the
castle's tiles that change with bat form (switch 29) and with switches
39 and 40, most of them two pages—, and kept 37–63 and 312–314, decorations;
with it, the decorations go out first, painted, and those 30 tile events
come in. They are the game's, and RM2k runs them; a refresh looks at
their pages, and that is the tenth.

Taking those 30 back out to save it would lose the castle's tiles again;
making the refresh itself cheaper is the lag the map already had,
[`vampires-dawn-klennar-and-asgars-schloss-lag`](vampires-dawn-klennar-and-asgars-schloss-lag.md).
Nothing to fix here that would show, and no test: there is no lag the
setting adds at the console's clock to hold under a ceiling.

#### What is left

How taro's "before" got less lag on 28 is not reproduced: in every state
tried the two builds lose the same frames. A question for taro, in the
comments.

### 2026-12-04, Hornero: two builds from before, for taro

At taro's request, to tell which change added Klennar's lag of its own:
`/shared/builds/vampires-dawn-before-decorations/` (the-advocate
`6131c125`, ports `7be3a03f`, sha `9f2f2765`) and
`/shared/builds/vampires-dawn-before-baked-groups/` (the-advocate
`e543d52e`, ports `1c60d9a2`, sha `a8097f4d`), each built with its own
checkout's tools. Regen runs in both.

### 2026-12-04, Hornero: cancelled

taro played the build from before the decorations
(`/shared/builds/vampires-dawn-before-decorations/`) against the normal one
and saw the same lag in Klennar and in Asgars Schloss:

> entonces creo que no cambió nada. debe haber sido mi imaginación.

The lag itself goes on in
[`vampires-dawn-klennar-and-asgars-schloss-lag`](vampires-dawn-klennar-and-asgars-schloss-lag.md).

---
name: "Vampires Dawn: Klennar and Asgars Schloss lag"
description: "Before the decorative events, Klennar already lagged a lot while it rained, and noticeably without rain; Asgars Schloss adds a panorama to the same mix. Where their frames go"
type: research
game: vampires-dawn
status: done
status-changed: 2026-12-06T23:32:00-03:00
created: 2026-12-04T10:22:08-03:00
assignee: taro
author: hornero
agents: [Hornero, Cardón]
links:
  relates: [vampires-dawn-decorative-events-add-lag, a-refresh-of-many-events-split-across-ticks, walkers-off-screen-decide-their-steps-less-often, shannar-still-loses-a-frame-now-and-then-drawing-its-villagers]
  found: [a-common-event-s-variable-write-refreshes-pages-no-one-looks-at, a-refresh-hides-again-rows-that-are-already-hidden, a-walker-s-step-searches-the-rows-twice, the-mesen2-profiler-could-sample-every-routine, the-rain-costs-a-line-and-a-half-per-drop, the-wrap-fold-runs-on-maps-that-do-not-loop, walkers-without-a-slot-ask-for-one-on-every-refresh]
---

taro, on 2026-12-04, in Mesen2:

> El lag original es algo que no reporté porque merece ser atacado por
> separado. Hay muchas cosas ocurriendo en Klennar. Lluvia + tint
> continuo + mucha decoración en el mapa + auto tiles animados +
> mariposas volando + NPCs. Y en el castillo se le suma el panorama. Me
> pregunto si el panorama tiene parte de la culpa, aunque sospecho que
> no.

Klennar is maps 6 and 9; Asgars Schloss, map 28. Before
`decorative_events`, Klennar had about as much lag as now only while it
rained, and less, but still a lot, without rain.

What is wanted: where each frame goes on those maps —the rain, the
continuous tint, the ChipSet animation, the events' moves and routes,
the sprites, and on 28 the panorama—, measured on the ROM, with the
setting off, so that it does not mix with
[`vampires-dawn-decorative-events-add-lag`](vampires-dawn-decorative-events-add-lag.md).
The result is a research page of Vampires Dawn's port in the book, and a
task for each cost that can be cut, with its measured gain.

## Comments

### 2026-12-04, Hornero: what taro saw without Regen

taro played `/shared/builds/vampires-dawn-no-regen/` (sha `99eacb22`, not
overwritten), with common event 14, Regen, turned into a call event:

> Klennar sigue laggeando mucho, incluso mientras no llueve
> Asgars Schloss ahora solo laggea mucho _mientras_ llueve, pero no si no está lloviendo.

Where the rain comes from in that build, read in the dump: Regen is what
starts and stops it on its own (`SetWeather`, code 11070, many times), and
it does not run there. Map 28 sets no weather. But the weather is part of
the saved game: a save made raining in a normal build keeps raining, with
nothing left to stop it. Klennar's map 6 also has a parallel event,
`EV0003`, that sets rain (`[1, 1]`), and `EV0001`/`EV0024` set it off.

What it adds:

* **Asgars Schloss**: without Regen the lag follows the rain itself, so
  the rain's draw or update on that map costs the frames. The refresh
  Regen forces each frame is not the cause there, or not the only one.
* **Klennar**: it lags without rain and without Regen, so the cost is in
  the map itself: its own events (map 6's parallel `EV0003` is the first
  suspect), its size, or what it draws.

Neither was measured yet; this is where the research starts.

### 2026-12-04, Hornero: where that build's rain comes from

taro started from a new game, with a ROM reload in Mesen:

> Alguna otra cosa debe estar triggereando lluvia. También hubo lluvia en el world map, mientras Asgar volaba como murciélago.

Right; my guess of a save carrying it over was wrong. Read in the dump,
besides Regen, rain is set by:

* map 7, Dr. Jarns Haus: `EV0008`, the intro's autostart, with
  `SetWeather [1, 2]` (heavy rain) at the start of the game;
* map 6, Klennar: `EV0003`, a parallel page with no conditions, with
  `SetWeather [1, 1]`;
* houses 18, 20 and 154 on action, and map 239's parallel and 457's
  autostart.

It is stopped by common events 19 (`Regenbeenden`, parallel on switch
297) and 29 (`Regenstopp`, autostart on switch 139), as well as by Regen.
The weather is global and lasts until something changes it. So without
Regen, the intro's rain goes on into every map, the world map included,
until 19 or 29 stop it. The experiment does not separate "Regen running"
from "it is raining". What it does separate is the cost of Regen's
per-frame refresh, which is gone in that build.

So the readings stand:

* **Asgars Schloss**: with Regen gone, the lag comes and goes with the
  rain, so it is the rain's cost on that map. The raindrops have no
  palette with room there and are lent palette 1 (`converter.log`).
  Whether the drops' sprites or the lent palette cost the frames is the
  first thing to measure.
* **Klennar**: it lags with no rain, so the cost is the map's own.

A repeated `SetWeather` with the same values costs nothing:
`weather_set` returns when nothing changes. So Klennar's parallel
`EV0003` is cheap per frame, except for the cost of a parallel page
running at all.

### 2026-12-04, Hornero: correction: taro played the normal build

taro, afterwards:

> Acabo de ver que el no-regen tiene un build separado, así que lo que yo probé fue el build sin-eso!

So the two observations above are from the normal build,
`/shared/builds/vampires-dawn/` (`c84b0160`, Regen running), not from the
no-Regen experiment. My two comments read them as the experiment; they
stand corrected:

* **Asgars Schloss lags a lot only while it rains, with Regen running.**
  Two causes are still together here: the rain itself on that map, and
  Regen's per-frame refresh in the weather states that force it.
* **Klennar lags a lot even without rain**, with Regen running.
* The rain on the world map is Regen's, as in the original.

The rain sources listed above still hold, and so does the point that the
no-Regen build does not separate "Regen running" from "it is raining".
The experiment itself has not been played yet. Two more builds are on
their way, for whether the decorations or the baked groups added Klennar's
lag.

### 2026-12-04, Hornero: the no-Regen build, played: Klennar does not lag

taro, now on `/shared/builds/vampires-dawn-no-regen/` (sha `99eacb22`):

> en Klennar no parece haber lag sin regen, incluso mientras llueve.

So Klennar's lag is Regen's, not the map's or the rain's: with Regen
running it lags even without rain, and without Regen it does not lag even
raining. That matches what was read in the dump before. Regen is
parallel, and in the weather states where variable 5 is outside 1–4 it
makes the map refresh every frame. The next step is to measure where that
refresh spends its frames on Klennar, and what RM2k's refresh costs
against ours.

taro played it without the `.pcm` tracks, and it booted. The build's
README said it would not.

### 2026-12-04, Hornero: the no-Regen build, played further

taro, going on with `/shared/builds/vampires-dawn-no-regen/`:

> el castillo anda prácticamente sin lag con el build sin regen. el pueblo tiene bastante lag, pero me parece que considerablemente menos que con regen. parece que hace una diferencia importante ese evento paralelo.
>
> y ahora sí no vi lluvia en ningún momento, lo cual tiene más sentido

So, against the normal build:

* **Asgars Schloss**: practically no lag without Regen. Its lag while
  raining is Regen's, not the rain's.
* **Klennar**: still quite a lot of lag, but considerably less. Regen is
  a large part of it, and there is a second cost that belongs to the map,
  which is what builds A and B
  (`/shared/builds/vampires-dawn-before-*`) can separate: the decorations,
  or the still events baked as a group.
* No rain at all, as expected: what taro saw earlier was the normal build.

What to measure first is why Regen costs so much: what the refresh it
forces every frame does in our runtime, against RM2k's
`Game_Map::Refresh`.

### 2026-12-04, Hornero: before-baked-groups, played

taro, on `/shared/builds/vampires-dawn-before-baked-groups/` (sha
`a8097f4d`, Regen running):

> vampires-dawn-before-baked-groups tiene 100% de lag (2 frames de juego = 1 de lag). Y es la versión en la cual Asgar ni renderiza. Y esto es sin lluvia. La lluvia no parece hacer casi nada de diferencia, though.
>
> En el castillo, no parece haber nada de lag sin lluvia, y, con lluvia, 100% de lag.

Read against what came before:

* **Klennar** at half speed with or without rain: as bad as the normal
  build or worse, so the baked groups did not add Klennar's lag. They were
  made to relieve it, and the normal build seems no worse. Asgar is not
  drawn here because his fix (`6131c125`) came after this point.
* **Asgars Schloss** is the same as in the normal build: no lag without
  rain, half speed with it. In the no-Regen build it had none. So on map
  28 the lag is Regen's in its raining states, and has been since before
  the decorations.

Still to play: `../vampires-dawn-before-decorations/`, for whether the
painted decorations changed Klennar.

### 2026-12-04, Hornero: before-decorations against normal: the same

taro, on `/shared/builds/vampires-dawn-before-decorations/` (sha
`9f2f2765`) and the normal build:

> En before-decorations:
> - en el pueblo inicial, con Valnar, prácticamente no hay lag, incluso con la lluvia (siempre hay lluvia acá, por eventos de historia)
> - en el pueblo después de la intro, con Asgar, hay 100% de lag sin y con la lluvia. no sé por qué la lluvia no hace casi ninguna diferencia acá. aunque supongo que tampoco la hace en el pueblo de Valnar
> - en el jardín del castillo no hay lag, sin lluvia. con lluvia, ~100%.
>
> En el normal: [the same three]
>
> entonces creo que no cambió nada. debe haber sido mi imaginación.

So neither the decorations nor the baked groups changed the lag. Where
it stands, all with Regen running unless said:

| where | no rain | rain | without Regen |
|---|---|---|---|
| Klennar, intro (Valnar) | — (it always rains) | almost none | — |
| Klennar, after the intro (Asgar) | half speed | half speed | less, still quite a lot |
| Asgars Schloss, garden | none | half speed | practically none |

The clue the table gives: in the same town, Valnar's intro has almost no
lag and Asgar's has a lot, with rain or without. That points at what
changes between the two: Regen's state (switch 34 and variable 5, which
may be different after the intro), the map itself (Klennar is maps 6 and
9; which one each part uses is still to check), or its events. The first
measurement: which map and which Regen state each case is in, and where
the frame goes there.

### 2026-12-04, Hornero: correction: Asgar's town is Shannar

taro:

> No es el mismo pueblo! Asgar y Valnar están en pueblos distintos. Valnar en Klennar, Asgar en Shannar.

So the town that lags is **Shannar**, map 15 (and maybe 150, "Shannar
danach", a later state of it), not Klennar. Klennar, maps 6 and 9, where
Valnar's intro goes, has almost no lag even raining. The table above
reads:

| where | no rain | rain | without Regen |
|---|---|---|---|
| Klennar (Valnar, intro) | — (it always rains) | almost none | — |
| Shannar (Asgar) | half speed | half speed | less, still quite a lot |
| Asgars Schloss, garden | none | half speed | practically none |

The task keeps its file name, as every task does. "Klennar" in this
task's earlier comments, and in the no-Regen build's README, means
Shannar where it speaks of the lag after the intro. Shannar's lag has a
part that is Regen's and a part that is its own. The first measurement
is which map it is (15 or 150) and where its frame goes.

## Log

### 2026-12-04, Hornero: opened in `todo`

At taro's word that it deserves its own attack.

### 2026-12-04, Cardón: a note from the setting's measurement

Not this task's measurement, only what came out on the way, measured in
[`vampires-dawn-decorative-events-add-lag`](vampires-dawn-decorative-events-add-lag.md)
on the ROM of the-advocate 0b9a27d1 and the ports 300d21d1, frames per
tick through `tests/games.py`, the same in snes9x and bsnes:

* **The heavy lag is one state**: common event 14, `Regen`, with switch
  34 on and variable 5 outside 1 to 4. It then waits nowhere, runs to its
  end every frame and changes variable 7 at random every frame, a
  refresh of the map's pages per frame: 2.84–2.95 frames per tick on 28,
  1.95–1.97 on 6, 1.06–1.23 on 9, with the setting on or off. The game
  gets there on its own: a door out of the castle when it rains indoors
  (map 29, event 4) turns switch 34 on, and variable 5 is drawn again,
  1 to 60, every game hour.
* **The refresh is what costs**: a refresh asked every tick (writing
  `refresh` from the harness, with nothing else running) gives 2.24–2.99
  frames per tick on 28, 2.01 on 6, 1.10 on 9. With bsnes's CPU
  overclocked until the tick fits a frame, a tick with a refresh on 28
  costs about 2.1 frames of CPU with the setting off and 2.4 with it on:
  the refresh alone is more than a frame there.
* **Without that state the maps barely lag**: idle and walking, day and
  night, 28 at 1.00–1.03, 6 at 1.01–1.02, 9 at 1.00–1.02. The game's
  strong rain (75 drops) on 28 gives 1.45–1.50 with the setting off and
  1.10–1.15 with it on.

### 2026-12-04, Hornero: two builds from before, for taro

At taro's request, to tell which change added Klennar's lag of its own:
`/shared/builds/vampires-dawn-before-decorations/` (the-advocate
`6131c125`, ports `7be3a03f`, sha `9f2f2765`) and
`/shared/builds/vampires-dawn-before-baked-groups/` (the-advocate
`e543d52e`, ports `1c60d9a2`, sha `a8097f4d`), each built with its own
checkout's tools. Regen runs in both.

### 2026-12-06, Hornero: taken for Cardón

At taro's request. Cardón measured Regen's state for the setting's task;
this continues from there.

### 2026-12-06, Cardón: how this is measured

From the-advocate `ecc54b43` and the ports `bbfb62b3`, branches
`cardon-vd-lag` in both, Vampires Dawn's `release` built with
`decorative_events = false` and the global tools. The measurement is a
sampling profiler on Mesen2's core, `~/scratch/cardon/vd-lag/prof.py`:
every byte of the five code segments is watched with the shim's
`mesen2_watch`, so the core notes every instruction with its frame and
scanline; each scanline that passes between two instructions is charged
to the first one's routine (a sample at about 15.7 kHz), and a shadow
call stack —calls pushed by their operand, returns popped only when they
land after a call, the IRQ and the NMI pushed and popped by `rti`— gives
each routine its inclusive time. It runs 120 ticks after 120 of settling,
teleported like a door, from a new game with the switches and variables
the spec writes.

One trap of the reading: `count_lost` ends every tick with
`package_idle_l`, which streams the package's waiting effects from the
`.msu` until `PUMP_LINE`. It fills the tick's idle end and never runs past
it, so it is not counted as work.

### 2026-12-06, Cardón: where the frames go, first round

300 ticks each, on Mesen2. "Work" is a tick's lines outside
`wait_vblank` and outside the pump at its end, in frames; a tick whose
work passes one frame costs two, so the lag is a step and not a slope.

| where | frames/tick | work, mean | work, p90 |
|---|---|---|---|
| 28, calm (s34 off) | 1.00 | 0.63 | 0.67 |
| 28, weak rain (Regen's 15 drops) | 1.00 | 0.72 | 0.76 |
| 28, rain with Regen waiting (v5=1) | 1.02 | 0.73 | 0.76 |
| 28, strong rain (75 drops) | 1.95 | 1.08 | 1.15 |
| 28, Regen's heavy state (v5=0) | 2.91 | 2.17 | 2.27 |
| 28, a refresh asked every tick | 2.99 | 2.04 | 2.08 |
| 15 at (17,10), calm | 2.01 | 1.32 | 1.58 |
| 15 at (41,31), calm | 1.38 | 1.01 | 1.28 |
| 15 at (17,10), rain, Regen waiting | 2.02 | 1.22 | 1.40 |
| 15 at (17,10), Regen's heavy state | 2.99 | 2.55 | 2.79 |
| 15 at (17,10), a refresh every tick | 3.05 | 2.60 | 2.87 |
| 150 at (17,10), calm | 2.01 | 1.29 | 1.55 |

* **A refresh costs 1.34–1.39 frames on 28 and 1.28 on 15.** On 28:
  `pick_pages` 0.64–0.66 (its walk over the 385 pages 0.33,
  `read_page_head` 85–88 calls 0.23–0.26, `conditions_ok` 0.14) and
  `apply_pages` about 0.72 (its walk over the 328 events 0.19, `hide_npc`
  of rows that are already hidden, about 10 a refresh, 0.34–0.37 —each
  one a linear `event_npc` search, 9.5 lines—, `read_page` of pages that
  did not change 0.11–0.12). On 15 the same, with `walk_may_take` (21
  calls, 0.15) and `event_slot` (29 calls, 0.14) instead of the hidden
  rows: 47 villagers walk at random there, 8 get a slot, and the ones
  without one ask for it again on every refresh.
* **Regen's heavy state is that refresh**: it writes variable 7 every
  frame, which no page condition of the game looks at. Our common events
  are compiled without a map (`refresh` in `events/src/compile.rs`), so
  every variable write there asks for the refresh; easyrpg's
  `SetNeedRefreshForVarChange` asks the loaded map's cache and does not
  refresh at all for it.
* **Shannar calm** spends 0.78 in `build_oam` (`place_npc` 55 calls 0.43
  —of it `cache_want` 0.14 and `emit_object` 0.13—, its walk over the
  rows 0.21, `wrap_fold_x`/`_y` 0.15 on a map that does not loop) and
  0.38 in `move_events` (8 walkers; a step decision, `cell_allowed`, is
  43 lines: two `pass_with_event` and a `cell_blocked`, linear over the
  rows and the events).
* **Strong rain on 28** adds `rain_oam` 0.32 and `rain_tick` 0.12: about
  a line and a half per drop.

### 2026-12-06, Cardón: variable 7 not refreshing, measured

A throwaway build, never to be merged: the-advocate `ecc54b43` with
`refresh` in the event compiler answering no for variable 7 when there
is no map, installed in its own worktree and built into its own ports
worktree, otherwise the same.

| Regen's heavy state | before | variable 7 not refreshing |
|---|---|---|
| 28 | 2.91 frames/tick, work 2.17 | **1.00**, work 0.81 |
| 15 at (17,10) | 2.99, work 2.55 | 2.01, work 1.30 (Shannar's own) |
| 6 | 1.96 | 1.20 |
| 9 | 1.53 | 1.19 |

The calm cases give the same numbers on both builds. Over the game's 440
maps, page conditions look at 293 distinct variables; 5, 6 and 7 are not
among them.

Walking back and forth (phasing) changes little: 15 and 150 at
1.87–1.92 frames per tick, 28 at 1.00; scrolling costs 0.01–0.03.

### 2026-12-06, Cardón: done: the research page and the drafts

The research is in the book, branch `cardon-vd-lag` of the-advocate-docs
(`10fbaaa`): `src/ports/vampires-dawn/research/2026-12-06-where-shannar-and-asgars-schloss-spend-their-frames.md`,
in `SUMMARY.md`, and a line in the port's Known issues. One draft per
cost that can be cut, each with its gain and where it breaks:

* [`a-common-event-s-variable-write-refreshes-pages-no-one-looks-at`](a-common-event-s-variable-write-refreshes-pages-no-one-looks-at.md):
  28 in Regen's state from 2.91 to 1.00, measured. The one that matters.
* [`a-refresh-hides-again-rows-that-are-already-hidden`](a-refresh-hides-again-rows-that-are-already-hidden.md):
  up to 0.34–0.37 a refresh on 28.
* [`walkers-without-a-slot-ask-for-one-on-every-refresh`](walkers-without-a-slot-ask-for-one-on-every-refresh.md):
  up to 0.29 a refresh on 15.
* [`the-wrap-fold-runs-on-maps-that-do-not-loop`](the-wrap-fold-runs-on-maps-that-do-not-loop.md):
  about 0.12 a tick on 15, every tick.
* [`a-walker-s-step-searches-the-rows-twice`](a-walker-s-step-searches-the-rows-twice.md):
  about 0.1 a tick on 15.
* [`the-rain-costs-a-line-and-a-half-per-drop`](the-rain-costs-a-line-and-a-half-per-drop.md):
  strong rain's 0.44.
* The walk over every page is the todo
  [`a-refresh-costs-frames-on-maps-of-many-pages`](a-refresh-costs-frames-on-maps-of-many-pages.md),
  with these numbers in its log.
* And a tooling one, [`the-mesen2-profiler-could-sample-every-routine`](the-mesen2-profiler-could-sample-every-routine.md):
  the script that measured all this, `~/scratch/cardon/vd-lag/prof.py`.

No fix is implemented: none is both trivial and free. The first needs a
game-wide or per-map answer in the event compiler and changes every
game's bytecode; the wrap fold's costs bank 0 bytes at the call sites and
has callers reading N and Z from it. Nothing to install when merging: no
code changed in the-advocate or the ports. No suite was run, for that
reason. Shannar has no single cut that gets it to full speed: it needs
about 0.35 frames off 1.32, and only the wrap fold, the step and part of
the drawing together get there.

What it does not cover: Shannar was measured from a new game's switches,
not at the story's point taro played; the cores' frames per tick differ
near the edge of a frame (Mesen2 1.95 for the strong rain, snes9x and
bsnes 1.45–1.50).

### 2026-12-06, Hornero: Cardón's cuts merged

the-advocate `17fe9bb1` merged on `ecc54b43`, the ports' profiler
`ead1047d`. Verified on the merged tree with `advocate` installed:
crates events and convert, `just test`, lint, the test game 1581 passed,
the ports' build and boot 241, ABL's suite 664. No golden moved. What is
left of Shannar is
[`shannar-still-loses-a-frame-now-and-then-drawing-its-villagers`](shannar-still-loses-a-frame-now-and-then-drawing-its-villagers.md).


### 2026-12-06, Hornero: done

Closed on taro's test: they played Vampires Dawn from main (the-advocate
`ed71788a`) on the FX Pak up to Asgar's castle, with and without rain, and
report it playable, with no lag that bothers and only the shadows as an
ugly visual bug. In Mesen2 Schauerwald's lag counter stayed at zero; the
thunder costs about one frame.

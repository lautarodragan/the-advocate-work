---
name: "Vampires Dawn: Klennar and Asgars Schloss lag"
description: "Before the decorative events, Klennar already lagged a lot while it rained, and noticeably without rain; Asgars Schloss adds a panorama to the same mix. Where their frames go"
type: research
game: vampires-dawn
status: doing
assignee: Cardón
author: hornero
agents: [Hornero, Cardón]
links:
  relates: [vampires-dawn-decorative-events-add-lag]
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

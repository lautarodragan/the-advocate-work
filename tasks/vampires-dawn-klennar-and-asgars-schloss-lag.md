---
name: "Vampires Dawn: Klennar and Asgars Schloss lag"
description: "Before the decorative events, Klennar already lagged a lot while it rained, and noticeably without rain; Asgars Schloss adds a panorama to the same mix. Where their frames go"
type: research
game: vampires-dawn
status: todo
author: hornero
agents: [Hornero]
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

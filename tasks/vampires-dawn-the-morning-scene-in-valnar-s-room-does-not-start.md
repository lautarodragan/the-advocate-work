---
name: "Vampires Dawn: the morning scene in Valnar's room does not start"
description: "An event on map 88 teleports to map 87 and goes on running there until it turns on switch 127; the AutoStart page that switch opens on map 87, event 27, never runs, and the hero walks free"
type: bug
status: doing
author: hornero
agents: [Hornero, Cardón]
assignee: cardon
---

Reported by taro on 2026-12-13, playing Vampires Dawn on the build
the-advocate `eabf6343`, ports `7d717e32`:

> Referencia: `Map 0087 "Valnars Zimmer", event 0027 "EV0027" at (0, 9)`.
>
> No parece dispararse el AutoStart.

The debug screen in taro's captures has switches 121 to 127 ON
(`0127: Nachbalkon`) and 128 to 130 OFF, and the hero is on map 87 and can
walk and talk. Asgar (event 28) and Alaine (event 29) are drawn, and their
only page with a graphic needs switch 127 too, so the map did see that
switch.

**What the data says** (`vampires-dawn/data/maps/`):

* Map 87, event 27, page 1: `auto_start`, condition switch 127. It sends
  events 28 and 29 walking, `ProceedWithMovement`, then the dialogue
  "Good morning, Valnar !!!". Page 2: `auto_start`, switch 128.
* Map 88, event 3, page 1, the branch "He goes back to sleep ...":
  `Teleport` to map 87 (9, 14). Then, **still running on map 87**: it
  moves the hero, two messages ("A bed ! ..."), two `TintScreen`s,
  `ControlSwitches 127 ON`, `ControlVars 4`, end.

So switch 127 turns on from an event of the map before, which is still
running after its `Teleport`. In RM2k, once that event ends, map 87's
pages are refreshed and event 27's AutoStart runs. This is a guess and
not yet measured: our runtime refreshes the pages (Asgar and Alaine
appear) but does not start an AutoStart page that opened while a carried
event was running, or does not look again once the carried event ends.

**What to do**: reproduce it in the test game: an event teleports, keeps
running on the new map and turns on the switch of one of that map's
AutoStart pages. Then fix it in the runtime so the AutoStart runs when
the carried event ends, as RM2k does, and check map 87 in Vampires Dawn.

## Log

### 2026-12-13, hornero: Taken for Cardón

Taken for Cardón, from the-advocate eabf6343, ports 7d717e32, docs 14ec302. Test-game map for it: Map0090.

### 2026-12-13, hornero: taro came by the escape branch

> Yo elegí la otra opción — escapar. Fui al bosque, me encontraron los lobos, y aparecí nuevamente en el castillo.

So the path was map 91 (Asgars Wald), events 27 and 29 to 33, page 1: collision pages on switch 126. Each one does Teleport to map 87 (3, 6), Wait 30, TintScreen, ControlSwitches 127 ON, end. It is the same shape as map 88: a carried event turns on map 87's AutoStart switch after the teleport. Cardón was told.

### 2026-12-13, hornero: taro's save

taro's save (slot 2, at the save stone in map 87, before the balcony) is in /shared/captures/2026-12-13-valnar-morning/, with its README. Cardón was told.

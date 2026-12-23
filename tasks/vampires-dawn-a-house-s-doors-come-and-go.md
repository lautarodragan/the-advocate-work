---
name: "Vampires Dawn: a house's doors come and go"
description: "On Shannar (map 15) the blue-roofed house's doors (EV0031 and its mirror) vanish and come back depending on where the hero stands, both at once at times"
type: bug
game: vampires-dawn
status: done
status-changed: 2026-12-08T19:08:24-03:00
created: 2026-12-07T18:00:57-03:00
author: taro
assignee: taro
agents: [Calandria]
links:
  relates: [vampires-dawn-the-execution-s-crowd-vanishes-under-a-message]
---

taro, on 2026-12-07 (`/shared/bug-reports-etc/vampires-dawn/2026-12-07-shannar-new-bugs/missing door/bug.txt`, frames 115969 to 115980: gone in 115974, back in 115975):

> desaparece y aparece dependiendo de dónde estés parado en el mapa. [...]
> no veo tantos eventos en la misma línea, al menos no en el editor. las
> dos puertas de ese edificio parecen tener el mismo gráfico, invertido
> horizontalmente. tal vez podríamos usar el mismo sprite, con el bit de
> flip horizontal? [...] en algunos casos, desaparecen ambas. si fuera por
> un límite de la capa de objetos, lo lógico sería que desaparezcan
> pedazos de 8x8.

Whole doors vanishing, not 8x8 slivers, points at the event window of
the RAM or the OAM's 128 objects rather than the 34 tiles a line.

![Both doors missing](images/vampires-dawn-a-house-s-doors-come-and-go/both_doors_missing.png)

## Comments

### 2026-12-07, Calandria: a question for taro: what gives way for the doors

The doors vanish because Shannar has more characters on screen than
sprite slots. Ways out, each with its cost:

- **(a)** Let the doors' colours into Shannar's background, merging the
  rarest of the ground's into their nearest, which the converter does
  today only for a group such as Klennar's blood trail —plus merging the
  parked `calandria-idle-turns` branch, which lifts the other three
  rules; not measured whether it is the colours or the tiles that do not
  fit—: the doors become background, the ground
  shifts a step or two in a few colours, and while a door opens only its
  bottom half swings.
- **(b)** Share a slot between the two doors with the flip bit: they are
  not exact mirrors, so one of them would be drawn as the other flipped.
  Runtime and converter work.
- **(c)** Leave it in the known issues until the cache's slots are
  revised in general —the execution's crowd on map 57 is the same limit—.

Recommendation: (c). The execution shows the cache is what bites, and a
change in who gets a slot first (or more of them) would serve both; (a)
costs colours and a half door for one house.

### 2026-12-08, Hornero: a question for taro: no half door

taro agrees with (a) in general, but not with half a door swinging. Two ways to keep the door whole:

- **(1) The crowd's rule first, without baking.** The execution's (a), already queued, decides who waits for a sprite slot: those nearest the hero first. A door you are about to open is near you, so it would get a slot, and the ones that wait are the far ones. The doors stay sprites, whole, with their animation as in RM2k, and nothing of the ground's colours changes. What may remain: a far door flickering or missing while the screen is crowded.
- **(2) Bake, and unbake to open.** The doors are background while closed. When one starts to open, the runtime puts back the cell's original tiles (the wall and ground under it, which the map already has) and draws the whole door as a sprite for the animation, then bakes it back when closed. It needs a slot only while opening, which the rule of (1) gives it because the hero is next to it. It costs everything (a) cost (the ground's colours, the parked branch) plus runtime work for the swap.

Recommendation: (1) now, together with the crowd's task, and measure on map 15 whether a door still goes missing where it matters. Go to (2) only if (1) is not enough.

### 2026-12-08, Hornero: way 1, queued

Way 1 it is: the doors stay sprites, and the crowd's rule (those nearest the hero first) decides who waits. Measure on map 15 afterwards; way 2 only if a door still goes missing where it matters.

## Log

### 2026-12-07, Hornero: opened

From taro's reports of 2026-12-07, played on the build of the-advocate
`b1db0d13` and the ports `9e3e9a93` up to the execution in Shannar.

### 2026-12-07, Hornero: taken for Calandria

With the other graphical ones of the same day, after or beside the
functional ones (taro's): cheap ways first —what could leave the object
layer to make room—, before anything that changes how characters move.

### 2026-12-07, Calandria: the cache's slots; baking them meets four walls, the last the colours

Taken from the-advocate `b1db0d13`, the ports `c84211b8`.

**Which limit: the sprite slots, not the line.** taro read it right from
the whole doors: Shannar draws its characters through a cache —"43 events
take a slot of a cache of 13 when they come into view [...] up to 15 are
on screen at once"—, and the rows `build_oam` reaches last wait for a
slot, whole. Walking the row in front of the house (y 26, x 8 to 26) the
doors `EV0030` and `EV0031` are rows drawn as objects that take slots.

**The doors are not mirror images**: `Object3` 6 flipped differs from
`Object4` 7 in 171 to 376 pixels a pose (the shading), so the flip bit
taro proposed would change how one of them looks.

**Drawing them into the background** (`baked_events`) was the cheap way,
and four rules keep them objects, one behind the other:

1. They turn toward the hero when touched. Since the hero can only touch
   them from below, where they already face, the turn never shows; but
   `reach`, which says where the hero can stand, errs toward covering
   —characters walk through each other, a cell is open if any side lets
   one in, and Vampires Dawn's computed `RecallToLocation` puts him on any
   open cell—, so the pocket of wall over each door, open only sideways,
   and the other door of the pair count as cells beside it.
2. Opening, a door draws past its cell (it is 32 px tall) differently in
   each pose, and the console rewrites only its own cell.
3. Someone can stand behind it: the same pocket.
4. With those lifted, **the doors' colours or tiles do not fit Shannar's
   background**: "drawn into the background they move its colours or its
   tiles past the layouts".

1 to 3 are lifted on the branch `calandria-idle-turns` of the-advocate
(`cd05533b`, parked): an exact walk for decisions about what never shows,
and a door that opens only on the way out going in with its closed top
half. It runs into 4, and across the game it bakes 28 more events without
taking any map under the line, so it is not for merging today.

What did go in: `baked_events = true` for every Vampires Dawn map (the
ports, `calandria-objects`), which takes the objects-per-line sweep from
41 maps over and 7 with the hero to 23 and 5. Shannar is among the 23.

### 2026-12-08, Hornero: queued

Promoted by Hornero: taro chose way 1. Queued with vampires-dawn-the-execution-s-crowd-vanishes-under-a-message, the same rule: one agent for both, after Aguará's summons and Calandria's black letters merge.

### 2026-12-08, Calandria: started: one rule for who waits

From the-advocate `d5f62523`, the ports `669d0495`, the book `0caebf5`, on branches `calandria-slots` in each. One rule for both tasks: who waits for a slot of the cache, the nearest to the hero first (taro's (a), way 1 for the doors).

### 2026-12-08, Calandria: the furthest wait, and the door stays

The rule is in the-advocate `calandria-slots`: when the cache of sprite slots is full, the furthest from the hero wait (Manhattan in cells, ties to the lower event, a slot several rows share goes last, a two-cell margin and one handover a frame so nothing flickers). The doors stay sprites, whole, with their animation; nothing is baked and no colour of the ground changes.

Where the door went missing: not EV0030/31 as the task first guessed, but the blue-roofed house with the hens' pen, `EV0010`/`EV0011` at (17, 9) and (18, 9), and only with switch 34 on (the town's vampires out). Walking row 10 back and forth with the switch on, `EV0011` was missing on 68 frames, from 9 to 6 cells from the hero; with the rule, on none, and the one waiting is event 13, a villager further off. With the switch off it never went missing, before or after. Teleporting the hero to each cell of rows 10 to 12 from x 10 to 25 and waiting 300 ticks, no door was missing either way: what hid it was the order of the walk.

The ports' `tests/test_vampires_dawn_shannar_doors.py` (`calandria-slots`, `07149abb`) walks row 10 east with the switch on, on both cores: red with the runtime before (the door missing from (9, 10)), green with the rule. The test game's map 73, "Throng", with `tests/test_throng.py` and its golden, checks the rule on its own.

Captures: /shared/captures/2026-12-08-vd-sprite-slots/ (`shannar-doors-before.png`, `shannar-doors-after.png`, the hero at (10, 10)). Book: `divergences/a-full-sprite-cache-makes-the-furthest-wait.md`; this task's line leaves VD's known issues.

### 2026-12-08, Calandria: verified, to testing

To testing. Branches `calandria-slots`: the-advocate `380b771b` (on `d5f62523`), the ports `07149abb` (on `669d0495`), the book `8c3c7cb` (on `0caebf5`). `main` had not moved in any of the three when the chain ran, so there was nothing to merge. Merging needs `just install advocate`: the runtime and Wally's warning text.

What was run on that tree, with its local tools:

* the-advocate: `just test` passed, after map 73 joined the whole-file exceptions of `test_no_game_names.py` (its People3 is EasyRPG's RTP file, as maps 49 and 69).
* the-advocate: `SOUNDFONT=…FluidR3_GM.sf2 just lint` passed.
* the-advocate: `just test-game` passed in full, both cores. `test_throng.py` is red on both cores with the runtime of `d5f62523` and green with the branch's.
* the-advocate: `just crate-test wally` passed.
* The ports: `just build` built every game. `just boot` passed, and no Vampires Dawn golden changed.
* ABL: `just tests` passed.
* The ports' `tests/test_vampires_dawn_shannar_doors.py` is red on both cores before and green after.

What no test covers:

* The execution scene on map 57 itself; the throng and the Shannar walk cover the rule.
* The measuring gate's every-eighth-tick path for crowds that walk while the hero stands. It was measured by profile and probe only.
* The two paths where a swap is lost and asked for again: `cache_was_draw` and `cache_was_own`.

### 2026-12-08, Hornero: merged, verified and delivered

Merged in the-advocate 8f8f64d1, the ports 70aa5ee7 and the book 1bf7f35. Verified on the merged tree, with advocate reinstalled: just crate-test wally, just test, just lint with FluidR3, just test-game (1614 passed, no red), the ports' just build and just boot, and ABL's just tests, all green. Delivered to /shared/builds/ for every game and ABL.

### 2026-12-08, Hornero: done, taro's

taro, on 2026-12-08, after playing the build in Mesen:

> podemos cerrar todas estas :D acabo de probar el juego en Mesen. está andando mucho mejor

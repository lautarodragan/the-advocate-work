---
name: "The Hover-Tram scene, played by its script"
description: "A golden of the warehouse's scene in ABL as the game plays it —the agents and trams arriving outside Sector 27's warehouse, then the terrace under the Hover-Tram— reached from the debug map: from the back alleys' door through the Rat Tracks if it is cheap, or from a new door after the Rat Tracks"
type: test
game: abl
status: done
status-changed: 2026-12-06T00:17:28-03:00
created: 2026-12-01T14:10:30-03:00
assignee: taro
agents: [mulita]
author: taro
links:
  relates: [the-b-twins-pictures-panoramas-and-talk, hover-tram-on-the-terrace, abl-the-back-alleys-and-the-rat-tracks-played-with-a-strategy]
  found: [a-shield-equipped-by-an-event-does-not-compile]
---

taro, on 2026-12-01, after ABL's `test_hover_tram.py` came back (it puts
the hero under the tram and beside it, with no cinematic):

> Me gustaría agregar una golden de esa escena, pero jugada con su script.
> Se me ocurre, si queremos minimizar el estado armado por el juego, como ya
> tenemos el mapa de debug, podemos aprovechar eso. Tenemos una puerta que
> te deja justo después de que le disparan al director, en los back alleys.
> Si pasar por todo rat tracks y back alleys suma mucho tiempo de ejecución,
> podemos agregar una nueva que te deje después de los rat tracks, que
> permitiría probar toda esta escena (la llegada de los agentes y trams
> fuera del depósito, y luego en la terraza).

The maps on the way, from ABL's `data/maps.json`: 20 Sector 30 Back
Alleys, 21/22/25/26/27 the Rat Tracks, 28 Sector 27 Back Alleys, 32
Sector 27 Warehouse. The debug map's back alleys door is
`test_the_back_alleys_door` in `tests/abl/test_debug_map.py`.

## Log

### 2026-12-01, Mulita: what playing the Rat Tracks from the alleys' door costs

Measured with a scratch test in the ports (`mulita-tram-scene`, from
`2eb099ad`), `release` built from the-advocate `74ed7cb0`, each branch,
pressing the pad with `Playthrough.travel` and `walk_to` and encounters
off after each map load (`without_encounters`):

* the debug map to map 20, door 3: about 600 hardware frames;
* map 20 (90,17) to the Rat Tracks B1 (21) at (46,1): about 1,690
  frames; to B2 (26) at (13,48): 260 more; to the KingRat at (41,18),
  past the roar at (18,24): 420 more. **About 2,370 frames —40 s of
  console— from the door to the boss, under 1 s of suite time**: the
  emulator runs at some 3,000 frames a second here.
* **And there it stops: the harness loses the KingRat.** Talan comes out
  of door 3 at level 1 —40 HP, attack 15— and fights troop 97 alone in
  every branch (page 1, 2 or 3 of map 26's event 6: the companion only
  joins after it); pressing A, which is Attack, leaves all four branches
  stuck in the same page with no message —the Game Over screen, captured
  in two of them—. Writing level 10 into his `FAR_EXP` slot does not change
  it: the battle does not take its stats from there. So the rest of the
  way —the boss, the exit at (11,0), map 20's scene 27 and 28— was **not
  measured**: walking it is cheap, winning the fight is what costs, and
  that is a strategy (levels, items, skills), not time.

Against one of ABL's legs: the walk is cheap —under a second of suite
time, where the debug map's longest leg, the Paradise door's walk to the
farm, takes some 10 s with `--durations`—; what does not fit is the boss. taro
decided the same day, through Hornero, that the scene starts from a new
door after the Rat Tracks, and that playing the alleys and the Rat Tracks
for real is a test of its own, in another task.

### 2026-12-01, Mulita: door 4, after the Rat Tracks, and the scene's test

taro's decision, through Hornero: the scene starts from a new door after
the Rat Tracks, whatever the measurement; the way to it may have monsters,
so the test reacts to what happens instead of pressing a fixed list.

#### The door

`Door4` and `Sign4` (events 26 and 27 of map 1000), between the alleys'
and the car's, in the game's order: the room widens by one terminal unit
at its right end —three columns copied from the one before, both layers,
which are periodic— and the doors from the car's on move three cells right
and one number up (`Door5`..`Door11`). The arrival's golden does not move.
It lands at (17,29) of map 28 facing up, where map 20's scene 27 leaves
Talan, with `wb3shop`, and writes the alleys' door's state plus what the
Rat Tracks add, each in a `Comment` beside it: map 20's guard scene and
chests (93, 94 off, 98-106), map 21's boulder and chests (95, 107-113, 115
off), map 26's roar, chests, KingRat and boss's chest (96, 116-118, 137),
and the scene (120 on, 119 off); the chests' items; per branch, Arden's
sandwich for a Bottle of Health (97) and the companion of scene 27 in the
party —Arden or Saldra; AG7-17 joins with the car—; gold 545 or 445. Two
things the page says are not played:

* **Talan at level 2**, from the KingRat troop's 62 experience; random
  encounters left out. Computed, because the harness loses that fight.
* **The Wrench (88) and the Dirty Headscarf (100) put on**; the Bent Iron
  Plating (98) is a shield and equipping a shield from an event does not
  compile in the port (`compile.rs` says so), so it stays in the bag. A
  first version that equipped it, and wrote `ChangeItems`' remove in the
  wrong parameter, dropped the whole page without a word: the converter's
  log said "27 automatic event page(s), 26 runnable".

`test_the_rat_tracks_door`, four branches, checks the cell, facing,
party, switches, gold, items, level, equipment and speed; it was red
before the door (the cell was the car's door) and red with speed 4 until
the route went five down and four up.

#### The test

`tests/abl/test_hover_tram_scene.py`, Arden's branch: door 4, the pad to
map 28's event 15, A on each box, the stairs, the walk to map 32's event
5, and it stops before the robots' battle. Four goldens, each a box picked
by where the scene's events stand, not by counting boxes:

* `hover-tram-scene-vehicles`, "Those are Agency vehicles!": the vehicles
  at the end of their routes. Only the corner of the left one shows: they
  park at both edges of RPG_RT's 320 px, past the console's 256.
* `hover-tram-scene-guards`, "Talan, in here!": a guard at the warehouse
  door.
* `hover-tram-scene-captain`, "It's time to stop running, Talan.": the pan
  to the tram, the captain standing under it, covered.
* `hover-tram-scene-suggestion`, "Your knives won't help you here, Miss.":
  the captain flashing blue, Arden and Talan.

**Battles on the way: two, every run** —four runs measured—, at (33,30) of
map 28 and (44,32) of map 32 on the way to the stairs. The test leaves
encounters on and `walk_to` fights them, pressing A every few frames
(`Playthrough._fight`); both are won. The test takes 2-3.5 s.

**The door's move shifted nine goldens** of `test_debug_map.py` —after
Fortitude, the bridge and the tram, three branches each—: the walk is
three cells longer and the capture falls on another frame of the water.
Only the water differs; regenerated in their own commit.

#### RPG_RT

The four moments taken from RPG_RT 2015 in Wine, on its own Xvfb display,
from a copy of the exact dump whose new game starts one step from the
warehouse door or from the terrace's stairs, with an autostart that sets
Arden's branch; played with xdotool. Close to the port's in all four; the
differences are the screen's width. In
`/shared/captures/2026-12-01-hover-tram-scene/`, with a contact sheet for
the scene and one for the nine moved goldens.

#### Commits, in the ports' `mulita-tram-scene`

`039a7a9a` the door, `05eda0a2` the moved goldens, `ac0fc422` the test,
`3cdafef6` its goldens, `40feec22` the debug map's entry, doors and actors
moved to `tests/harness/debug_map.py`: the scene's test imported them from
`test_debug_map.py`, and `tooling/test_index.py` forbids a test importing
another —so `ac0fc422` alone has that test red, which the last commit
fixes—. Nothing to install: no tool changed.

ABL's whole suite on the branch, `just cartridges` and `just tests`: 667
passed, 2 skipped (the usual two of `test_paradise.py`), in 73 s. `abl.sfc`
`167b51d05e75af14…` (sha256). The scene's test alone: 2-3.5 s.

What the suite does not cover: the other three branches of the scene
(only Arden's is played), the robots' battle that closes it, and the sign
of door 4, whose text no test reads.

### 2026-12-01, Hornero: taro looked at the goldens

taro, on the four scene goldens beside RPG_RT's and the nine debug map
goldens that moved, in `/shared/captures/2026-12-01-hover-tram-scene/`:

> Todas esas goldens lucen bien

**2026-12-06, taro**: declared done on the review of 2026-12-05 by Calandria, against the-advocate 206750ce and the ports 31bc8e74: what the log says holds on main, and its tests ran.

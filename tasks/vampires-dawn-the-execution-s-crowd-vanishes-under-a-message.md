---
name: "Vampires Dawn: characters go missing at the execution"
description: "At the execution on Shannar Hinrichtung (map 57), with the Mayor's box up, characters are missing from the scene: up to 25 on screen against 9 sprite slots. The black letters went to their own task"
type: bug
game: vampires-dawn
status: done
status-changed: 2026-12-08T19:08:24-03:00
created: 2026-12-07T18:00:57-03:00
author: taro
assignee: taro
agents: [Calandria]
links:
  relates: [vampires-dawn-the-execution-s-message-has-black-letters, vampires-dawn-a-house-s-doors-come-and-go]
---

taro left two captures in `/shared/bug-reports-etc/vampires-dawn/2026-12-07-shannar-new-bugs/Shannar Hinrichtung Execution/`, no text: the Mayor's "AAAA... HE HAS FANGS !!!! A VAMPIRE" box, with characters missing on the map and the third line cut by black blocks.

![The box](images/vampires-dawn-the-execution-s-crowd-vanishes-under-a-message/text-missing-sprites.png)
![BG2 only](images/vampires-dawn-the-execution-s-crowd-vanishes-under-a-message/text-missing-sprites-bg2-only.png)

## Comments

### 2026-12-07, Calandria: a question for taro: who waits for a slot

At the execution up to 25 characters are on screen and map 57's sprite
memory holds 9 of them: someone always waits. `baked_events = true`, now
on every Vampires Dawn map, does not change it here —nothing on this
screen is a still event that can go into the background—. Ways out:

- **(a)** Choose who waits: today it is whoever `build_oam` reaches last.
  The ones nearest the hero, or the ones in the message's scene, first;
  the fire and the far townsfolk would flicker or vanish instead. Runtime
  work; it changes who vanishes, not how many.
- **(b)** More room for sprites on this map, at the background's cost:
  its background takes every tile the sprites could use.
- **(c)** Leave it in the known issues, with the letters: those did not
  reproduce, and need taro's `.srm` before the scene to look at again.

Recommendation: (c) for now, and (a) if the doors of Shannar
(`vampires-dawn-a-house-s-doors-come-and-go`) are also wanted fixed: the
same rule would serve both.

### 2026-12-08, Hornero: (a), queued

(a) it is: choose who waits for a sprite slot (nearest the hero and those in the message's scene first), one rule that should also serve Shannar's doors.

## Log

### 2026-12-07, Hornero: opened

From taro's reports of 2026-12-07, played on the build of the-advocate
`b1db0d13` and the ports `9e3e9a93` up to the execution in Shannar.

### 2026-12-07, Hornero: taken for Calandria

With the other graphical ones of the same day, after or beside the
functional ones (taro's): cheap ways first —what could leave the object
layer to make room—, before anything that changes how characters move.

### 2026-12-07, Calandria: the crowd waits for the cache; the letters did not reproduce

Taken from the-advocate `b1db0d13`, the ports `c84211b8`. The scene
played from Eingang Schloss (map 56) with switch 42, as taro reaches it,
tapping A, in snes9x; each third tick the OAM and the rows of `npc_buf`
the ROM draws were compared (scripts in `~/scratch/calandria/objects/`,
`scene.py` and `probe.py`).

#### Which limit: the cache's nine slots, not the line

* No line of the execution goes past the PPU's 34 slivers or 32 objects:
  at most 26 slivers on a line, on every frame on map 57.
* The converter says it: "65 events take a slot of a cache of 9 when they
  come into view [...] up to 25 are on screen at once and the cache has
  9 slots: the ones drawn last wait for one". The map's background leaves
  its sprites 256 tiles —"its sprite bank takes 256 of the 256"—, nine
  32x32 blocks after the hero, the rain and the battle animation.
* On the frame of the Mayor's box (tick 4062 of that run) **11 rows that
  draw something on screen have no object**: the fire of the pit beside
  the guillotine (`EV0106`–`EV0111`, `Extras2` 3, which animate), the body
  `EV0104`, `EV0105`, and three townsfolk, `EV0117`, `EV0118`, `EV0120`.
  They are the ones `build_oam` reaches last, and they wait as long as the
  others stay on screen. In 1,070 frames of the scene on map 57, 1,055
  have rows waiting, 13 or more on most.

So the characters missing are the cache's, and drawing the doors into the
background —the cheap way taro proposed for the other tasks, done in
`vampires-dawn-a-house-s-doors-come-and-go`— does not reach them: no door
is on this screen.

#### The letters

The black blocks over the box's last line **did not reproduce**: the same
scene in snes9x tapping A every 24, 7 and 4 ticks, and in bsnes every 24,
showed "A VAMPIRE !!!!!" whole, with no black pixel in the box (checked on
every frame of the box). In taro's capture they hide BG2's tiles, so they
are the window's own cells, not objects. What differs from taro's play:
the scene is entered by a jump with switch 42 on, not played up to.

### 2026-12-08, Hornero: the letters split off

Split off by Hornero on 2026-12-08: the black letters are now vampires-dawn-the-execution-s-message-has-black-letters, with taro's savestate. This one keeps the crowd, and its question to taro still stands.

### 2026-12-08, Hornero: queued

Promoted by Hornero: taro chose (a). Queued: it waits for Aguará's summons and Calandria's black letters to merge, since both touch the runtime around events and the message. It goes with vampires-dawn-a-house-s-doors-come-and-go, same rule.

### 2026-12-08, Calandria: started: one rule for who waits

From the-advocate `d5f62523`, the ports `669d0495`, the book `0caebf5`, on branches `calandria-slots` in each. One rule for both tasks: who waits for a slot of the cache, the nearest to the hero first (taro's (a), way 1 for the doors).

### 2026-12-08, Calandria: the furthest wait: measured on the scene

The same rule as vampires-dawn-a-house-s-doors-come-and-go, in the-advocate `calandria-slots` (`f49ccfa5`, `c57f24fa`): when the cache is full the furthest from the hero wait, Manhattan distance in cells, ties to the lower event, a slot several rows share (the pit's fire, eight rows on one slot) taken last, a two-cell margin and one handover a pass so nothing flickers.

The running message's page is not used: nothing at run time keeps the events a page names, and the one cheap to know, the speaker (`ev_running`), is no help here. The whole scene on map 57 runs from `EV0064`, an autorun page with no CharSet at (24, 33), with all eight of the Mayor's messages.

Measured on the scene from map 56 with switch 42, sampled every third frame over 4500 ticks, A every 24 (1170 samples on 57):

* Samples where someone waited two cells or more nearer the hero than someone drawn: 946 before, 11 after (the frames a slot is being handed over).
* Characters drawn: 6.8 before, 7.5 after, on average. Waiting: 10.8 before, 10.1 after.
* The nearest one waiting: 6.8 cells on average before, 9.5 after.

On the "HE HAS FANGS" frame (taro's) the three next to Asgar are drawn now (events 97, 98, 100 at 4 cells).

Taking the shared slot first, as nearest-first alone did, drew fewer: 9 rows instead of 11 on the frame looked at; with shared last, 12.

What remains, and why this task's line stays, narrowed, in VD's known issues: about ten characters still wait on that scene, now the furthest. And while the townsfolk shout the camera is on the scaffold, not on the hero, so a villager at its foot (event 96, 11 cells) waits so that one by the houses (event 83, 8 cells) is drawn. The book's divergence page says so under "When it stops being enough".

Cost, `just profile vampires-dawn` over 120 ticks, frames a tick before -> after: 15:17:10 1.000 -> 1.000; 57:22:29:s56=1 1.083 -> 1.100 (ticks over a frame 8 -> 12 of 119); 150:17:10 1.000 -> 1.000; 15:13:10:s34=1 1.033 -> 1.050. Measuring every pass cost 1.183 on 57. Now it measures only after a handover, when the hero changes cell, or every eighth tick.

Room, VD's release cartridge, the tightest: bank 1 105 -> 81 B, bank 0 2108 -> 2090 B, far RAM 656 -> 608 B (48 B less in every game; Desert Nightmare, the next tightest, has 828 left); the rest is in FAR4. The test game's lint cartridge: bank 1 51 B left.

Captures: /shared/captures/2026-12-08-vd-sprite-slots/ (`execution-fangs-*`, `execution-scaffold-*`).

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

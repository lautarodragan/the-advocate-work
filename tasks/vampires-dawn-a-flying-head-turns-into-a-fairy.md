---
name: "Vampires Dawn: the flying head turns into a fairy"
description: "On Irrenhaus leer (map 58), the head (event Kopf) that flies off when Asgar kills the guard alternates with a fairy's picture every ~12 frames from some point on"
type: bug
game: vampires-dawn
status: done
status-changed: 2026-12-08T19:08:24-03:00
created: 2026-12-07T18:00:57-03:00
author: taro
assignee: taro
agents: [Calandria]
---

taro, on 2026-12-07 (`/shared/bug-reports-etc/vampires-dawn/2026-12-07-shannar-new-bugs/Irrenhaus leer - head/bug.txt`, with some 210 frames there, `frame-113556.png` the first with the fairy):

> la cabeza que sale volando cuando Asgar mata al guardia, evento `Kopf`,
> parece tener una animación, a partir de cierto punto, que la transforma
> a un hada cada ~12 frames (12 cabeza, 12 hada, 12 cabeza, 12 hada,
> etc). podría estar relacionado con el evento `EV0009`. coinciden
> aproximadamente en posición. pero tal vez no tenga nada que ver.

![The first frame with the fairy](images/vampires-dawn-a-flying-head-turns-into-a-fairy/frame-113556.png)
![The event in the editor](images/vampires-dawn-a-flying-head-turns-into-a-fairy/editor.png)

## Log

### 2026-12-07, Hornero: opened

From taro's reports of 2026-12-07, played on the build of the-advocate
`b1db0d13` and the ports `9e3e9a93` up to the execution in Shannar.

### 2026-12-07, Hornero: taken for Calandria

With the other graphical ones of the same day, after or beside the
functional ones (taro's): cheap ways first —what could leave the object
layer to make room—, before anything that changes how characters move.

### 2026-12-07, Calandria: taken; the fairy is the head's own CharSet

Taken from the-advocate `b1db0d13`, the ports `c84211b8`; branches
`calandria-objects` in the-advocate, the ports and the book.

The fairy is not EV0009's: `VDTote`, character 1, facing down, is the
head in its middle column and a pink-haired girl in the other two. Kopf's
pages 2 and 3 draw it with "fixed graphic" (`animation_type` 4), which
RM2k never animates (`IsAnimated` is false, easyrpg's
`Game_Character::UpdateAnimation`). 12 frames head, 12 girl is the walk
cycle 1, 2, 1, 0 at speed 2: the head is being animated as it walks.

Why, read in the runtime: `EV0006` gives Kopf a first forced route
(`[36, 0, 37]`) **while its page is 1, which draws nothing** —so its slot
is born without `ROUTE_FIXED_GRAPHIC`—, then turns switch 84 on, which
gives Kopf page 2 with the fixed graphic, and then the route that flies
it. A page change on a slot a forced route holds (`route_ev + 20` =
$FFFF) went through `page_pose_into_slot`, which left such a slot alone
whole, the fixed-graphic mark included; and the second route reuses the
slot (`reused` in `route_for_event`), which does not set it either. So the
head walked its CharSet's columns. To be confirmed on the screen.

### 2026-12-07, Calandria: fixed: the page's fixed graphic holds under a forced route

`page_pose_into_slot` (`runtime/event_pages.s` in the-advocate) now takes
the new page's fixed-graphic mark before it looks at whether a forced
route holds the slot: RM2k's `SetupFromPage` sets the animation type under
a forced route too. Commit `10bef182` on `calandria-objects` in
the-advocate, with the test game's case `fixed-after-a-route` (map 29,
event 11 "Head", variable 2400 = 88, switch 2030: a route already running
when a page with a fixed graphic arrives) and its test in
`test-game/tests/test_locked_direction.py`. In the ports, on
`calandria-objects`, `tests/test_vampires_dawn_flying_head.py` flies the
head down map 58's corridor on both cores and checks its slot shows only
column 1, the head.

Verified: before the fix the head's slot cycled through columns 1, 2, 3
and 0 without the fixed mark once switch 84 was on, measured on the
ROM; with it the VD test is green on both cores, and so is the test game's
case. The whole chain, at the end,
in the report of the merge. To look at: map 58, the guard's head flying
down the corridor.

### 2026-12-07, Calandria: captures

Captures in `/shared/captures/2026-12-07-vd-object-layer/`: the head flying, a frame every 6 ticks.

### 2026-12-08, Hornero: merged, verified and delivered

Merged in the-advocate 916dfa94, the ports 044760f2 and the book bbfb3f8. Verified on the merged tree: just test, just lint with FluidR3, the ports' just build and just boot, and ABL's just tests, green. just test-game went 1595 passed with one red: the known pitch-versions flake on bsnes. Delivered to /shared/builds/vampires-dawn/.

### 2026-12-08, Hornero: done, taro's

taro, on 2026-12-08, after playing the build in Mesen:

> podemos cerrar todas estas :D acabo de probar el juego en Mesen. está andando mucho mejor

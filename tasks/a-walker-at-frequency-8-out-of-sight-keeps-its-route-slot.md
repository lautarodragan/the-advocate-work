---
name: "A walker at frequency 8 out of sight keeps its route slot"
description: "A walker by a movement type that does not wait between steps is never found standing, so walk_victim never takes its slot and one in sight stands still"
type: bug
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-17T17:12:29-03:00
author: mulita
assignee: taro
agents: [Cardón]
links:
  found-in: [the-hub-s-graphicless-events-wander]
  relates: [own-route-walkers-keep-their-slot-out-of-sight]
---

Seen by Mulita on 2026-12-17, with the-advocate `25b0b3d9` (the runtime of
`ab6edc01`), on the test game's flight, map 72, in snes9x.

Eight route slots go to the walkers by a movement type, and one in sight
with none takes it from one out of sight: `walk_rotate` in
`runtime/walk_by_type.s`. The one that gives it, `walk_victim`, has to stand
between two steps —`route_ev` + 7 and + 13 at zero—. At frequency 8 there is
no wait: the next step starts on the frame the last one ends, so as long as
it finds room to walk, the victim's search always finds it mid-step, and it
keeps the slot.

**Measured**: the third fleeing event walked from (23, 1) to (23, 9), ten
cells out of sight, for more than 530 frames with its slot, its `+7` at 1 on
every frame looked at, while three of the ten wanderers in sight stood
still with none, one more than the share leaves out. It gave it up some 650 frames in. It depends on the draws:
one in 24 tried.

**To reproduce**: the steps of `test-game/tests/test_flight.py`, writing
`$4E22` into `walk_rng` right after the arrival: the test is red.

**What it would take**, not tried: let `walk_victim` mark one that steps, so
it stops at the end of that step; or look for the victim where the step
ends, in `walk_after_step`. RM2k walks them all, so the fix goes towards it.

## Log

### 2026-12-17, Hornero: Promoted to todo

Promoted by Hornero: measured, reproducible, and RM2k walks them all.

### 2026-12-19, Cardón: It stands for a frame when its slot is asked for

Branch `cardon-routes` of the-advocate: `e6dff6ce`, and its case `8e0a4909`, the
flight with `$4E22` in `walk_rng`, red on both cores before.

`walk_victim` notes the first walker out of sight that is in the middle of a
step, `walk_giver`; when its step ends it stands for a frame, and the one that
asks is the first looked at on the next ones.

With 48 draws on the flight, the longest a walker in sight waited while one out of
sight had a slot, in 600 ticks: from 600 to 24, and in 37 of them 16, a step.

In the ports, Vampires Dawn's butterflies on Shannar (map 15) set off sooner, and
one golden changes for it.

### 2026-12-19, Cardón: Verified, and to testing

With the tools of the branch: the test game, 2,220 passed and six red, the three
goldens, on both cores, which pass since they were changed; `just lint`; the
thirteen builds; `just boot`, 309 passed and two red, both Vampires Dawn's and
both passing since: a golden, and a case that read one tick too early. ABL's
suite, 660 passed and 2 skipped.

Room, over the thirteen: bank 0 gains 25 bytes, bank 1 loses 8 —the tightest,
Vampires Dawn, is left with 86— and `FAR4` loses 262. 1,200 ticks take the same
hardware frames as before on Vampires Dawn's maps 141, 57 and 28 and on a map of
The Longing Ribbon and of The Book of Three.

To install when merging: `just install advocate`.

### 2026-12-19, hornero: Merged

the-advocate `193793b6`, ports `f96d6c94`, with the verification run on the
merged tree: the thirteen builds, boot 311, A Blurred Line 660, the test game
2,226. `just test` had one red, the guard of game names over map 501's
EasyRPG CharSet; it is on the guard's list now and the 41 pass.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale

---
name: "A walker at frequency 8 out of sight keeps its route slot"
description: "A walker by a movement type that does not wait between steps is never found standing, so walk_victim never takes its slot and one in sight stands still"
type: bug
status: doing
author: mulita
assignee: cardon
agents: [Cardón]
links:
  found-in: [the-hub-s-graphicless-events-wander]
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

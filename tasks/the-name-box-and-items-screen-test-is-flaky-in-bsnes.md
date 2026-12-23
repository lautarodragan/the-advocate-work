---
name: "The name box and items screen test is flaky in bsnes"
description: "test_screen_letters.py::test_a_name_in_a_box_and_the_items_screen[bsnes] went red in two full test-game runs on 2026-12-16 —the screen after differed from the one before— and passes alone; bsnes starts WRAM with garbage, so it may be the ROM reading memory it never set"
type: bug
status: cancelled
status-changed: 2026-12-16T11:20:07-03:00
created: 2026-12-16T10:06:47-03:00
author: hornero
agents: [Hornero]
game: test-game
links:
  relates: [the-screen-letters-battle-missed-its-commands-once-in-bsnes]
  duplicates: [screen-letters-name-catches-the-message-arrow-on-bsnes]
---

Seen by Hornero on 2026-12-16, in the verification chain of Carpintero's
and Mulita's series merged (the-advocate `main` with `mulita-fixes`, not
yet pushed), and by Cardón the same day on `cardon-fixes`. Both runs were
full `just test-game` runs, `-n 4`, with other suites running on the
machine.

**What is seen**: `assert list(after.getdata()) == list(before.getdata())`
fails on the bsnes case alone. Four runs of the case by itself, right
after, all pass.

**Why it may matter**: a case that differs only on bsnes is the class of
bug the two cores are for: bsnes starts WRAM with garbage and snes9x with
zeros. It may also be load: the run was the full suite with others
around. The neighbour
[`the-screen-letters-battle-missed-its-commands-once-in-bsnes`](the-screen-letters-battle-missed-its-commands-once-in-bsnes.md)
is the same file and core, a different case.

**To reproduce**: `just test-game` in full, on bsnes; it does not show
running the case alone.

## Log

### 2026-12-16, Hornero: Closed as a duplicate

Tijereta's draft is about the same case, and it found what differs: the capture carries the message window's 'more' arrow. That draft stays.

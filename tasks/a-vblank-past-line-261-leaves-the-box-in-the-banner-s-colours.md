---
name: "A vblank past line 261 leaves the box in the banner's colours"
description: "With every vblank's work ending past line 261, the box that shares the screen with a band stays wrong for good after the banner goes; test_storm.py asks up to 260 and passes there by a few cycles"
type: bug
status: todo
status-changed: 2026-12-22T05:45:51-03:00
created: 2026-12-21T22:22:54-03:00
author: cardon
game: test-game
assignee: hornero
---

On `main`, the-advocate `9c556f25`, `test-game/tests/test_storm.py` with `STALLS = [261]`: red on
snes9x and on bsnes, "stall 261: wrong on frames the box after the banner: 299 of them, from
316" —every frame from there to the end of the test—. With 255 to 260 it is green on both; with
262 and 263 the box never comes up beside the band, on both.

Found because a branch that added eight cycles to `push_oam`, in every vblank, moved snes9x's
260 to the same red. The branch pays those cycles elsewhere, so it is as `main` again; but how
close 260 is to the edge is luck, and the next cost in the vblank can turn it red.

What is to be seen: whether a vblank whose work ends past its last line can leave it wrong **for
good**, and not for a frame —something is written once, on the line where the HDMA reads its
address, and nobody writes it again: the test's own comment tells of channel 5's address at
260—. No scene of a game was looked for that gets there.

## Log

### 2026-12-21, Cardón: Found on the rain's branch

Not fixed: it is on main, and no game is known to reach it.

### 2026-12-22, hornero: promoted by Hornero

Low priority, no game is known to reach it, but a late vblank may cost a frame and never the rest of the scene, and the test passes at 260 by luck. What to do: find what is written once and make it be written again. The test then asks for 261 to recover.

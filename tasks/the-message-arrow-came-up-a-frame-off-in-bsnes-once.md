---
name: "The message arrow came up a frame off in bsnes once"
description: "The test game's screen-letters-name golden went red on bsnes in a full run: the box's pause arrow up where the golden has it off, 28 pixels; alone it passed. ABL's test_cores reds of October also showed a message window piece in bsnes only"
type: bug
game: test-game
status: draft
status-changed: 2026-12-15T18:57:28-03:00
created: 2026-12-15T18:57:28-03:00
author: carpintero
agents: [Carpintero]
links:
  found-in: [abl-test-cores-event-red-once-in-a-full-run]
---

Seen by Carpintero on 2026-12-15, in a full `just test-game -rfEs -n 8` on
the-advocate `carpintero-fixes` (`26846bf1` with main `73b4f5bd` merged and
that series' fixes; none touches the runtime), FluidR3 as the SoundFont,
bsnes built with `bsnes-audio-queue.patch`, the machine loaded by other
agents' suites.

`tests/test_screen_letters.py::test_a_name_in_a_box_and_the_items_screen[bsnes]`:
`screen-letters-name` differs from its golden in 28 of 57,344 pixels, rows
73 to 77, x 124 to 131: **the window's pause arrow is up in bsnes's
capture and off in the golden**. Run alone right after, both cores passed.

![bsnes's capture, left, and the golden, right](images/the-message-arrow-came-up-a-frame-off-in-bsnes-once/bsnes-and-golden.png)

The harness is frame-exact, so the machine's load does not move it; a
difference on bsnes alone points at its WRAM garbage. Where the arrow can
take it from: `msg_arrow` (`runtime/message_arrow.s`) counts `MSG_ARROW_T`
only while `MSG_KEY`, `msg_state`, `pick_active`, `FAR_MSG_AUTO` and
`FAR_MSG_PAUSE` say so, and both its objects (`ARROW_PENDING`) and its
change of cells wait for `vblank_line` to be early enough
(`ARROW_LATEST`): anything that makes the frame's work before it depend on
garbage moves the arrow a frame. Not looked into.

It is the same kind of red as
[`abl-test-cores-event-red-once-in-a-full-run`](abl-test-cores-event-red-once-in-a-full-run.md)'s
sightings of October —bsnes drawing a message window piece, an arrow in
the big picture's case, that snes9x did not—, which did not reproduce in
116 power-ons on 2026-12-15.

**How to reproduce**: the test above, many times on bsnes —a loop of fresh
consoles with `bsnes_entropy` High, comparing the capture at the same
tick—; the capture stays in `test-game/tests/snapshots/golden/`.

## Log

### 2026-12-15, carpintero: written

Found in the series' final test-game run; not fixed, outside the series.

### 2026-12-15, hornero: Left as a draft

Left as a draft by Hornero: seen once in a full run and not reproduced alone; it waits for a second sighting (relates to the bsnes one-frame reds of ABL's test_cores).

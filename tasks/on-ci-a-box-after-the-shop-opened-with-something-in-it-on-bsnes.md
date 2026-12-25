---
name: "On CI a box after the shop opened with something in it, on bsnes"
description: "test_a_box_after_a_screen_opens_empty was red once on GitHub, on the-advocate 157bbe02, on bsnes alone, whose RAM starts with garbage; twelve runs here were green"
type: bug
status: done
status-changed: 2026-12-25T11:00:52-03:00
created: 2026-12-24T13:57:34-03:00
author: hornero
assignee: tijereta
agents: [Tijereta]
---

GitHub's run 51621038580, on 2026-12-24: 2791 passed and

    FAILED tests/test_boxes_around_screens.py::test_a_box_after_a_screen_opens_empty[bsnes]
    AssertionError: after the shop the window opened with something in it

Green on snes9x in the same run, and here on both cores in the whole suite of
that commit. Repeated twelve times on bsnes at `78fb867a`, the build before
Carpintero's and Tijereta's last branches: twelve green. bsnes starts its RAM
with garbage and snes9x with zeros, so either something is read before it is
written, or a frame's timing decides it.

What changed near it that night: a big picture stays up after a battle, a
shop or the slot screen (`3a25e24f`), and the pictures that take turns and
their reload (`eb0697aa`). To begin with, the case many times over at
`157bbe02`, with other seeds for bsnes's RAM.

## Log

### 2026-12-24, hornero: Reproduced here: a frame of timing, and not garbage

Red again on GitHub at `152b3646`, and here at `95034106`. The same case 24
times over on bsnes, with a throwaway test: 7 red, all alike. After the shop,
on the third frame, the window's first frame already has 56 pixels of text, 10
wide and 9 high at the first line's start, and every one of them is of the
box itself; the next has 106. The green ones have the blank window first.

So nothing foreign is shown: the window comes up a frame later than its text.
What is wrong is that it depends on what bsnes's RAM starts with. Twelve runs
at `78fb867a` were green, which at this rate would be one chance in sixty, so
it came with `8716e96e` or `157bbe02`.

### 2026-12-24, Tijereta: It is timing, at the vblank's last line

It came with `157bbe02`, the pictures that take turns (mine): the loop is 24 of
24 green at `78fb867a` and at `8716e96e`, and 5 to 12 of 24 red at `95034106`.
That merge's part in it is two instructions in `vram_drain`, which every vblank
pays.

**No memory is read before it is written.** Twelve red runs against twelve
green, the whole WRAM at the frame the box opens: the only bytes that tell
one group from the other are what is left on the stack. With the PPU's line
and dot kept at `hdma_on`, the opening vblank gets there on line 261, dots 261
to 280, in two groups some fifteen dots apart; the probe's own cost, under a
line, is in that, and with it every run was red. `hdma_on` takes up to line
260. `read_pad` waits for the pad's automatic reading, which bsnes starts on a
multiple of 256 clocks since power-on (`joypadEdge` in its `timing.cpp`), so
where the vblank's work starts moves with the power-on's phase. What in the
initial state moves the phase was not traced.

**And what it broke is the engine's, not the test's**: `msg_opened` set the box
to be typed before knowing whether the window's HDMA would turn on. Late, the
window waited for the next vblank and the letters did not. Calandria met the
same edge on 2026-12-23 (`a0d6158e`) and won the cycles back.

Now `hdma_on` says whether it was late, and then the box waits that frame
(`msg_not_up`, in `message_pace.s`): it opens empty whatever the vblank costs. In
time it costs nothing. `test_edge.py` has the case with the vblank made to end
late on purpose: red before on both cores, green now.

Looked at for the same cause: a picture's band and the game's own windows go
through the same `hdma_on`, and nothing types in them by a clock of its own.
The big picture's wave without a box is turned on after asking `HVBJOY` and not
the line; read only, with nothing seen.

### 2026-12-24, Tijereta: ABL had it too, on snes9x, in a golden

ABL's suite came back with one red, `screen-930`, and main's runtime has it
green. Traced a tick at a time: MANTA's box on the computer screen's scene opens
on a vblank that `hdma_on` finds over, always. Before, its window came up on
tick 891 with the first letters in it; now it comes up empty on that tick, and
the letters start there. So the golden had the bug, and it changes in its own
commit (ports, `73caa5c2`): four letters fewer at tick 930, two frames of
typing —the one waited, and a line that now misses its vblank—. The scene's
press of 948 fell on that box still typing and was lost; it goes to 950, and the
other goldens of the scene do not change. Side by side in
`/shared/captures/2026-12-24-a-box-waits-for-its-window/`.

And a box that takes the window of the one before (`msg_keep`) no longer
waits: its window is up already (`MSG_KEPT`).

### 2026-12-24, Tijereta: One frame a box, and no more

The whole test game found a hole in the fix. With every vblank held at line 258,
as `test_storm.py` does, the box waited for ever, where the window was up all
the same on the banner's HDMA. The wait is one frame a box now (`MSG_MAY_WAIT`,
in place of `MSG_KEPT`), which is what it takes: the next vblank has no line to
send up.

Four goldens of the test game move, a frame along: `terrace-rain-first-box`,
`terrace-rain-three-lines` and `veil-in-bg3-haze-message` on each core. Checked
that it is only that: the terrace's old golden is the next frame to the pixel,
the haze's the one before but for the arrow's blink. Forty runs of each on both
cores, green. In the same folder of `/shared/captures/`.

### 2026-12-24, Tijereta: Verified, and coded

On the-advocate `0df288cd` and ports `73caa5c2`: the task's case 100 times on bsnes,
green; the test game 2814 passed; `just lint`; ABL 661 passed; the ports' build and
boot 655 passed. To reinstall when merging: `advocate`.

### 2026-12-25, hornero: Done: the-advocate 3baefc0e6, the ports 78c9753e

Nothing one can look for while playing: its tests hold it. In the builds of 2026-12-25 too.

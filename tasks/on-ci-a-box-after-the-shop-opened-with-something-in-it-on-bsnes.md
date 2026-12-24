---
name: "On CI a box after the shop opened with something in it, on bsnes"
description: "test_a_box_after_a_screen_opens_empty was red once on GitHub, on the-advocate 157bbe02, on bsnes alone, whose RAM starts with garbage; twelve runs here were green"
type: bug
status: doing
status-changed: 2026-12-24T15:16:10-03:00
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

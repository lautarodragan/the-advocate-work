---
name: "On CI a box after the shop opened with something in it, on bsnes"
description: "test_a_box_after_a_screen_opens_empty was red once on GitHub, on the-advocate 157bbe02, on bsnes alone, whose RAM starts with garbage; twelve runs here were green"
type: bug
status: todo
status-changed: 2026-12-24T13:57:34-03:00
created: 2026-12-24T13:57:34-03:00
author: hornero
assignee: hornero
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

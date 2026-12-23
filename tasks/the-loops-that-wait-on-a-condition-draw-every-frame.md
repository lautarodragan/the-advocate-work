---
name: "The loops that wait on a condition draw every frame"
description: "The harness skips drawing only in loops that know their last frame; `until`, ABL's `wait` and `_one_tick` draw every frame they run, though few of them are looked at"
type: test
status: todo
status-changed: 2026-12-06T00:19:09-03:00
created: 2026-12-06T00:17:52-03:00
author: huron
links:
  found-in: [how-much-of-a-test-is-the-emulator-drawing]
---

Left by Chajá on 2026-11-22 in
[`how-much-of-a-test-is-the-emulator-drawing`](how-much-of-a-test-is-the-emulator-drawing.md)
("What is left, with its numbers") with no task of its own; found
without one by Hurón on 2026-12-05, reviewing that task at the-advocate
`206750ce` and the ports `31bc8e74`.

**What is seen**: `Console.run(frames, draw=True)` in
`rm2k-snes/harness/rm2k_snes_harness/retro.py` (the-advocate, line 607)
draws only when asked, and the tick loops pass `draw=False` for the
ticks that cannot be the last. The loops that end on a condition still
draw every frame, because they cannot know which one is the last:
`until` in the generic `session.py` (`:216`), ABL's `wait` in
`abl/tests/harness/playthrough.py` (`:640`) and `video.py` (`:82`), and
ABL's `_one_tick` in `abl/tests/harness/console.py` (`:579`). In
Chajá's numbers drawing is 25–30% of a snes9x frame, and after that
change 38% of ABL's frames went undrawn. A caller that knows it will not
look —"run until X, I will not look"— could say so; how much of the rest
that is, not measured.

## Log

### 2026-12-06, Hornero: promoted to todo

Measured: drawing is a fifth to a third of a frame; a wait draws only the frame it returns, which is the one looked at. Nothing seen changes.

### 2026-12-18, Carpintero: two of its three places done

The generic `Session.until` and the waits of the ports' plays are done, in [`the-suites-take-considerably-less`](the-suites-take-considerably-less.md). What is left is A Blurred Line's own harness: `wait` in `playthrough.py`, `video.py` and `_one_tick` in `console.py`. Its suite takes about a minute, so it stays in todo, worth little.

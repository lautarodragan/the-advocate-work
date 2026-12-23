---
name: "A line that starts at LINE_LATEST ends inside the margin"
description: "A box's line that goes up on the last lines `upload_line` allows, 245 and 246, ends its vblank writes on 259 and 260, inside the vblank but past the three lines of margin the test game's vblank tests ask for; `test_face_sides.py` stops its stalls at 244"
type: bug
status: draft
status-changed: 2026-12-10T03:06:02-03:00
created: 2026-12-10T03:06:02-03:00
author: carpintero
agents: [Carpintero]
links:
  found-in: [a-box-with-another-face-closes-the-window-between]
---

Found by Carpintero on 2026-12-10, measuring the vblank cost of
[`a-box-with-another-face-closes-the-window-between`](a-box-with-another-face-closes-the-window-between.md).

**What was measured**: `tests/test_face_sides.py` in the test game, with its
`STALLS` widened to `[241, 243, 245, 246, 248, 252]`, on the-advocate's
59ff4aba (before that task) and on its branch `carpintero-face` alike: with
the stall at 245 and 246 a window write ends on line 259 and 260, on snes9x
and bsnes, past `VBLANK_LAST - MARGIN`, 258. 241, 243, 248 and 252 pass (from
248 the ceiling's forced blank takes the line, and is not counted).

**Why it matters, or not**: 259 and 260 are still inside the vblank, which
ends after 261, so nothing is lost on the emulators; the margin is there
for the console's timing, which differs from theirs. `LINE_LATEST`, in
runtime/messages.s, is `261 - 12 - 1 - 2`: twelve lines for the 1920 bytes,
one for the face's step, two of margin; the test's `MARGIN` is three, and
its comment names `LINE_LATEST (246)` among the lines it brings the upload
to, but its list stops at 244.

**What to do** is not in doubt as a direction —either `LINE_LATEST` a line
or two earlier, which costs a box's pace on the heaviest maps a vblank now
and then, or the test's margin and stalls brought to what `LINE_LATEST`
promises—, but which one is a judgement on how much margin the console
needs, which nobody has measured on the console.

**How to reproduce**: widen `STALLS` as above and run
`pytest tests -k face_sides` in the test game after `just build`.

## Log

### 2026-12-10, Carpintero: opened

Opened as a draft; not fixed in the face task, whose own step
(`msg_face_put`, `FACE_PUT_LATEST`) keeps the three lines.

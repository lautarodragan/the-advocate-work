---
name: "An adoption can run into the vblank and lose two frames"
description: "The text layer checks the line once before resolving, choosing and adopting a row; on the items' and skills' lists that run sometimes ends past the vblank's start, the screen's loop misses the pad's read and that frame and the next typeset nothing"
type: bug
status: cancelled
status-changed: 2026-12-14T18:18:19-03:00
created: 2026-11-29T07:12:13-03:00
assignee: hornero
agents: [mulita]
author: mulita
links:
  found-in: [holding-an-arrow-scrolls-a-list-slower-than-rm2k]
---

Seen by Mulita on 2026-11-29, measuring
[`holding-an-arrow-scrolls-a-list-slower-than-rm2k`](holding-an-arrow-scrolls-a-list-slower-than-rm2k.md),
with the-advocate `e9c2f5fe`, in ABL's `release` on Mesen2 with the
harness's line profiler.

**What is seen**: nothing on screen one can point at. Some scrolling
steps of the items' and skills' lists take two frames more than the
others: tapping down once on the items' last row (case
`items-screen-many`), the frame after the screen writes its records is
nothing but `wait_vblank`'s spin and the scroll shows on frame 8; holding
down over Talan's skills (case `skills`), two such frames in 100.

**Why**: `tl_step` checks the line against `TL_LAST_STEP` (180) once,
before resolving, choosing and adopting, and does all three. On the
items' list, right after the screen wrote all its rows, resolving them
went from line 143 to 189, choosing to 205 and adopting the first row to
227. On the skills' list, adopting a row of two columns of names is some
36 lines after a choice of 15: a step that started at 173 adopted until
227. Then the screen's loop reaches `read_pad` after the pad's automatic
read and waits for the next frame's: the rest of that frame and the whole
next one typeset nothing, the loop skips that frame, and a press of one
frame could be lost.

**What would fix it**: looking at the line again before choosing and
before adopting, against what that step costs —the rows written, the
source row's inked columns—. Fixed checks were tried and cost frames
elsewhere, because they also make wait the steps that fitted: a check at
`TL_LAST_STEP` after resolving and another before adopting made the
equipment's "choose body" 7 frames, and the check after resolving alone
made its "back from body" 11, one more than
`test_menu_equipment_frames_drawing.py` allows in both; a check at 205
after resolving did not catch the items' case. Lowering `TL_LAST_STEP` to
160 made the items' pace a little worse.

## Comments

### 2026-12-08, Hornero: a question for taro: is two frames now and then on the lists worth chasing

**What to decide**: whether to work on it at all. Nothing on screen
shows it: some scrolling steps of the items' and skills' lists take two
frames more than others (on the skills, two in a hundred while holding
down), and a one-frame press could be lost in them.

**Options**:

* (a) **checks against what each step costs** —the rows written, the
  inked columns— before choosing and before adopting, as the draft
  proposes: the fixed checks tried cost frames elsewhere (the
  equipment's "choose body" to 7, "back from body" to 11) and broke
  `test_menu_equipment_frames_drawing.py`, so it is measuring work with
  no promise;
* (b) **leave it**, closed, with the measurements kept here.

**Recommendation**: (b), or a `wishlist`: it is invisible, rare, and
every fixed attempt made something visible worse. Unless a lost press is
something you have felt while playing.

### 2026-12-14, taro: an answer: (b)

> (b)

### 2026-12-14, Hornero: Closed

Closed as cancelled, with the measurements kept here.

## Log

### 2026-12-14, Hornero: Closed: taro chose (b)

taro chose (b): left as it is. Nothing on screen shows it, and every fixed attempt made something visible worse. The measurements stay in this task.

---
name: "A parallel System change under a face may repaint it"
description: "A ChangeSystemGraphics from a parallel page while a box with a face is up would likely still stamp the window over the face's cells, putting them in the window's palette; deduced from the code, not reproduced, and not seen in any game"
type: bug
status: draft
status-changed: 2026-12-04T23:02:26-03:00
created: 2026-12-04T23:02:26-03:00
author: chaja
links:
  found-in: [vampires-dawn-a-face-in-the-wrong-palette-on-the-graveyard]
  relates: [a-teleport-from-a-parallel-page-under-an-open-box]
---

Left by Chajá on 2026-12-04, fixing
[`vampires-dawn-a-face-in-the-wrong-palette-on-the-graveyard`](vampires-dawn-a-face-in-the-wrong-palette-on-the-graveyard.md)
(the-advocate `chaja-graveyard`, `e42715ed`): that fix uploads the System
in its vblank before the box's line, so a change right before a box with
a face lands before the face's steps. A change from a **parallel** page
while such a box is already up would still reach `stamp_window`, which
writes the window's cells in palette 0, the face's included.

Deduced from the code only: not reproduced, and no page of any port is
known to do it. Noted in `test_change_system.py`'s docstring, among
what nobody checks.

**To reproduce**: a test game case with a parallel page that changes the
System while a box with a face is shown.

## Log

### 2026-12-04, Hornero: opened as a draft

From Chajá's report: a finding not fixed is a draft.

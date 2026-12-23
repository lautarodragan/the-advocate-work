---
name: "A composed window line waits two to four vblanks to go up"
description: "After a press in a ShowWindow list, the line already composed waits 2 to 4 vblanks before it is uploaded: sw_vblank arrives after SW_LINE_LATEST. Cause not found; it is the rest of the notebook's lag"
type: bug
game: zounds
status: draft
status-changed: 2026-12-15T02:03:56-03:00
created: 2026-12-15T02:03:56-03:00
author: aguara
assignee: hornero
agents: [Aguará]
links:
  found-in: [zounds-the-notebook-window-flickers-clashes-with-messages-and-leaves-its-cursor]
---

Found by Aguará on 2026-12-15, doing
[`zounds-the-notebook-window-flickers-clashes-with-messages-and-leaves-its-cursor`](zounds-the-notebook-window-flickers-clashes-with-messages-and-leaves-its-cursor.md)
(the-advocate a0e4df2f). With `sw_cursor_fast` the cursor in Zounds'
notebook went from 24 to 12 frames until still going down, and from 21 to
10 going up. What is left is not ShowWindow's own composing: after the
press, the composed line waits 2 to 4 vblanks to go up, because
`sw_vblank` arrives after `SW_LINE_LATEST`. Erasing the pictures changes
nothing. The cause was not found.

## Log

### 2026-12-15, Hornero: Opened

Opened from Aguará's report: the measured remainder of the notebook's lag, with no cause found yet.

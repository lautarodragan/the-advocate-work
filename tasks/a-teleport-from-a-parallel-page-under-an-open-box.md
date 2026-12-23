---
name: "A teleport from a parallel page under an open box"
description: "What RPG_RT does when a parallel page teleports while another page's message box is open, and whether our map load breaks the box as the harness's jump did; not seen in any game"
type: research
status: draft
status-changed: 2026-12-07T07:37:11-03:00
created: 2026-12-07T07:37:11-03:00
author: hornero
links:
  relates: [the-harness-jumps-to-a-map-with-a-box-up, a-parallel-system-change-under-a-face-may-repaint-it, a-parallels-teleport-or-screen-does-not-wait-for-anothers-box]
---

From [`the-harness-jumps-to-a-map-with-a-box-up`](the-harness-jumps-to-a-map-with-a-box-up.md):
a map loaded under an open box breaks it —the map's tiles in the
window, the face in the window's palette—. The harness got there by
forcing a door from outside; the game could only get there by a
`Teleport` from a parallel page while another page's box is open. First
what RPG_RT does then (waits for the box? closes it? carries it to the
new map?), then whether any port has such a page, then whether our load
breaks the box. The same family as
[`a-parallel-system-change-under-a-face-may-repaint-it`](a-parallel-system-change-under-a-face-may-repaint-it.md).

Not seen in any game: deduced from the capture above.

## Log

### 2026-12-07, Hornero: opened as a draft

Not reproduced; whether it is worth looking at is not clear until a port
is found that does it.

### 2026-12-17, Calandria: the first question answered

RPG_RT waits: `CommandTeleport` returns false while a box is active, whoever's
it is (easyrpg-player, `game_interpreter_map.cpp`). The console does not, seen
in the test game:
[`a-parallels-teleport-or-screen-does-not-wait-for-anothers-box`](a-parallels-teleport-or-screen-does-not-wait-for-anothers-box.md).
Whether the load breaks a plain box was not looked at.

---
name: "A box elsewhere closes the window between"
description: "Two boxes in a row keep the window up, with another face too since 2026-12-10, but not when the second goes to another place or has another background: there it still closes and opens again, where RM2k keeps it up and moves it at once"
type: bug
status: draft
status-changed: 2026-12-10T03:06:02-03:00
created: 2026-12-10T03:06:02-03:00
author: carpintero
agents: [Carpintero]
links:
  found-in: [a-box-with-another-face-closes-the-window-between]
---

Split by Carpintero on 2026-12-10 out of
[`a-box-with-another-face-closes-the-window-between`](a-box-with-another-face-closes-the-window-between.md),
which taro asked for with the face first:

> Doing it when the background changes has lower priority — since there's a ton of pixels changing in the screen, those situations aren't as obvious; nor are they as frequent, either. If it costs more, we can leave it out of this task (and create a draft for it).

**What is seen**: a box the page opens on the tick the one before closed
keeps the window up —and changes its face whole in it— unless it goes to
another place or has another background: a `MessageOptions` in between that
moves the window or takes its background away, the hero's dodge sending it
to the other edge, or a face after a bare box —a face forces the
background—. Those still close the window for some five frames and open it
again, where RM2k keeps it up and moves it at once (`InsertNewPage`, easyrpg's
`window_message.cpp`).

**Why it was left out**: it costs more than the face. The window's place is
its HDMA tables —which lines show the window's tilemap, the objects' mask,
the face's palette table per position, a band sharing channel 5 cut around
it—, built only in the vblank the box opens (`msg_hdma_build` in
`runtime/message_place.s`). Kept up across a move, the old box would show in
the new place, or the new one's blank lines in the old place, for the four
frames its lines go up; doing it cleanly means building the new place's
tables with the window's text bands showing blank lines, which there is no
VRAM for —the background under the text is in the text's own tiles—, or
moving the window only once the lines are blank, with the old one still
shown in the old place meanwhile.

**How to reproduce**: none of the test game's cases has a `MessageOptions`;
a page with two boxes and a `MessageOptions` that moves the window between
them shows it. `msg_keep`, in `runtime/message_place.s`, compares
`MSG_PLACE` with `MSG_PLACE_WAS`.

## Log

### 2026-12-10, Carpintero: opened

Opened as a draft while doing the face change, at the-advocate's branch
`carpintero-face`.

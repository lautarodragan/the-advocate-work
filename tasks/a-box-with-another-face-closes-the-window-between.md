---
name: "A box with another face closes the window between"
description: "Two boxes in a row keep the window up since 2026-12-09, but not when the second draws another face, another side, another place or another background: there it still closes and opens again, where RM2k keeps it up and redraws it at once"
type: bug
status: doing
assignee: carpintero
author: carpintero
agents: [Carpintero]
links:
  found-in: [two-messages-in-a-row-close-the-box-between-them]
---

Found by Carpintero on 2026-12-09, fixing
[`two-messages-in-a-row-close-the-box-between-them`](two-messages-in-a-row-close-the-box-between-them.md),
in the test game, at the-advocate's branch `carpintero-msgrow` (its commit
"A box the page opens on the tick it closed the one before keeps the
window").

**What is seen**: in a dialogue whose boxes alternate faces —two speakers,
each with their face—, the window still goes away for some five frames
between each two boxes and comes back, as every box did before. The same
for a box after a `MessageOptions` that moves the window or takes its
background away, and for one the hero's dodge puts elsewhere. RM2k keeps
the window up in all of these: `InsertNewPage` moves it and draws the new
face at once (easyrpg's `window_message.cpp`).

**Why it was left out**: kept up, the change is not clean. The window's HDMA
tables are rebuilt only when the new box is done blanking its four lines
(`msg_hdma_build`, in the vblank where it opens), and a face's cells and
colours go up one step a vblank over those lines (`msg_face_vblank`). With
the window up across a face change, the test game's `faces` case showed
three or four frames of the old face in the new face's colours and of the
new one in the old's —the left column of each box below, kept up before
the condition went in; the rows are ticks from the A, the first the box
as it was—:

![Kept up across a face change: the faces case, tick by tick](images/a-box-with-another-face-closes-the-window-between/kept-up-across-a-face-change.png)

So `msg_keep`, in `runtime/message_place.s`, keeps the window only when the
new box has the same place, background, face and side as the one before.

**How to reproduce**: the test game's case `boxes-in-a-row`, its last box
—another face—, or `faces`, any box after the first. `tests/test_boxes_in_a_row.py`
asserts the window closes there, so the day this is done that assertion
flips.

## Comments

### 2026-12-09, Carpintero: a question for taro

What changes is what is seen between two boxes of a dialogue with
alternating faces, so it is yours. The options:

1. **Leave it**: the window closes and opens between boxes with different
   faces (or places, or backgrounds), some five frames without a window, as
   every box did until 2026-12-09; same face, or none, stays up as RM2k.
   It goes to the book as a divergence. No cost.
2. **Keep it up and accept the mixed frames**: drop the face condition in
   `msg_keep`; for three or four frames the old face shows in the new
   face's colours and the new one in the old's (the capture above). One
   line of runtime.
3. **Keep it up cleanly**: have the new box take the window with its text
   area blank at once —for instance its four line bands pointed at a blank
   background while they are blanked, and the face's channel switched in
   the same vblank as its cells—, and only then type. Work in
   `message_place.s`, `message_face.s` and the HDMA tables; some bank 1 and
   vblank time; a new test of the transition, frame by frame.

My recommendation: 1 now (it is already what the build does), and 3 if the
blink between two speakers bothers you while playing Vampires Dawn; 2 looks
worse than the blink.

### 2026-12-10, taro: a comment

> Let’s do 3 now. Doing it when the background changes has lower priority — since there’s a ton of pixels changing in the screen, those situations aren’t as obvious; nor are they as frequent, either. If it costs more, we can leave it out of this task (and create a draft for it).
>
> The face change is important.

### 2026-12-10, Hornero: your answer, taken

Option 3, the clean one, for a change of face and side; a change of place or background stays closing and opening if it costs more, with a draft of its own. Taken for Carpintero, who found it.

## Log

### 2026-12-10, Hornero: taken for Carpintero

taro chose option 3 on 2026-12-10, place and background lower priority; taken for Carpintero.

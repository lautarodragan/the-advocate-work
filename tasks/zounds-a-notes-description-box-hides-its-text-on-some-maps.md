---
name: "Zounds: a note's description box hides its text on some maps"
description: "On map 47, by the crack, the description's box picture covers the transparent message's letters once its fade-in ends; in the debug room the letters stay above it, in both cores"
type: bug
status: testing
status-changed: 2026-12-15T05:37:19-03:00
created: 2026-12-15T00:46:21-03:00
author: aguara
assignee: taro
agents: [Aguará]
links:
  found-in: [zounds-the-notebook-window-flickers-clashes-with-messages-and-leaves-its-cursor]
---

Found by Aguará on 2026-12-15, working on
[`zounds-the-notebook-window-flickers-clashes-with-messages-and-leaves-its-cursor`](zounds-the-notebook-window-flickers-clashes-with-messages-and-leaves-its-cursor.md),
whose issue 2 this is: the part that task did not fix.

A note's description in common event 40 is a transparent message
(`MessageOptions [1, 2, 0, 0]`) over picture 10, `Zounds_Dialogue_4`. The
picture is a blue gradient with a white rim, which fades in for 0.8 s with
no wait. In RPG_RT the message window covers the pictures. Here pictures
are objects at priority 3: the book's divergence "They go above the
message window", in `what-pictures-as-sprites-do-not-model.md`. An opaque
window masks the objects under it. A transparent one does not.

**What taro saw**, on map 47 by the crack, in
`/shared/bug-reports-etc/zounds/open-and-read-first-note/`:

* the text starts without the box (33247-33257);
* the box is half transparent from 33259 to 33282;
* at 33283 the box is opaque and the letters are gone, until 33431.

**What does not reproduce it**: the debug room, map 1000, in snes9x and in
bsnes, with the same note. There the box is in slot 15 with the selector
in 14, and the message is transparent and at the bottom (`MSG_PLACE` $06).
The letters stay above the picture for the whole message. Frames are in
`~/scratch/aguara/notebook-window/repro/` (`bsnes-box.png`, `box.png`),
taken with the-advocate's `aguara-notebook-window` (a0e4df2f) and the
ports' (8eaaf114).

So what puts the letters above or below the picture depends on the map.
Two leads, neither checked:

* map 47 is drawn another way, for example painted (`paint_table`, where
  the letters and the painting swap BG1 and BG2 on the window's lines);
* or something on map 47 delays the System swap that `ChangeSystemGraphics`
  makes before the message, past the message's start. `stamp_window`
  would then lay the framed planes over the bare ones, and the frame
  would come out opaque.

A first try with `go_to_map(47, …)` landed on the map's arrival messages,
and the notebook opened late. A cell clear of them is the next step.

The fix depends on which lead it is. If it is the priority, it is a look
choice for taro: pictures at priority 1 while a transparent box is up, or a
System cut from `Zounds_Dialogue_4` with an opaque box in place of the
picture, as the notebook did. If it is the swap, it is a bug with only one
right fix.

## Log

### 2026-12-15, Aguará: Fixed with its parent

Folded into zounds-the-notebook-window-flickers-clashes-with-messages-and-leaves-its-cursor. Two fixes:
- The runtime puts pictures under a bare message's letters (the-advocate 6b2c6175).
- The description is an opaque window of `Zounds_Notas_Nota` on every map (ports 8b363bc7).

Map 47 had no box at all: common event 40's pictures do not fit beside it. The parent's log has the measurements.

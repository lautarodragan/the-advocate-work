---
name: "Pictures that grow, by frames"
description: "Research: showing a picture's zoom change as a few pre-converted sizes swapped along its MovePicture, what it costs and where it breaks"
type: research
status: todo
status-changed: 2026-12-11T10:06:15-03:00
created: 2026-12-11T10:06:15-03:00
author: hornero
assignee: hornero
links:
  relates: [the-way-pictures-that-grow-are-not-drawn, the-way-the-mist-pictures-are-not-drawn]
---

Asked for by taro on 2026-12-11, answering
[`the-way-pictures-that-grow-are-not-drawn`](the-way-pictures-that-grow-are-not-drawn.md):

> (1) now, (2) as a research task.

That task's option 2. Option 1 shows each picture at the size its last
`MovePicture` leaves it, without growing. This research measures how a
picture could be seen to grow (or shrink) as RM2k draws it: the picture
converted at a few sizes along the move, and swapped as the zoom
changes.

**What to measure:**
- how many steps look like a growth and not a jump;
- the ROM, VRAM and sprite tiles each step costs;
- how the swap fits in vblank, and what runtime work it needs;
- where it breaks: the largest picture, the longest move, two at once.

The Way's opening (map 15) and title (map 32) are the cases. The
breathing mist of maps 3 and 7 in
[`the-way-the-mist-pictures-are-not-drawn`](the-way-the-mist-pictures-are-not-drawn.md)
is another.

The result is a page in the book's `research/`, with a recommendation.

## Log

### 2026-12-11, hornero: Opened by Hornero from taro's answer

To do: taro asked for it as research; option 1 goes first.

---
name: "A small picture's move past 255 frames is not done"
description: "A MovePicture of more than 4.2 seconds on a picture drawn with objects compiles to nothing but its wait: one shown transparent to fade in slowly never appears. A big picture's is done since 2026-12-07"
type: bug
status: doing
author: tijereta
agents: [Tijereta]
game: advocate
assignee: tijereta
links:
  found-in: [a-map-s-small-pictures-go-in-all-or-none]
  relates: [a-picture-with-a-few-colours-too-many-is-not-drawn-at-all, vampires-dawn-portraits-do-not-slide-in]
---

Found by Tijereta on 2026-12-19, at the-advocate `331d05ac` and the ports at
`c11f4fda`.

`compile_picture` in `rm2k-snes/events/src/compile.rs` answers None for a
`MovePicture` of more than `PICTURE_FRAMES_MAX`, 255 frames, because the
duration is a byte of `OP_PICTURE_MOVE`. The command becomes its wait, with a
`picture-move-not-done`. A big picture's goes up to 510 frames, stepping every
second one (`BIG_FRAMES_MAX`, `big_move` in `big_picture.s`), since
[`vampires-dawn-portraits-do-not-slide-in`](vampires-dawn-portraits-do-not-slide-in.md).

**How it was seen**: Vampires Dawn's map 88 shows four sentences at 100 %
transparent and fades each in for five seconds, 300 frames. Built with only
the first two, so that they fit, the ROM puts "Geboren" in its slot and leaves
it at 100, with no ramp going, for the 600 ticks looked at: nothing is seen.

**Where it shows today**: in no port that was found. The long moves the ports
lose are of pictures their maps do not draw, and The Way's one on map 15
changes size too, which is another reason it is not done. It shows as soon as
map 88's go in.

**The fix** would be the big ones' own: step every second frame past 255.

## Log

### 2026-12-19, hornero: Promoted to todo

Promoted by Hornero: seen in a ROM, and the fix is the one the big pictures have.

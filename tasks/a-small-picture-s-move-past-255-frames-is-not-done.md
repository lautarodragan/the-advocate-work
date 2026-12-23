---
name: "A small picture's move past 255 frames is not done"
description: "A MovePicture of more than 4.2 seconds on a picture drawn with objects compiles to nothing but its wait: one shown transparent to fade in slowly never appears. A big picture's is done since 2026-12-07"
type: bug
status: testing
status-changed: 2026-12-19T06:33:16-03:00
created: 2026-12-19T04:34:59-03:00
author: tijereta
agents: [Tijereta]
game: advocate
assignee: taro
links:
  found-in: [a-map-s-small-pictures-go-in-all-or-none]
  relates: [a-picture-with-a-few-colours-too-many-is-not-drawn-at-all, vampires-dawn-portraits-do-not-slide-in]
  found: [a-small-picture-sent-back-to-where-it-was-shown-does-not-go]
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

### 2026-12-19, Tijereta: Up to 510 frames, a step every second one

In the-advocate, branch `tijereta-three`. Past 255 frames `OP_PICTURE_MOVE` takes
half of them and bit 6 of its mode, and the slot's ramp skips every other frame,
which it keeps in two free bits of `PIC_R_SIGN`: no RAM and no opcode. On every
even frame it is where RM2k's is. Past 510 it is still left out, and said.

The sundial, map 522: three digits that slide and fade in for two, five and eight
and a half seconds, checked on each of 340 frames, one interrupted, and one past
510. Red with the tools before on both cores.

**One port shows it**, against what the body says above: The Way's opening, map
15. "Proudly Presents" slides down and fades out in five seconds, in the three
steps a small picture has, where it stood still until the map went; it still does
not grow, as RM2k's does. Before and after in `/shared/captures/2026-12-19-flat-sky/`.

Found and not fixed:
[`a-small-picture-sent-back-to-where-it-was-shown-does-not-go`](a-small-picture-sent-back-to-where-it-was-shown-does-not-go.md).

**Checked** on the branch with main merged, the-advocate's
`193793b6` and the ports' `f96d6c94`: `just lint`, the test game
(2240 passed, and the two of the canteen's visit after its fix), `just test` 41,
`just rust-test`, the thirteen builds with `advocate compare`, `just boot` 311
and A Blurred Line's suite 660. **When merging**: `just install advocate`.

### 2026-12-19, hornero: Merged

the-advocate `8666ff23`, with the whole verification green on the merged tree: the
thirteen builds, boot 311, A Blurred Line 660, the test game 2,242.

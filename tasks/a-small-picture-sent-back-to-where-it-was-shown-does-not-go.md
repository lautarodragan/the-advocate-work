---
name: "A small picture sent back to where it was shown does not go"
description: "A MovePicture whose place is its ShowPicture's compiles to one with no place, so a picture drawn with objects that another move took elsewhere stays there: a menu's bar that slides in and out again does not slide out"
type: bug
status: doing
author: tijereta
agents: [Tijereta]
game: advocate
assignee: tijereta
links:
  found-in: [a-small-picture-s-move-past-255-frames-is-not-done]
  relates: [bank-1-is-nearly-full-in-three-ports]
---

Found by Tijereta on 2026-12-19, at the-advocate's branch `tijereta-three`
(from `0f9cb086`), writing the sundial's test.

**What happens**: `compile_picture` in `rm2k-snes/events/src/compile.rs` leaves
the place out of `OP_PICTURE_MOVE` when it is the one every picture of that
number is shown at —`stays`, without `PICTURE_MOVES`—, and `pic_move` then
leaves the picture where it is. That is right for one that never left, and wrong
after another move took it away: RM2k takes it back.

**How it was seen**: the test game's map 522, with its digit 2 shown at
(60, 80), sent to (260, 80) and, on the way, sent back to (60, 80) in half a
second: the ROM stops it at the pixel it had got to, 156 of ours and not 44, and
only its transparency goes. The test sends it to (80, 80) instead.

**Where it can show**: pages that show a picture at a place, move it, and move
it back to that same place are in A Blurred Line (common event 16, a selector),
El Dorado (map 13), Sunset Over Imdahl (the mirrored boxes, number 20, on a
dozen maps), The Way (common event 172), Vampires Dawn (common events 28, 43
and 44) and Zounds (its bars: maps 2 and 136, common events 21, 44 and 68). Read
from their `data/`, not looked at on screen: a number the map shows at two
places is not affected, nor is a big picture, whose move always carries its
place.

**The fix** looks like dropping `stays`: the command takes the same bytes with
the place, and for a picture that has not moved `pic_place` gives the corner it
is already at. It changes bytes in every port with a move like that, so it wants
its own `advocate compare`.

## Log

### 2026-12-19, hornero: Promoted, and taken by Tijereta

Promoted by Hornero: reproduced, the line is named, and RM2k takes the picture
back. A selector of A Blurred Line and Zounds' bars are among what it reaches.

### 2026-12-19, hornero: Queued

Not started yet: Tijereta takes it when the verification of the merge it was
found in ends, so that no more than three heavy things run at once.

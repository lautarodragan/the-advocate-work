---
name: "A small picture sent back to where it was shown does not go"
description: "A MovePicture whose place is its ShowPicture's compiles to one with no place, so a picture drawn with objects that another move took elsewhere stays there: a menu's bar that slides in and out again does not slide out"
type: bug
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-19T06:33:16-03:00
author: tijereta
agents: [Tijereta]
game: advocate
assignee: taro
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

### 2026-12-19, Tijereta: It goes back, and no port shows a change today

In the-advocate, branch `tijereta-room`. `stays` is gone from `compile_picture`:
every move carries its place. `git blame`: it dates from 885c4cc3, when a move
did not move and the place only said which picture was meant, and stayed when they
began to (11b1d03e). It protected nothing that is needed: a picture shown by
variables or with the map has no place in its key, so its moves already carried
theirs, and one with the map still goes nowhere by its own rule. One the
converter puts with the map though it says the screen is on a map RM2k never
scrolls: shown and moved, it lands on the same pixel. With the bit always set, a
second commit drops it: seven bytes of bank 1 less.

The shuttle, map 540: two digits sent away and back, one from halfway, and a
third whose move is to its own place. Checked frame by frame. Red with the tools
before, on both cores.

**Which ports change**, reading the compiled events of the thirteen before and
after: nine, and the other four (Dooms 2, Ib, LISA, Sunset) are equal byte for
byte. A Blurred Line 4, 81 and 295; The Book of Three 66, 67 and 70; Desert
Nightmare 1, 9, 187 and 189; El Dorado 8; The Frozen World 140; The Longing Ribbon
96 and common event 15; The Way 1 and 14; Vampires Dawn 6, 56, 120, 194, 231, 312,
313, 324, 339, 344, 348, 394 and common event 50; Zounds 1, 10, 18, 97, 122 and
common events 20 and 40. **None of them looks different**: all are fades of a
picture no other move takes elsewhere, but for Desert Nightmare's map 9, whose
move elsewhere is that picture's last.

**What the body names is not reached today**: A Blurred Line's selector, Zounds'
bars, Sunset's mirrored boxes, The Way's and Vampires Dawn's menus are pictures
the console does not draw there, and the build says so
(`picture-not-shown`); El Dorado's are big ones, whose moves always carried their
place. So there was nothing of theirs to hold beside EasyRPG. They will go back
the day they are drawn.

Captures in `/shared/captures/2026-12-19-moved-back/`.

### 2026-12-19, Tijereta: to testing

On `tijereta-room` with main merged, the-advocate `b726691a` and the ports'
`ea18dcb3`: `just lint`, `just test` 41, `just test-game` 2287, `just rust-test`,
the thirteen builds, `just boot` 314 and A Blurred Line's suite 660, all green.
**When merging**: `just install advocate`.

### 2026-12-19, hornero: Merged

the-advocate `b279c860`, with the whole verification green on the merged tree: the
thirteen builds, boot 314, A Blurred Line 660, the test game 2,287.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale

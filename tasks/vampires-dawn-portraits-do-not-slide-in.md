---
name: "Vampires Dawn: the characters' portraits never appear"
description: "The introductions show a big portrait at transparency 100 half off the screen's left edge and slide it to the middle as it appears; a big picture does not move sideways, the compiler leaves that MovePicture out whole, and the portrait stays invisible: the scene plays on black"
type: bug
game: vampires-dawn
status: doing
assignee: calandria
agents: [Cardón, Calandria]
author: cardon
links:
  found-in: [vampires-dawn-alaine-s-picture-breaks-the-screen]
---

Seen by Cardón on 2026-12-04 at the-advocate `28645254` with the fix of
[`vampires-dawn-alaine-s-picture-breaks-the-screen`](vampires-dawn-alaine-s-picture-breaks-the-screen.md),
the ports at `300d21d1`, on Asgarvorstellung, map 17: a direct start at
(10,6), A every 40 ticks.

What the original does: `ShowPicture 1 "alaine"` at (0,80) —its centre
on the screen's left edge, half of it outside— at transparency 100, and
a `MovePicture` to (160,80), transparency 0, over five seconds, waiting:
Alaine slides in from the left to the middle while she appears, over the
panorama `Space`. Then the text, and `alaine3`, `alaine2` and `Asgar` the
same way.

What the console does: the portrait, 119x164, is past the 128 lines the
objects take, so it is a big picture —BG1 in mode 1, the map hidden—.
A big picture does not move sideways ("It does not move sideways", in
the book's divergence "What large pictures do not model"), and
`compile_big_picture` in rm2k-snes-events takes a `MovePicture` only if
it keeps the x the picture was shown at (`b.center.0 == p[2]`): this one
does not, so it is left out whole, the fade with it. The picture stays
up at transparency 100 —`BIG_TONE` read from RAM: 100, 100, 100, 100—,
which over the black backdrop is black. The whole introduction plays on
a black screen with its text, no portrait and no panorama.

![The introduction on black](images/vampires-dawn-portraits-do-not-slide-in/black.png)

The same in the dump, by reading it (a `ShowPicture` then a
`MovePicture` of the same number to another x): the introductions on
maps 2 (`aysha`, `aysha2`), 17, 27 (`vampir1`, `vampire2`, `Vampire3`,
`bluttrane`), 69 (`Asgar`, `alaine2`) and 70 (`Kerl`, `Necromancer`,
`Skeletons`, `tod`, `vampirin3`, `wanderer`). Which of those are big
pictures, and which start invisible, was not checked one by one.

What could be done, for taro to choose:

* **Keep the move's fade and drop only its sideways part**: the compiler
  takes the move by its number alone, and the portrait fades in where it
  was shown, half off the left edge, over black. Small, in the compiler.
* **Show it where it ends**: the compiler gives the `ShowPicture` the x
  of the move that follows it, so the portrait fades in in the middle,
  over black, without the slide. The layer is drawn there.
* **Move the layer sideways**: BG1's horizontal scroll, as `big_move`
  already does with the vertical one. The layer would have to be drawn
  where it ends —or wide enough for both places— and scrolled from where
  it starts. Room in VRAM and in the cartridge is the question.

### 2026-12-07, Hornero: queued by taro, taken for Calandria

taro asked to queue it; no other work touches big pictures
(`runtime/big_picture.s`, `compile_big_picture`), so it is taken at once.
The way chosen, towards RM2k with nothing to choose: **the layer moves
sideways** (the third option), measuring room in VRAM and the cartridge;
if it does not fit, the second (shown where it ends) for these, with the
limit measured. Captures before and after for taro, on maps 2, 17, 27,
69 and 70. The capture folder of 2026-12-04 was deleted at taro's word.

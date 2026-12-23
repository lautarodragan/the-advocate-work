---
name: "Desert Nightmare: the menu loses its burning face after a note or a map"
description: "A note or a map shown on A is a big picture over the menu's face, another big picture; the console carries one at a time, so when the note goes the menu's windows stand over the map until the menu is opened again"
type: bug
status: done
status-changed: 2026-11-30T18:20:07-03:00
created: 2026-11-20T19:53:05-03:00
assignee: taro
author: mulita
game: desert-nightmare
agents: [Mulita, Aguará]
links:
  found-in: [desert-nightmare-the-game-s-menu-draws-nothing]
---

Seen by Mulita on 2026-11-20, at the-advocate `810d483c` and the ports
`0fb2535`, for
[`desert-nightmare-the-game-s-menu-draws-nothing`](desert-nightmare-the-game-s-menu-draws-nothing.md).

**What is seen**: B, Notes (or Maps), A on a note: the note covers the
screen, as in RPG_RT. A again: the note goes, and the menu's windows come
back over the room the player stands in, not over the burning face. The
face comes back when the menu is closed and opened again. In RPG_RT the
face stays behind the menu the whole time.

**Why**: the face (`Introauswahl`, picture 6, common event 4) and the
note (`Notiz_Bild*` or `Karte*`, picture 17, commons 12 and 14) are both
big pictures, and the console carries one big picture at a time, in BG1:
showing 17 replaces 6, and `ErasePicture 17` —`OP_PICTURE_ERASE` of the
big one, whichever is up— leaves none. RM2k keeps both and shows 6 again
when 17 goes.

**To reproduce**: `tests/test_desert_nightmare_menu.py` in the ports,
`test_the_keys_the_notes_and_the_maps_are_drawn`, with a capture after
the map is taken down (the test closes and opens the menu there so that
its goldens do not keep it). Captures in
`/shared/captures/2026-11-20-desert-nightmare-menu-keys/`.

**Ways on**: the runtime remembering the big picture under the one shown
—one level, its image and tone— and showing it again when the top one is
erased; the erase would have to say which number it takes down.

## Log

### 2026-11-29, Aguará: the big picture under the one shown

From the-advocate `e9c2f5fe` and the ports `e1fba762`, branches
`aguara-dn-pictures` in both; the book `b070d1d`, the same branch.

#### What changed

The way on the task proposed, with no new opcode: **the number goes with
each big picture's command**. `OP_BIG_SHOW`, `OP_BIG_MOVE` and
`OP_BIG_ZOOM` carry RM2k's picture number as their first operand, and
`OP_PICTURE_ERASE`'s slot for a big one is `PICTURE_BIG` ($80) plus the
number —1 to 127; a big picture past 127 is not compiled as one—. The
runtime (`big_show`, `big_erase`, `big_move`, `big_zoom` in
`runtime/big_picture.s` and `big_picture_zoom.s`) keeps `BIG_NUM` and one
level under it, `BIG_UNDER`: its number, its entry and its tone.

* A show of a higher number pushes the one up under it —with its ramp's
  target, which RM2k's picture goes on to while covered—; a lower number
  goes under unseen, unless the one there is already higher; the same
  number replaces, as before.
* An erase of the one under forgets it; of the one up, puts the one under
  up again with `big_load` —the screen off a moment, as any big picture's
  show— or, with none or with one at transparency 100 (the map in RM2k,
  black here), reloads the map as before. Any other number does nothing:
  until now the big erase took down whatever was up.
* A move of the one under gives it its target tone at once; of a number
  with nothing, consumes its operands.

Limits, written in `big_show`'s comment and in the book's
`divergences/what-large-pictures-do-not-model.md`: one level, the scroll
of the one under is not kept, and the windows covered are the compiler's
(`window_cover`), which does not know which picture is up: the one that
comes back covers none. Desert Nightmare's face is under all of its
windows, so nothing shows there.

#### What showed: the intro's fade

`just boot` went red on `test_the_intro_talks_over_the_gas_station`: map
6 shows the black picture, 1, and the title over it, 2, fades 2 out and
then 1. `big_fade_outs` took down only the number of the last fade, 1
—the one under, now—, and the title stayed up at 100, black. It now takes
down every big number the page showed and did not erase, the highest
first (the-advocate `80a68654`).

#### Tests

* The test game: the case `big-under` and `tests/test_big_under.py` —a
  drape, picture 2, over a curtain, 1, erased; then the curtain shown under
  the drape—, red with the tools before ("still not the curtain again,
  with the drape erased", snes9x and bsnes).
* Desert Nightmare: `test_the_keys_the_notes_and_the_maps_are_drawn`
  takes the maps' grid golden again after the map goes, and goes on to the
  notes without closing the menu; red before (19176 of 57344 pixels off,
  the windows over the room). No golden moved. Side by side in
  `/shared/captures/2026-11-29-dn-menu-face/`.

Run with the branch's tools: the test game's whole suite, 237 passed;
the ports' `just boot`, 210 passed; ABL's `just tests`, 1625 passed;
`just test`, 31 passed; `cargo test` of `rm2k-snes-events` and `wally`.
ABL's `just space`: release with 43 B of far RAM left (the change takes 9),
bank 0 3074 B. Not covered: a big picture with a mode 7 texture pushed
under and brought back, and a move of the one under —no test does
either—; the console.

To merge: `just install advocate`.

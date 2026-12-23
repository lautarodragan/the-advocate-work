---
name: "The menu's faces and rows are off by a few pixels"
description: "In the pause menu's party list the face sits a pixel off the selection box, and the HP, MP and EXP rows are spaced unevenly: wide between H and B, almost nothing between B and EP"
type: bug
status: testing
status-changed: 2026-12-14T15:42:25-03:00
created: 2026-12-14T11:59:35-03:00
author: hornero
agents: [Hornero, Hurón]
assignee: taro
links:
  relates: [vampires-dawn-two-faces-are-missing-from-the-menu]
  found: [the-menu-s-rows-cannot-be-evenly-spaced-on-the-cell-grid]
---

Reported by taro on 2026-12-14, with two screenshots of Vampires Dawn's
pause menu (the-advocate 03be4d07 / ports 53a045ae), the cursor on Asgar
and on Alaine:

> las caras no están bien alineadas con la caja de los detalles del
> personaje.
>
> Hay 1px vertical entre la cara y el rectángulo de selección, estando
> abajo el rectángulo de selección.
>
> Y hay bastante margen vertical entre `H` (HP) y `B`(MP), pero casi nada
> entre `B` y `EP` (puntos de experiencia).

What to do: the face's top and the selection box's top on the same line,
and the rows of each member's block evenly spaced, as RPG_RT lays them
out where it can be measured (its menu, read from easyrpg's
`Window_MenuStatus`/`Window_Base::DrawActor*`), within the block's height.
Every game's menu changes, so every menu golden moves, in its own commit.

## Log

### 2026-12-14, Hornero: Queued

Queued behind Hurón's changeactorface-changes-the-face-the-menu-and-slots-show, which touches the same menu code.

### 2026-12-14, Hornero: Taken by Hurón

ChangeActorFace merged (the-advocate 8f60d94b); launched Hurón from it and ports f91add46.

### 2026-12-14, Hurón: The bar's top on the face's; the rows cannot be even on the grid

Branches `huron-menu-align` in the-advocate (from 8f60d94b) and the ports
(from f91add46).

**The face and the bar.** `git blame`: `MENU_BAR` and `TARGET_BAR` went to
y = 1 on 2026-11-01 (c01cb4bc3, Tijereta) to put a line of red over the
name; "not higher: on the actor choice's first row y = 0 is the window's
frame". That frame is gone since the actor choice's layout of 2026-11-02:
its first row starts under the item's window, at y = 32, with nothing at
its y = 0. RPG_RT's cursor rectangle is the row's —`Window_MenuStatus`
`{48 + 4 + text_offset, index * 58, 168, 48}` and `Window_ActorTarget`
`{48 + 4, index * 58, 120, 48}`—, the face's line and height. So both bars
now start at y = 0: the actor choice's is the row's 48 lines, and the
pause menu's goes from 0 to 74 —its bottom where it was, two lines of red
under the experience—. Two lines of red over the name now, like every
other System cursor.

**The rows.** Measured on the test game's golden `menu-full-party-bar-1-top-1`
(and seen on Vampires Dawn's menu): the ink of the five lines starts at
y = 3, 19, 35, 51 and 62 of the 72-line row: 16, 16, 16 and 11. The four
first are tiles, two cells each with the glyphs at `GLYPH_DY` —the same
glyph and slot-text tiles as the slot screen and the actor choice—, so
they can only go every 16 lines; five at 16 are 80 lines of the row's 72.
The experience, in sprites, is the one that can move, and it is already as
low as the bar lets it: its ink ends at 71, the bar's edge at 74, and the
next row's name starts at 75. Evenly the five would go every 14.75 lines,
off the cells. Kept, with the why on `MENU_EXP_Y`, and what it would take
is a draft with a question for taro:
[`the-menu-s-rows-cannot-be-evenly-spaced-on-the-cell-grid`](the-menu-s-rows-cannot-be-evenly-spaced-on-the-cell-grid.md).

### 2026-12-14, Hurón: To testing

Branches `huron-menu-align`: the-advocate d2cb42da (3e2c6b58 the bar,
d2cb42da the test game's goldens), the ports 7630ea1a (Zounds' two
actor-choice goldens), the book 821fc25 (the two party-panel divergences).
`main` merged into each; none had moved.

**Verified**, with this branch's `advocate` (`.local-tools`): `just
crate-test screens`; the test game whole (SOUNDFONT FluidR3_GM), red only
in 26 goldens that differ in the bar's top five lines and nowhere else,
bsnes equal to snes9x in each, then `--lf` green; ABL's `just tests`, 659
passed, 2 skipped, no golden of its shows a party bar (`abl.sfc` sha256
4490a716…); the ports' `just build` and `just boot`, red only in Zounds'
`zounds-item-target` and `-used` —the bar, and three lines of its gradient
middle since it is a line taller—, then `--lf` green.

**Captures**: `/shared/captures/2026-12-14-menu-alignment/`, with Vampires
Dawn's menu with Valnar, Asgar and Alaine, before and after, the bar on
each.

**Not covered**: no Vampires Dawn golden of its menu (the captures were
taken for this); Zounds' actor-choice test runs on snes9x only.

**Cost**: none in ROM or RAM; the bar's cell rows are the same on both
screens.

To install when merging: `advocate`.

### 2026-12-14, Hornero: Merged and verified

Merged as the-advocate bc6599ec, ports 0471e3e8; main had not moved, so the merged trees are the branches' byte for byte (checked) and Hurón's run stands: test game and ports boot green after their goldens, ABL 659. Looked at Vampires Dawn's menu with the bar on Asgar. Delivered.

### 2026-12-22, hornero: The rows are done; the face and the bar wait for taro

taro saw the rows even in A Blurred Line and closed `the-menu-s-rows-cannot-be-evenly-spaced-on-the-cell-grid`. The other half of the report, the face's top against the selection bar's, was not mentioned.

### 2026-12-22, hornero: The tasks in testing, sorted for taro

Asked for by taro in chat. What is left in testing, split into what needs no playing and what is to be looked at, by game, is in `/shared/captures/2026-12-22-tasks-to-close/`. This task heads Vampires Dawn's.

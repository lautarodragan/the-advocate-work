---
name: "The menu's rows cannot be evenly spaced on the cell grid"
description: "On the pause menu each member's five lines go 16, 16, 16 and 11 lines apart: the four in cells can only go every 16, and five at 16 do not fit in the row's 72; evening them means taking the lines off the grid"
type: feature
status: draft
author: huron
agents: [Hurón]
assignee: taro
links:
  found-in: [the-menu-s-faces-and-rows-are-off-by-a-few-pixels]
---

Found by Hurón on 2026-12-14, working on taro's report
[`the-menu-s-faces-and-rows-are-off-by-a-few-pixels`](the-menu-s-faces-and-rows-are-off-by-a-few-pixels.md)
(the-advocate 8f60d94b, ports f91add46). That task put the bar's top on the
face's; this is the part of the report it could not do.

**What is seen**: on the pause menu, every game, each member's lines —the
name, the level and condition, the HP, the SP and the experience— start
3, 19, 35, 51 and 62 lines into its 72-line row: 16, 16, 16 and **11**
apart, so the experience sits almost on the SP (Vampires Dawn: "B" and
"EP").

![Vampires Dawn's menu, the bar on Valnar](images/the-menu-s-rows-cannot-be-evenly-spaced-on-the-cell-grid/vampires-dawn-menu-bar-0.png)

**Why**: the first four lines are tiles, two cells each with the glyphs
two lines into the first (`GLYPH_DY`), drawn with the same glyph and
slot-text tiles as the slot screen and the actor choice: on the 8-line
grid they can only go every 16. Five at 16 are 80 lines and the row has 72
(three rows of nine cells and the arrow's eight lines are the 224). The
experience is in sprites and is the one that can move, and it is already
as low as the bar lets it: its ink ends at 71, the bar's edge at 74 and the
next row's name starts at 75. Evenly the five would go every 14.75 lines.
The why is also on `MENU_EXP_Y` in `layout.rs`, and in the book's "What
the party panel does not model".

## Comments

### 2026-12-14, Hurón: a question for taro

The five lines can only be even if the four in cells leave the 16-line
pitch: each line with its glyphs at its own height in its two cells, so
the name starts at 3, the level at 18, the HP at 33, the SP at 48 and the
experience at 62 (15, 15, 15, 14). That means the converter bakes the
menu's terms ("L", "H", "B", "Normal") and a set of digits for each of
those heights —some fifty more tiles in the menu's bank—, the cartridge
composes the name, level, maximum and condition at their line's height
instead of the slot screen's, and the SP's line uses the font's top row,
which an accented letter could reach. Days of work, and the menu's row
stops sharing its texts with the slot screen and the actor choice.

1. **Leave it**: 16, 16, 16 and 11, as now, with the face and the bar
   aligned. Nothing to pay.
2. **Each line at its own height**: 15, 15, 15 and 14, at the cost above.

I recommend **1**: the difference is five lines on one gap, and option 2
costs days, bank tiles and a second way of drawing the menu's text.

### 2026-12-14, taro: a comment

> Are there no other options?

## Log

### 2026-12-14, Hurón: Opened

Measured on the test game's `menu-full-party-bar-1-top-1` golden and on
Vampires Dawn's menu with Valnar, Asgar and Alaine; captures in
`/shared/captures/2026-12-14-menu-alignment/`.

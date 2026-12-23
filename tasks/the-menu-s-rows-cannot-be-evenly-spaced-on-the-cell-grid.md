---
name: "The menu's rows cannot be evenly spaced on the cell grid"
description: "On the pause menu each member's five lines go 16, 16, 16 and 11 lines apart: the four in cells can only go every 16, and five at 16 do not fit in the row's 72; evening them means taking the lines off the grid"
type: feature
status: done
status-changed: 2026-12-22T22:24:17-03:00
created: 2026-12-14T15:38:12-03:00
author: huron
agents: [Hurón, Tijereta]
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

### 2026-12-14, Hornero: a question for taro: two more options

There are two more. Neither is measured yet; whoever takes it measures first.

1. **Leave it**: 16, 16, 16 and 11, as now.
2. **Each line at its own height**: Hurón's option. 15, 15, 15 and 14, with about fifty more tiles baked in the menu's bank, and the menu's text drawn a second way, apart from the slot screen's. Days of work.
3. **Move the text layer with HDMA**: the lines stay on the 16-line grid in the tilemap, and an HDMA table changes the text layer's vertical scroll between lines. It raises the level 1 line, the HP 2, the SP 3, and so on, which gives 15, 15, 15 and 14 on screen. The tiles and texts stay shared with the slot screen. The cost is one HDMA channel while the menu is open (the menu uses none today) and a small table of about twenty entries. It works only if nothing else on that layer has to stay still. Whether the faces or the frame share that layer is what has to be checked first.
4. **The SP in sprites too, like the experience**: sprites can go on any line, so the name, level and HP stay at 3, 19 and 35, and the SP and experience go at 49 and 63, which gives 16, 16, 14 and 14. The cost is one more line of digits per member in sprites: up to four members, so the sprites per scanline must be counted.

I recommend **3** if the check passes: it gives exactly what (2) gives, at much lower cost. Otherwise **1**.

### 2026-12-21, hornero: taro chose 3, in chat

taro, 2026-12-21:

> menú: dale. me sigue pareciendo importante tener consistencia visual. HP, MP y EXP deberían tener el mismo margen vertical

First whether the faces or the frame share the text's layer. If HDMA cannot do it, 4 (the SP in
sprites) and then 2 are measured before giving up: even rows matter to taro.

## Log

### 2026-12-14, Hurón: Opened

Measured on the test game's `menu-full-party-bar-1-top-1` golden and on
Vampires Dawn's menu with Valnar, Asgar and Alaine; captures in
`/shared/captures/2026-12-14-menu-alignment/`.

### 2026-12-22, hornero: Taken for Tijereta

### 2026-12-22, tijereta: What shares the text's layer: the faces, the commands and the gold

Everything of the menu but its bars and the experience is on BG2, so an HDMA over BG2VOFS alone would
cut lines out of the faces and of the commands: their columns are beside the text's on the same lines
of the screen. What does it is **mode 2's offset per tile**: BG3 is not drawn there, its tilemap holds a
scroll per column, and an HDMA over BG3VOFS says which row of it holds from each line on. So only the
text's columns are raised. It costs HDMA channel 7, three rows at the end of the menu's own tilemap that
are never seen, and 4bpp tiles of their own for the two bars on BG1, which in mode 3 shared the actor
choice's 8bpp ones; their colours go in BG2's palette 6, free on the menu.

The spacing: a line in cells has two blank rows over its glyphs, so raising each line two more than the
one before cuts nothing, and is the most that does not. That gives 14, 14, 14 and 14, and leaves the bar two lines of red
over the name and two under the experience, with the bar as tall as the row. At 15 the experience would
end a line from the bar's edge and be nearer the next member's name than its own SP.

### 2026-12-22, tijereta: Done: 14, 14, 14 and 14

taro's option 3, with mode 2's offset per tile in the place of BG2VOFS: the lines went 16, 16, 16 and 11
apart and go 14, 14, 14 and 14. The 15, 15, 15 and 14 of the option would have left the experience a line
from the bar's edge.

![RM2k's menu, ours before and ours after](images/the-menu-s-rows-cannot-be-evenly-spaced-on-the-cell-grid/rm2k-before-after.png)

What it costs: HDMA channel 7 while the menu is open, three rows of the menu's own tilemap that are never
seen, the bars' tiles again in 4bpp and BG2's palette 6. In the ports, no data bank more; the tightest
bank loses 4 bytes in ABL and up to 45 in Vampires Dawn, counting the other task of this branch.

Looked at, before and after, in twelve ports: the menu at the start, four members with long names and
HP of 999, 0, 7 and 88, the bar on the first, the third and the fourth with the scroll, the equipment
screen and back, the slot screen and back, the map after. The equipment screen, the slot screen and the
map are equal pixel by pixel. In the test game, also a member with a condition, one to four members, the
renamed leader, the experience at the top level, the custom option, and a map with BG3 in use, which comes
back as it was (a test of its own). ABL's menu, with and without its Console. In The Way the probe did not
get the menu open, before nor after, so its menu was not looked at.

Goldens: the pause menu's, in the test game and in ABL, each looked at; snes9x and bsnes give the same.
Not seen on the console: mode 2 with an HDMA on BG3VOFS was run on snes9x, bsnes and Mesen2.

Captures: `/shared/captures/2026-12-22-menu-rows/`. Branches `tijereta-menus` in the-advocate, the ports
and the book; when merging, `just install advocate`. The suites are in the next entry.

### 2026-12-22, tijereta: The suites

On the merged tree, with the audio without the MSU-1 already in `main`: `just test`, 41 passed; the tests of
the crates battle, screens, mapdata and convert, 364 passed; `just lint`, clean; `just test-game`, 2542
passed, 8 skipped, 1 xfailed and 10 failed, which were goldens of the menu not taken yet: taken, looked at,
and those ten pass (`--lf`, not the whole run again); ABL's `just tests`, 660 passed and 2 skipped; the ports'
`just boot`, 334 passed.

### 2026-12-22, hornero: In main

the-advocate `d9cd19ff`, ports `5c08a5d2`, with the merged tree checked whole: `just test` 41, lint, boot 334, ABL 660, the test game 2552, and the crates battle, screens, mapdata and convert. The Way's menu was not seen, before nor after.

### 2026-12-22, hornero: In main

the-advocate `4a9c63c9`, ports `5307ffad`, with the merged tree checked whole: `just test` 41, lint, boot 334, ABL 660, the test game 2558, and the crate convert.

### 2026-12-22, hornero: Seen by taro, and closed

taro, in chat, on A Blurred Line in Mesen:

> lo olvidé completamente 🙈 pero sí, se ven perfectos!

Not yet seen on the TV, nor The Way's menu.

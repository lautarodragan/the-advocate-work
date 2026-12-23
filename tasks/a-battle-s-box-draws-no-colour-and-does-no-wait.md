---
name: "A battle's box draws no colour and does no wait"
description: "A troop page's ShowMessage goes up whole and in one colour: its \\c[n], \\s[n], \\. and \\! are dropped, where RM2k's battle types it as the map's. Vampires Dawn's bosses have 270 colours and 152 waits, Zounds' stealing says its items in colours"
type: feature
status: todo
status-changed: 2026-12-18T21:41:46-03:00
created: 2026-12-18T21:13:54-03:00
author: calandria
agents: [Calandria, Hornero]
game: [vampires-dawn, zounds, dooms2, unterwegs-in-dusterburg]
links:
  found-in: [unterwegs-in-dusterburg-change-face-graphic-in-troop-pages]
---

Found by Calandria on 2026-12-18. It is written in the book, "What message
escapes do not model": a troop page's box is drawn plain. Until that day it
was drawn **with its marks as letters** —see the log of
[`unterwegs-in-dusterburg-change-face-graphic-in-troop-pages`](unterwegs-in-dusterburg-change-face-graphic-in-troop-pages.md)—,
and now it has none.

**What RM2k does** (easyrpg-player): a battle's message window is the map's,
`Window_Message`, so it types the box at the page's speed, stops at `\.`,
`\|` and `\!`, and draws `\c[n]` in the System's colour.

**Who has them**, in the troops' pages of each port's `data/`: Vampires
Dawn 270 `\c`, 152 `\.` and 2 `\s`, most of them the speaker's name in
a colour of its own; Dooms 2, 3 `\!`; Zounds, in the common events its
stealing pastes, the item's name and "Objeto Especial".

**Where it would go**: `Messages::of_a_battle` in the event compiler drops
them; `ba_page_message` in `runtime/battle_troop.s` writes the box through
the screens' text layer, whose ink is one of four —`SCR_INK_*`, the
palette's entry is the glyph's row, not a colour—, and which puts a box up
when all of it is typeset. The colours and the waits are two things: a colour
could be one of those four, or a palette of BG2 of its own on the band's
lines; the typing is another way of writing the box.

## Log

### 2026-12-18, hornero: To do

Promoted by Hornero: it is what RM2k does, read in easyrpg-player, and the colours of the speakers' names are seen in Vampires Dawn. The colours first, with the room for them in CGRAM measured before; the waits and the typing are a change of how the box is written, and come after, apart.

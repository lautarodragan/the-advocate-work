---
name: "A currency too long for the inn's window stops the whole conversion"
description: "RM2k cuts six digits beside a term longer than its gold window; the converter refuses the game instead, even one with no inn"
type: bug
status: draft
status-changed: 2026-12-26T16:08:03-03:00
created: 2026-12-26T16:08:03-03:00
author: tijereta
assignee: tijereta
---

Found on 2026-12-26 at the-advocate `70acee68c`, trying " Crowns" as the test game's currency, with RM2k's six-pixel font:

    rm2k-snes-screens: the gold term " Crowns" and six digits do not fit in the gold window

`message_window::gold`, in rm2k-snes-screens, asks for the term plus 999999 to fit in the 72 pixels of `Window_Gold`, and
stops the conversion if they do not. RM2k draws both right-aligned —`DrawCurrencyValue`— and what does not fit is cut at
the window's left edge, which only shows with that much gold. No game we have has such a term: the longest are six letters.

To do as RM2k: the converter draws the term cut at the left edge if it is that long, and `gold_compose` in
`runtime/gold_window.s` stops at the digit that would start before the window's inside. The pause menu's
`menu_currency`, in `layout.rs`, counts on that limit to keep its six digits on the screen, and would need its own.

How to see it: `"gold": " Crowns"` in `test-game/src/db/terms.json`, and `just test-game`.

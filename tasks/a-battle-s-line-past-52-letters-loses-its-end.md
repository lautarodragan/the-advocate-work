---
name: "A battle's line past 52 letters loses its end"
description: "The text layer's record of a row holds 52 letters of one run; with a narrow font a troop page's line fits in pixels with more, and the letters past the 52nd are not drawn. No line of a port is that long today"
type: bug
status: todo
status-changed: 2026-12-18T21:41:46-03:00
created: 2026-12-18T21:13:54-03:00
author: calandria
agents: [Calandria, Hornero]
links:
  found-in: [unterwegs-in-dusterburg-change-face-graphic-in-troop-pages]
---

Found by Calandria on 2026-12-18 writing the test game's battle with faces,
on the-advocate `38928622`.

**What is seen**: the box "No face: the whole line is the text's again, all
of it." came out, in the test game's font, as "No face: the whole line is
the text's again, all of". Its 55 letters are some 225 pixels of the 240 a
line has, so the converter leaves it in one line; the console draws 52.

**Why**: a row of the screens' text is a record of `TL_RECORD`, 56 bytes
—`runtime/text_layer.s`—: its length, a run's x, colour and count, and the
letters, one byte each. `tl_put` takes no letter past the 55th byte. The
battle's message (`ba_page_message` in `battle_troop.s`) and the fight's
own lines (`ba_flow` in `battle_message.s`) write theirs so, and neither
the converter's `Window` nor `ba_fit` counts letters, only pixels.

**How to reproduce**: that text in any troop page of the test game, with no
face set. In the ports built that day no line of a troop's page is that long
—A Blurred Line, The Book of Three, The Way, Dooms 2, Vampires Dawn and
Zounds, read off each cartridge's `messages_troop`—; a variable's value or
a name written as the box opens could take one there.

## Log

### 2026-12-18, hornero: To do, low priority

Promoted by Hornero: a bug with its file and how to reproduce it. Low priority: no line of a port is that long today.

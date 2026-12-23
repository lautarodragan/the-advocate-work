---
name: "Unterwegs in Düsterburg: the first question shows other text and never ends"
description: "New Game's \"Movement Speed\" choice, asked from map 41's parallel page, shows lines of other messages as its options and A never gets past it: the game is not playable past its first screen"
type: bug
game: unterwegs-in-dusterburg
status: cancelled
status-changed: 2026-12-17T00:35:31-03:00
created: 2026-12-16T10:14:19-03:00
author: chaja
agents: [Chajá]
links:
  found-in: [unterwegs-in-dusterburg-what-it-takes-to-port]
  duplicates: [a-choice-asked-by-a-parallel-page-reads-the-foreground-s-code]
---

Found by Chajá on 2026-12-15 measuring what porting Unterwegs in Düsterburg
1.3 (English) would take.

**What is seen**, in snes9x with the ports' harness: after New Game the box
says "Movement Speed" at the top, and the option row under it shows
pieces of other messages —"@wo man hier … affen und Rüstungen,kaufen
kann? #6Waffen un", the German of a shop, and after one A "re terr … ly
busy. # >It won't take long… we're just looking"—. A, pressed every 60
ticks, never moves the page to its next question; tapped every 8 ticks
for 30,000 ticks, the box closes and opens again with the same question
and the game stays on map 41. In RM2k under Wine the same screen asks
"Slow / Fast", then "Measure time with clock?", then "Play Intro?", and
the intro plays. Captures in the survey's scratch, `caps/q1/` and
`caps/play-snes9x/`.

**What the page is**: map 41's only event, one page, **parallel**, 87
commands: seven pictures, nineteen `ControlSwitches`, `MessageOptions`
transparent, then a `ShowMessage` of "Movement Speed" padded with twenty
spaces and a `ShowChoice` whose options are padded with twenty-one
—"                     Slow"—; the compiler makes the pair one box
(`op_ask`).

**Leads, not followed**: the options' text and their destinations both
come from `pick_table`, a `Y` into `code_ptr`'s page (`choice_table` in
`runtime/number_input.s`); if the page is a parallel one and anything
else moves `code_ptr` between the box opening and A, both read from
somewhere else. The options' leading spaces are the other suspect. The
text block is 364,868 B, past the first bank, which `msg_start` already
handles —the question itself is right—.

**How to reproduce**: the ports' `chaja-uid`, `just build` in
`unterwegs-in-dusterburg/`, and the survey's `play2.py` from `tests/`, or
any session that passes the title.

## Log

### 2026-12-17, Hornero: The same bug as LISA's

Closed as a duplicate of [`a-choice-asked-by-a-parallel-page-reads-the-foreground-s-code`](a-choice-asked-by-a-parallel-page-reads-the-foreground-s-code.md): the first lead was right, the options and their destinations are read with the foreground's `code_ptr`. Whether it also fixes this screen is to be checked when the game builds.

### 2026-12-19, Chajá: Checked in the game

Gone, on the-advocate `chaja-uid-stops`: "Movement Speed" offers Slow and Fast, then "Measure time with clock?" and "Play Intro?", and both answers go on, to maps 6 and 1. Capture in [`unterwegs-in-dusterburg-the-game-does-not-fit-the-cartridge`](unterwegs-in-dusterburg-the-game-does-not-fit-the-cartridge.md).

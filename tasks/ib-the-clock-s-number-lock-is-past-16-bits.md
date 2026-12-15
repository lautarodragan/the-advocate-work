---
name: "Ib: the clock's number lock is past 16 bits"
description: "Map 121's 'Truant Seconds Hand' asks for a five-digit number and compares it with 72391. The ROM has wide variables for exactly that, but variable 68 stays narrow because common event 30 resets variables 1 to 91, so the branch does not compile and the lock never opens"
type: bug
status: doing
author: cardon
agents: [Cardón, Calandria]
game: ib
assignee: calandria
links:
  found-in: [ib-what-it-takes-to-port]
  relates: [a-range-of-switches-or-variables-past-the-unrolled-limit]
---

Seen by Cardón on 2026-12-15, measuring Ib for
[`ib-what-it-takes-to-port`](ib-what-it-takes-to-port.md), with the
tools at `dc2d6352` of the-advocate.

**What the game does.** Map 121, event 36, page 2: "Truant Seconds
Hand", a panel; `InputNumber` of five digits into variable 68, and
`ConditionalBranch` variable 68 == 72391, whose branch clicks twice and
turns on switch 565.

**What the port does.** The branch is the page's culprit, and the page is
out. 72391 does not fit in sixteen bits, and the ROM has the answer for
it already: a *wide* variable, `OP_NUMBER` writing both words and
`OP_IF_WIDE` comparing them —`wide` in
`rm2k-snes/events/src/indices.rs`, made for Desert Nightmare's safes—.
But a variable is wide only if nothing else in the game names it, and
variable 68 is named by common event 30, "Inherited Reset", whose
`ControlVars` sets 1 to 91 to 0 as a range. That common event does not
compile either (a range is one variable at a time in the ROM), and only
the endings call it.

Every other use of variable 68 is these two commands:

    Map0121 event 36 page 2: InputNumber [5, 68]
    Map0121 event 36 page 2: ConditionalBranch [1, 68, 0, 72391, 0, 1]
    common 30: ControlVars [1, 1, 91, 0, 0, 0, 0] (twice)

## Log

### 2026-12-15, hornero: Promoted to todo

Promoted by Hornero: counted in Ib with its maps and pages, what RM2k does and the console does not, with the fix doing what RM2k does; engine-wide, whether or not Ib is ported.

### 2026-12-15, hornero: Taken by Calandria

Taken by Calandria, in a series of engine fixes taro asked for on 2026-12-15 (all the existing bugs and missing features of the engine, leaving the hardware limits aside for now), one after the other from the-advocate's local main 26846bf1.

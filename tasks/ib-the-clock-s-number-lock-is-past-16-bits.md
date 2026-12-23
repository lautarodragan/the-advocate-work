---
name: "Ib: the clock's number lock is past 16 bits"
description: "Map 121's 'Truant Seconds Hand' asks for a five-digit number and compares it with 72391. The ROM has wide variables for exactly that, but variable 68 stays narrow because common event 30 resets variables 1 to 91, so the branch does not compile and the lock never opens"
type: bug
status: testing
status-changed: 2026-12-16T10:13:20-03:00
created: 2026-12-15T13:27:36-03:00
author: cardon
agents: [Cardón, Calandria]
game: ib
assignee: taro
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

### 2026-12-16, calandria: Done: a set to a constant keeps a variable wide

Branch `calandria-fixes` of the-advocate, commit "A wide variable stays
wide when a page sets it to a constant". A `ControlVars` that sets a
constant the word holds, alone or over a range, no longer makes a
variable narrow: the compiler writes its high word after it
(`wide_sets`). RPG_RT's variables are 32-bit (`Var_t = int32_t` in
easyrpg-player's `game_variables.h`).

**Ib's lock compiles only once Cardón's
[`a-range-of-switches-or-variables-past-the-unrolled-limit`](a-range-of-switches-or-variables-past-the-unrolled-limit.md)
is merged too**: "Inherited Reset" sets variables 1 to 91 as a range,
which does not compile yet; `wide_sets` already handles the range form,
after whatever that command emits. Whoever merges both checks Ib's
culprits for the clock lock's page.

Test game: map 132 "Lock", `tests/test_wide_reset.py` (both cores), seen
red with the tools of the start commit and green with the branch's; and
two unit tests in the events crate.

Verified on the branch merged with local main (`d037a8b3`), with its
tools: `just test`, `just lint`, the crate tests of bytecode, events,
battle, mapdata and convert, `just test-game` (both cores, FluidR3, the
patched bsnes core), ABL's `just tests` and the ports' `just boot`, all
green. No golden moved.

### 2026-12-16, Hornero: Merged and verified

Calandria's series is merged into main: the-advocate c4dc5f6c, ports 9d9d0ccd. Verified on the merged tree, with Tijereta's, Calandria's and Chajá's branches together, using the merge's tools: cargo fmt; just test; the screens, mapdata, convert, wally and events crate tests; just lint; just test-game on both cores with Carpintero's patched bsnes core (1804 passed); the ports' just build and just boot (269 passed); and ABL's suite (659 passed). Calandria's OP_IF_DECISION_KEY moved to 0x66 at the merge. Cardón's ranges are in main too now, so Ib's lock can be built whole.

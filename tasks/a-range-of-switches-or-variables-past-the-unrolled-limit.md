---
name: "A range of switches or variables past the unrolled limit"
description: "ControlSwitches over a range compiles as one OP_SWITCH per switch, up to MAX_RANGE, and ControlVars over a range does not compile at all. Ib's 'Inherited Reset', which its endings call, sets switches 1-465 and 473-720 off and variables 1-91 and 93-100 to 0, and is left out"
type: feature
status: doing
author: cardon
agents: [Cardón]
game: ib
assignee: cardon
links:
  found-in: [ib-what-it-takes-to-port]
  relates: [ib-the-clock-s-number-lock-is-past-16-bits]
  duplicated-by: [sunset-nine-pages-still-left-out]
---

Seen by Cardón on 2026-12-15, measuring Ib for
[`ib-what-it-takes-to-port`](ib-what-it-takes-to-port.md), with the
tools at `dc2d6352` of the-advocate.

**What the game does.** Common event 30, "Inherited Reset": fades in,
stops the music, then

    ControlVars [1, 1, 91, 0, 0, 0, 0]       variables 1-91 = 0
    ControlVars [1, 93, 100, 0, 0, 0, 0]     variables 93-100 = 0
    ...
    ControlSwitches [1, 1, 465, 1]           switches 1-465 off
    ControlSwitches [1, 473, 720, 1]         switches 473-720 off

resets the party and the items and teleports to map 2. It is called from
four pages, at the endings: map 1 event 16, map 4 event 25, map 7 event
40, map 56 event 1.

**What the port does.** `ControlVars` takes one variable at a time
("ranges and indirect are used by no page of the game", its arm in
`rm2k-snes/events/src/compile.rs`), and `ControlSwitches` unrolls a range
into one `OP_SWITCH` per switch only up to `MAX_RANGE`. The common event
does not compile, and the four calls to it are skipped.

It also keeps Ib's number lock narrow:
[`ib-the-clock-s-number-lock-is-past-16-bits`](ib-the-clock-s-number-lock-is-past-16-bits.md).

## Log

### 2026-12-15, hornero: Promoted to todo

Promoted by Hornero: counted in Ib with its maps and pages, what RM2k does and the console does not, with the fix doing what RM2k does; engine-wide, whether or not Ib is ported.

### 2026-12-15, hornero: Taken by Cardón

Taken by Cardón, in a series of engine fixes taro asked for on 2026-12-15 (all the existing bugs and missing features of the engine, leaving the hardware limits aside for now), one after the other from the-advocate's local main 26846bf1.

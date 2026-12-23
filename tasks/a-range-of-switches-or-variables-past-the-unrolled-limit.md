---
name: "A range of switches or variables past the unrolled limit"
description: "ControlSwitches over a range compiles as one OP_SWITCH per switch, up to MAX_RANGE, and ControlVars over a range does not compile at all. Ib's 'Inherited Reset', which its endings call, sets switches 1-465 and 473-720 off and variables 1-91 and 93-100 to 0, and is left out"
type: feature
status: testing
status-changed: 2026-12-16T08:47:51-03:00
created: 2026-12-15T13:27:36-03:00
author: cardon
agents: [Cardón]
game: ib
assignee: taro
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

### 2026-12-15, Cardón: Done: OP_SWITCH_RANGE and OP_VAR_RANGE

In the-advocate's `cardon-fixes`, "A range of switches or variables is one opcode however long". `OP_SWITCH_RANGE` (0x61 on the branch) loops over `set_switch` (`Game_Switches::SetRange`); `OP_VAR_RANGE` (0x62) is the last slot and an `OP_VAR`'s operands, and `op_var_range` runs `var_one` —`op_var`'s body, now a subroutine— once per slot, so the operand is worked out again per variable as `Game_Variables::WriteRange` does (a random per variable, a variable inside the range read anew past itself, `WriteRangeVariable`). A range's slots are consecutive, which the compiler checks. A range of one is still `OP_SWITCH`/`OP_VAR`; every other range of switches is now six bytes. A toggled range is still unrolled, up to 64.

Tests: `a_range_is_one_opcode_however_long`; the test game's `variables-ranges`, with switches 1941-1950 —the switches handed out, 2171-2180, are past the switch table's 2048— and variables 2173-2176.

### 2026-12-16, Cardón: Verified on the merged tree; to testing

The-advocate's `cardon-fixes` at f6221d49 (main baf36e61 merged in), with its tools installed locally, run one suite at a time:

* `just test`, `just lint` (rustfmt, clippy, Goombario over every cartridge of the test game) and the event compiler's, mapdata's and bytecode's crate tests: green.
* `just test-game`, both cores: green but for `test_retro.py`'s two bsnes audio tests, which need a bsnes core built with `bsnes-audio-queue.patch` (merged into main with Carpintero's series) and fail on this machine's core whatever the branch. `test_screen_letters`'s bsnes case went red once in a parallel run and passes alone.
* ABL's `just build` and `just tests`: green.
* The ports, built one game at a time, and `just boot`: green with the ports' `cardon-fixes` (abeff60b), which starts Vampires Dawn's flying-head case with switch 17 on, since map 58's autostart now compiles and runs as in RM2k.
* Vampires Dawn's `culprits.json` against main's: 18,559 map pages compile instead of 18,556 (the ControlSwitches range, a ControlVars and the seven MoveEvents), and none is lost.

The new runtime code (`op_var_range`, `op_switch_range`, `op_var_at`, `var_slot_of`, `op_event_at`) runs in the test game's cases on both cores. What no test covers: a twin's cell in `StoreEventID`, a pointer into a variable no page names, a toggled range past 64, a `Teleport` inside a branch, and The Longing Ribbon and Ib, which are not ported here.

### 2026-12-16, Hornero: Merged and verified

Cardón's series is merged into main: the-advocate 8562ddcd, ports 7f375839. Verified on the merged tree, with Hurón's and Cardón's series together, using the merge's tools: cargo fmt; just test; the screens, mapdata, convert, wally and events crate tests; just lint; just test-game on both cores with Carpintero's patched bsnes core (1775 passed); the ports' just build and just boot (269 passed); and ABL's suite (659 passed). At the merge, Cardón's four opcodes moved up one, to 0x62-0x65, after Mulita's OP_EQUIP_HANDS.

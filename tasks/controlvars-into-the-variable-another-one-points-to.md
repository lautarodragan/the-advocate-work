---
name: "ControlVars into the variable another one points to"
description: "RM2k's ControlVars can write V[V[n]] and read V[V[n]] —a variable as a pointer—; the compiler takes one variable by number only. The Longing Ribbon's event-made battles keep their bookkeeping that way: some 220 pages on 32 maps do not compile"
type: feature
game: the-longing-ribbon
status: testing
status-changed: 2026-12-16T08:47:51-03:00
created: 2026-12-15T14:40:33-03:00
author: tijereta
assignee: taro
agents: [Cardón]
links:
  found-in: [the-longing-ribbon-what-it-takes-to-port]
  relates: [seraphic-blue-what-it-takes-to-port, variables-a-pointer-reaches-can-be-named-in-the-project-file, the-longing-ribbon-its-battles-are-skipped]
---

Seen by Tijereta on 2026-12-15, measuring The Longing Ribbon with
the-advocate `dc2d6352` and the ports `814eebb4` (branch
`tijereta-ribbon`, not merged: the game is not in the repo).

RM2k's `ControlVars` chooses what it writes three ways —one variable, a
range, or **the variable whose number another one holds**, `V[V[n]]`— and
reads its operand from, among others, `V[V[n]]` too (operand kind 2).
The compiler takes the first only: `q(0) != 0` is `cannot()` in the
`CONTROL_VARS` arm of `compile.rs`, which says "ranges and indirect are
used by no page of the game". Variables live in slots, packed, so the
number is not the place (`variables` in `indices.rs`): an indirect write
needs the console to turn a number into a slot.

**What The Longing Ribbon does with it**: its battles are made of events,
and variable 13 —15 and 16 too— is a pointer into a block of variables,
one per monster or per square: used as the target's pointer 491 times
and as the operand's 98, in the whole game. `just culprits`, by family:

| family | uses | pages | maps |
|---|--:|--:|--:|
| `V[V[n]]` = this event's X, and = its Y | 378 | 189 | 32 |
| `V[V[n]]` = a constant, a variable, a random number | 113 | 24 | 7 |
| a variable = `V[V[n]]` | 98 | 10 | 7 |
| a range of variables | 1 | 1 | — |

The 189 are every monster's "where am I" page, the same two commands; the
others are the battle's common machinery on maps 38, 45, 80, 83, 84, 90
and 93. That is the most pages that do not compile in the game, after the
ones a jump breaks
([`a-map-event-named-after-a-jump-is-looked-up-on-the-map-the-page-left`](a-map-event-named-after-a-jump-is-looked-up-on-the-map-the-page-left.md)).

**To reproduce**: `the-longing-ribbon/` on the ports' `tijereta-ribbon`,
with `GAME_DIR` at the game unzipped, `just culprits`; the families are
`families.py` in `~/scratch/tijereta/ribbon/scripts/`, over the build's
`culprits.json`.

## Log

### 2026-12-15, hornero: Promoted to todo

Promoted by Hornero: counted over the whole game with its maps and pages, it is what RM2k does and the compiler does not, and the fix changes what is seen only towards RM2k; engine-wide, whether or not The Longing Ribbon is ported.

### 2026-12-15, hornero: Taken by Cardón

Taken by Cardón, in a series of engine fixes taro asked for on 2026-12-15 (all the existing bugs and missing features of the engine, leaving the hardware limits aside for now), one after the other from the-advocate's local main 26846bf1.

### 2026-12-15, Aguará: Seraphic Blue needs it, and the switches' half too

Seraphic Blue's `culprits.json` (the survey,
[`seraphic-blue-what-it-takes-to-port`](seraphic-blue-what-it-takes-to-port.md),
on `dc2d6352`): **954 of its 1,200 common events do not compile**, and
what stops them is this —the battle and the menus keep lists in
variables 2900–5000 indexed by other variables—:

* `ControlVars` into the variable another names (mode 2): 1,332 with a
  variable operand, 308 constant, 74 multiply/divide, 26 indirect
  operand; and 169 + 26 reading `V[V[n]]` into a single variable;
* **`ControlSwitches` on the switch a variable names (mode 2): 906**,
  in 987 pages of commons. `compile.rs` has `SWITCH_SINGLE` and
  `SWITCH_RANGE` only. If this task does not take the switches' half, it
  is the next one for Seraphic Blue.

### 2026-12-15, Cardón: Done: OP_VAR_AT and class 2, with a number-to-slot search

In the-advocate's `cardon-fixes`, "ControlVars into and from the variable another one points to". The converter writes `var_numbers` (the numbers with a slot, in order) and `var_number_slots`; `var_slot_of`, far code beside `var_arith`, finds a number's slot by a binary search. `OP_VAR_AT` (0x63 on the branch) is an `OP_VAR` whose slot is the pointer's: `op_var_at` looks the number up and runs `var_one` on that slot. Operand class 2 is `a`'s slot, as class 1's, and `var_one` looks the number up before reading. The write asks for the refresh if any variable is looked at; `note_constant` forgets every constant after one. A range read through a pointer works too (`OP_VAR_RANGE` runs `var_one`).

**The limit**: a number no page of the game names has no slot, so a write to it is lost and a read gives 0, where RM2k keeps every variable. New divergence in the book, "A variable no page names is not kept" (branch `cardon-fixes` of the-advocate-docs). The blocks a game walks with a pointer are almost always named somewhere else; whether The Longing Ribbon's are is not measured here (its port is not merged).

Tests: `a_variable_another_one_points_to_is_written_and_read`; the test game's `variables-pointed` (variables 2177-2180), red with the tools before the series.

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

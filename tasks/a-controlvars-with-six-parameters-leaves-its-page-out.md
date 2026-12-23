---
name: "A ControlVars with six parameters leaves its page out"
description: "The event compiler refuses a ControlVars with fewer than seven parameters, and the page that holds it is left out with only a count in the converter's log: EasyRPG runs a constant one with six"
type: bug
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-11-30T09:23:12-03:00
assignee: taro
agents: [chaja, Cardón]
author: chaja
links:
  found-in: [the-move-battle]
---

Seen by Chajá on 2026-11-30, doing
[`the-move-battle`](the-move-battle.md), with the-advocate `chaja-move2`
(from `a79d5543`), building the test game's `release`.

**What was seen**: the arena's Aura, troop 11, has three pages. Its first
two each held a `ControlVars` written by hand with six parameters,
`[0, 2600, 2600, 0, 0, 3]` (set variable 2600 to the constant 3), and both
pages were left out whole. In the battle, Sense turned its switch on and
nothing ran: the turn ended. The build said nothing but a count among its
lines, in `build/release/converter.log`:

    troop pages: 1 of 3 in 1 distinct body(ies), ...

Only `build/release/culprits.json` names the command, under `pages`:
troop 11, pages 1 and 2, culprit `ControlVars` with those parameters.
With the seventh parameter, `[0, 2600, 2600, 0, 0, 3, 0]`, all three
compile.

**Where**: `CONTROL_VARS` in `rm2k-snes/events/src/compile.rs`, in
the-advocate, begins with `if n < 7 { return cannot(); }`.

**Against RM2k**: RPG Maker 2000's editor writes the seven parameters
always, so a game made with it does not run into this. EasyRPG Player's
`CommandControlVariables` reads `parameters[6]` only for the random
operand (`arg2`); a constant reads `parameters[5]` alone, so it runs a
six-parameter one. A dump written by hand —as the test game's is— or by
another tool can have six.

**What is in question**, for whoever takes it: whether the compiler should
take a missing last parameter as 0 where RM2k's reader would, and whether
a page left out for one command should say so in the build's output, not
only in `culprits.json`. Not fixed: the test game's pages carry seven.

**How to see it again**: in the test game's `src/db/troops.json`, take the
last `0` off one of troop 11's `ControlVars`, build with `just -f
test-game/justfile cartridges` and read the troop pages' line in
`build/release/converter.log`.

## Log

### 2026-11-30, Hornero: promoted

Promoted by Hornero: verified with the test game's troop 11; compiling a six-parameter constant ControlVars as EasyRPG runs it, or at least naming the dropped page in the build, is not in doubt, and nothing seen changes.

### 2026-12-15, hornero: Taken by Cardón

Taken by Cardón, in a series of engine fixes taro asked for on 2026-12-15 (all the existing bugs and missing features of the engine, leaving the hardware limits aside for now), one after the other from the-advocate's local main 26846bf1.

### 2026-12-15, Cardón: Fixed: six compile when the operand reads only the sixth

In the-advocate's `cardon-fixes`, "A ControlVars with six parameters compiles when its operand reads six". easyrpg's `CommandControlVariables` reads `parameters[6]` only for random, item, actor and character; a constant, a variable or "other" with six now compile as with seven (the seventh read as 0), and the variable sweep and `note_constant` look at them too, or the variable would have no slot. An operand that needs the seventh still does not compile.

The other half of the question —naming a page left out in the build's output, not only in `culprits.json`— is not done here.

Tests: `a_control_vars_with_six_parameters_compiles_if_its_operand_reads_one`, seen red with the old check; the test game's troop 11 has its first page's `ControlVars` back at six parameters, which `test_troop.py` runs in battle.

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

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale

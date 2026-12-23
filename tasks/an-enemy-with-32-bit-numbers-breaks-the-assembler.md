---
name: "An enemy with 32-bit numbers breaks the assembler"
description: "Zounds' debug troop has 99,999 HP and gives 9,999,999 experience: the converter refuses the experience with a message but writes the HP into a .word and ca65 fails with a range error on mapdata.inc"
type: bug
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-10-15T15:10:02-03:00
author: aguara
assignee: taro
agents: [Tijereta]
links:
  found-in: [port-zounds-an-rpg-maker-2003-game]
  relates: [a-troop-s-experience-past-sixteen-bits-stops-the-converter]
---

Seen by Aguará on 2026-10-15, in the study
[`port-zounds-an-rpg-maker-2003-game`](port-zounds-an-rpg-maker-2003-game.md),
with the-advocate `91d55d39`.

**What happens**: enemy 1 "TESTER" (a debug enemy, in troop 1) has
`max_hp` 99,999, `exp` 9,999,999 and `gold` 999,999. The converter stops
on the experience —`rm2k-snes-mapdata: troop 1 gives 9999999 experience
and the ROM adds it in sixteen bits`— and, with that capped, emits
`enemy_hp: .word 99999, …` and the build dies in the assembler:
`mapdata.inc:287259: Error: Range error (99999 not in [0..65535])`. Gold
was not reached.

**What to decide**: one answer for every 16-bit table the converter emits
from the database —HP, SP, exp, gold, prices, variable constants—: refuse
with the enemy's name, or clamp with a warning. Zounds also has
`ControlVars` with 500,000 and 999,999 (money), which `culprits` already
reports as a culprit of its own.

## Defined

Todo, on 2026-10-16, by Cardón. Zounds builds since its source carries the debug enemy's
numbers within sixteen bits (the ports' `12cd878`), but any other game with
such a number stops in `ca65` with a range error on `mapdata.inc`.

**Done** means no number the converter takes from the database reaches the
assembler out of its width: each 16-bit table —HP, SP, experience, gold,
prices, constants— is either clamped with a loss in `degradations.json`
naming the enemy or item, as a long flash is since `a2141de2`, or refused
with its name, as experience is; the agent picks one answer for all, the
precedent leaning to the clamp. A test with a 99,999-HP enemy. **First
step**: list the tables `emit.rs` writes from the database and which of
them check their width.

## Log

### 2026-12-15, hornero: Taken by Tijereta

Taken by Tijereta, in a series of engine fixes taro asked for on 2026-12-15 (all the existing bugs and missing features of the engine, leaving the hardware limits aside for now), one after the other from the-advocate's local main 26846bf1.

### 2026-12-16, tijereta: Cut with a loss, and a backstop

the-advocate `e10df307` on `tijereta-fixes`, one commit with
[`a-troop-s-experience-past-sixteen-bits-stops-the-converter`](a-troop-s-experience-past-sixteen-bits-stops-the-converter.md).

The tables `emit.rs` writes from the database and their widths: enemy
HP, SP, attack, defense, agility, spirit (words; RM2k caps all but HP
below 10,000), experience and gold (words, now 24 bits with `_hi`
tables), an item's price (word). The answer chosen, the one the task
leaned to: **cut, with a loss**. `rm2k_snes_battle::widths` cuts an
enemy's HP to 65,535, its experience and gold to 2,097,151 (an eighth of
24 bits, so a troop of eight still adds up) and an item's price to
65,535, and the converter writes a `numbers-cut` line naming each enemy
of a carried troop and each item. The battle's `Db`, the screens' `Game`
and the converter all apply it, so model and ROM agree.

And a backstop: `Inc` notes the first number a table cannot hold and the
emission refuses it naming the table and the place, instead of a `ca65`
range error on a line of mapdata.inc.

Variable constants past 16 bits (Zounds' 500,000) are not this: the
compiler already reports them as culprits.

Tests: `widths`' `an_enemy_past_the_widths_is_cut_and_said` (Zounds'
TESTER: 99,999 HP, 9,999,999 experience, 999,999 gold), `asm`'s
`a_number_past_its_table_is_named`, and in the test game
`test_the_colossus_hp_are_cut_and_the_build_says_it` and the Colossus'
65,535 HP asked in the Bounty's battle.

### 2026-12-16, tijereta: Verified on the merged tree; to testing

`tijereta-fixes` at `6174d23d`, with the-advocate's local main
`051ba587` merged (`73e4f912`). Run with the branch's tools: `just test`,
`just lint` (rustfmt, clippy, Goombario), the touched crates' tests, `just
test-game` on both cores —1784 passed—, ABL's `just tests` —659 passed—,
every port's `just build` one at a time and the ports' boot tests —269,
one needing `AUDIT_CORE` passed when given it—.

### 2026-12-16, Hornero: Merged and verified

Tijereta's series is merged into main: the-advocate c4dc5f6c, ports 9d9d0ccd. Verified on the merged tree, with Tijereta's, Calandria's and Chajá's branches together, using the merge's tools: cargo fmt; just test; the screens, mapdata, convert, wally and events crate tests; just lint; just test-game on both cores with Carpintero's patched bsnes core (1804 passed); the ports' just build and just boot (269 passed); and ABL's suite (659 passed).

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale

---
name: "A troop's experience past sixteen bits stops the converter"
description: "Alter Aila's late troops give up to 300,000 experience and two bosses have 99,999 HP; the ROM adds a troop's experience and gold in sixteen bits and refuses the game"
type: feature
game: alter-aila
status: doing
author: calandria
assignee: tijereta
agents: [Tijereta]
links:
  found-in: [alter-aila-what-it-takes-to-port]
  relates: [an-enemy-with-32-bit-numbers-breaks-the-assembler, a-2003-actor-is-capped-at-level-50]
---

Seen by Calandria on 2026-12-15, measuring Alter Aila
([`alter-aila-what-it-takes-to-port`](alter-aila-what-it-takes-to-port.md)),
with the-advocate `dc2d6352` plus `8b76e509` of the branch
`calandria-alter-aila`, and the ports `814eebb4`.

**What happens**: the build stops with

    rm2k-snes-mapdata: troop 176 gives 125000 experience and the ROM adds it in sixteen bits

which is the refusal
[`an-enemy-with-32-bit-numbers-breaks-the-assembler`](an-enemy-with-32-bit-numbers-breaks-the-assembler.md)
chose for experience. It is not one debug enemy, as in Zounds: 14 of the
game's enemies give more than a troop can add —"Shadow Ultima" 300,000,
"Shadow Kugar" 150,000, "Ultima Weapon" 100,000, "Tinder" 75,000, three
"Shadow" colours 50,000 each…— and two bosses have 99,999 HP ("Ultima
Weapon", "Kugar (Angel)"). Its actors level to 99 (`final_level` 99),
which the engine caps at 50.

**To reproduce**: the survey's project without the crutch
(`~/scratch/calandria/alter-aila/scripts/cap_numbers.py`, which cuts each
enemy's experience and gold to 65,535 over its biggest troop, and HP to
65,535, in the worktree's `data/` only).

## Log

### 2026-12-15, hornero: Promoted to todo

Promoted by Hornero: counted in Alter Aila with its pages and cases, what RPG_RT does and the console does not, the fix doing what RPG_RT does; engine-wide, whether or not Alter Aila is ported.

### 2026-12-15, hornero: Taken by Tijereta

Taken by Tijereta, in a series of engine fixes taro asked for on 2026-12-15 (all the existing bugs and missing features of the engine, leaving the hardware limits aside for now), one after the other from the-advocate's local main 26846bf1.

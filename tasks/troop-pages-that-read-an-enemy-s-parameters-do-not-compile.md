---
name: "Troop pages that read an enemy's parameters do not compile"
description: "ControlVars with an enemy's HP, MP or stats as the operand, and the battle branches on whom a monster targets or which command an actor used, keep out some 760 of Alter Aila's troop pages, beside their trigger"
type: feature
game: alter-aila
status: doing
author: calandria
assignee: tijereta
agents: [Tijereta]
links:
  found-in: [alter-aila-what-it-takes-to-port]
  relates: [troop-pages-on-an-actor-s-command-never-run]
---

Seen by Calandria on 2026-12-15, measuring Alter Aila
([`alter-aila-what-it-takes-to-port`](alter-aila-what-it-takes-to-port.md)),
with the-advocate `dc2d6352` plus `8b76e509` of the branch
`calandria-alter-aila`, and the ports `814eebb4`.

**What happens**: three things a troop page asks of the battle do not
compile —`culprits.json`, troops—:

* `ControlVars` whose operand is an enemy's parameter (operand 8,
  `ControlVariables::Enemy` in easyrpg: HP, MP, maximums, attack, defense,
  spirit, agility): 13,618 uses in some 760 pages, in 109 of them the only
  culprit. Alter Aila reads every enemy's numbers into variables to show
  its "Analyze" and to compute damage.
* `ConditionalBranch_B` type 4, "the monster is the current target":
  8,659 uses in 673 pages, always with others.
* `ConditionalBranch_B` type 5, "the actor uses command N": 1,308 uses in
  109 pages, alone in 107.

The indices' comment in `rm2k-snes/events/src/indices.rs` says it: of the
battle branch's six questions the compiler translates the switch and the
variable, and "the other four … ask for battle state and do not compile".
Most of these pages are also on an actor's command
([`troop-pages-on-an-actor-s-command-never-run`](troop-pages-on-an-actor-s-command-never-run.md)),
so they matter only once those run; the rest are on turns.

**To reproduce**: build the survey's project and read `culprits.json`,
or `~/scratch/calandria/alter-aila/scripts/culprit_families.py` over it.

## Log

### 2026-12-15, hornero: Promoted to todo

Promoted by Hornero: counted in Alter Aila with its pages and cases, what RPG_RT does and the console does not, the fix doing what RPG_RT does; engine-wide, whether or not Alter Aila is ported.

### 2026-12-15, hornero: Taken by Tijereta

Taken by Tijereta, in a series of engine fixes taro asked for on 2026-12-15 (all the existing bugs and missing features of the engine, leaving the hardware limits aside for now), one after the other from the-advocate's local main 26846bf1.

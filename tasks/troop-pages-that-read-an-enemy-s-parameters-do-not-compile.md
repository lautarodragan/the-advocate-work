---
name: "Troop pages that read an enemy's parameters do not compile"
description: "ControlVars with an enemy's HP, MP or stats as the operand, and the battle branches on whom a monster targets or which command an actor used, keep out some 760 of Alter Aila's troop pages, beside their trigger"
type: feature
game: alter-aila
status: testing
status-changed: 2026-12-16T11:19:32-03:00
created: 2026-12-15T14:41:01-03:00
author: calandria
assignee: taro
agents: [Tijereta]
links:
  found-in: [alter-aila-what-it-takes-to-port]
  relates: [troop-pages-on-an-actor-s-command-never-run]
  found: [the-2003-battle-branches-have-no-rom-test]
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

### 2026-12-16, tijereta: The three compile, and run

the-advocate `7904adf8` on `tijereta-fixes`, and its merge with main
`d0ae8d87`.

* `ControlVars` kind 8, `ControlVariables::Enemy`: `a` the place from 0,
  `b` 0 HP, 1 SP, 2/3 maximums, 4–7 effective attack, defense, spirit,
  agility; 0 where there is no enemy. `op_var` asks `enemy_stat`, new in
  runtime/battle_events.s (`FAR4`), which reads the battle's combatants;
  the boot zeroes `BA_KID` so a read before any battle gives 0.
* `ConditionalBranch_B` 4 and 5 are RPG Maker 2003's
  (`IsRPG2k3Commands`): a 2000 game compiles them to the jump to the
  `else`, easyrpg's answer. A 2003 game gets `OP_IF` kinds
  `COND_BATTLE_TARGET` (0x40) and `COND_BATTLE_COMMAND` (0x41); the
  runtime keeps in `ba_acting` the actor, the chosen command's id and the
  lone enemy target of each ally's action, as
  `Scene_Battle_Rpg2k3::ProcessSceneActionBattle` tells the interpreter.
  The id comes from a new `actor_command_id` table, by the action the
  battle recorded: since main's own command lists (Mulita), the first
  command of that kind in the actor's list —two rows of one kind, a skill
  and a subskill command, answer the first one's id—.
* `fit` keeps and renumbers the members the variable read and the target
  branch name.

No new opcode. Tests: the compiler's
`control_vars_from_an_enemy_takes_every_stat` and
`the_battle_branches_on_the_action_compile`; in the test game, the case
`enemy-numbers` (troop 26, the Gauge) whose turn-0 page reads the Imp's
eight numbers into variables 2191–2198 and an empty place into 2199,
`test_a_troop_page_reads_an_enemy_s_numbers`. **No ROM test runs the two
branches**: the test game is a 2000 game.

### 2026-12-16, tijereta: Draft for the untested branches

What no ROM test runs is left as
[`the-2003-battle-branches-have-no-rom-test`](the-2003-battle-branches-have-no-rom-test.md).

### 2026-12-16, tijereta: Verified on the merged tree; to testing

`tijereta-fixes` at `6174d23d`, with the-advocate's local main
`051ba587` merged (`73e4f912`). Run with the branch's tools: `just test`,
`just lint` (rustfmt, clippy, Goombario), the touched crates' tests, `just
test-game` on both cores —1784 passed—, ABL's `just tests` —659 passed—,
every port's `just build` one at a time and the ports' boot tests —269,
one needing `AUDIT_CORE` passed when given it—.

### 2026-12-16, Hornero: Merged and verified

Tijereta's series is merged into main: the-advocate c4dc5f6c, ports 9d9d0ccd. Verified on the merged tree, with Tijereta's, Calandria's and Chajá's branches together, using the merge's tools: cargo fmt; just test; the screens, mapdata, convert, wally and events crate tests; just lint; just test-game on both cores with Carpintero's patched bsnes core (1804 passed); the ports' just build and just boot (269 passed); and ABL's suite (659 passed).

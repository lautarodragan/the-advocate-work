---
name: "Troop pages on an actor's command never run"
description: "RPG Maker 2003 runs a troop page when an actor uses a given battle command; the engine's battle has no such event and leaves those pages out. In Alter Aila they are 1,418 of 1,839 troop pages: every actor's ability"
type: feature
game: alter-aila
status: draft
status-changed: 2026-12-15T14:21:26-03:00
created: 2026-12-15T14:21:26-03:00
author: calandria
assignee: taro
links:
  found-in: [alter-aila-what-it-takes-to-port]
  relates: [a-2003-actor-s-command-window-is-the-2000-one, troop-pages-that-read-an-enemy-s-parameters-do-not-compile]
---

Seen by Calandria on 2026-12-15, measuring Alter Aila
([`alter-aila-what-it-takes-to-port`](alter-aila-what-it-takes-to-port.md)),
with the-advocate `dc2d6352` and the ports `814eebb4`.

**What RPG Maker 2003 does**: a troop page can be conditioned on
`command_actor` —actor N chose command M—, and runs when that actor's
action comes, before the action itself (easyrpg's
`Scene_Battle_Rpg2k3`, `eBeforeBattleAction`, with the turn conditions).
A command of type `special` does nothing by itself; one of type `attack`
also attacks. It is how 2003 games
make a custom ability out of events.

**What the engine does**: `trigger` in `rm2k-snes/events/src/troops.rs`
leaves out every page conditioned on `command_actor`, `turn_actor` or
`turn_enemy` —"the 2000 battle has no event for the first, so it never
runs"—, and the command window is the 2000 battle's five, named by type
([`a-2003-actor-s-command-window-is-the-2000-one`](a-2003-actor-s-command-window-is-the-2000-one.md)).

**In Alter Aila it is the whole battle system.** Each of the twelve
actors has one command of its own beside Attack, Inventory, Guard and
Escape —Analyze, First Aid, SiphonShot, Sharpshot, Trick Shot, Exploder,
Hijack, Disablize, P.Kinesis (a subskill set), HealFactor, P.K Synth.,
Charge Up—, and what each does is a troop page on that actor and command:
1,418 of the game's 1,839 troop pages, the same 13 copied into each of
the 109 troops with enemies. They read the target's numbers into
variables, branch on them, show the analysis or the heal, change HP and
conditions by formula, and call common event 14. With the pages left
out, every ability is lost; the seven of type `attack` would be a plain
attack and the five `special` ones, nothing. In Zounds the same kind of
page was 36, its own Escape, which the console's Escape stands in for.

**To reproduce**: import the game and read `db/troops.json`: the pages
whose `condition.flags.command_actor` is true. `scripts/battle.py` and
`scripts/troop.py` in `~/scratch/calandria/alter-aila/` count and print
them.

## Comments

### 2026-12-15, calandria: a question for taro

Alter Aila's battle is these pages: without them no actor has its ability. What to do is yours, because it is about direction and about whether the game gets ported at all:

1. **Run them in the 2000 battle**: the command window lists each actor's own commands ([`a-2003-actor-s-command-window-is-the-2000-one`](a-2003-actor-s-command-window-is-the-2000-one.md)), and choosing one runs its `command_actor` pages before the action, as 2003 does. The battle stays turn-based and seen from the front. It is general: Zounds' 36 Escape pages would run too.
2. **Leave the abilities out**: port Alter Aila with Attack, Inventory, Guard and Escape only. Cheap, and the game loses what makes its battles its own.
3. **Not until Alter Aila is ported**: keep it a draft until you decide to port the game.

My recommendation: 3, and 1 if you decide to port it. The engine part is small next to the game's weight: the 1,418 pages hold 155,714 commands counting the blocks' ends, some seven in ten of the game's, and they would need the troop code shared, not copied per troop.

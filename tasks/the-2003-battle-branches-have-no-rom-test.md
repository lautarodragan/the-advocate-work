---
name: "The 2003 battle branches have no ROM test"
description: "A troop page's ConditionalBranch on the actor's target or command compiles and runs in a 2003 game since 2026-12-15, but the test game is a 2000 game and no case executes either path on the console"
type: test
status: draft
status-changed: 2026-12-16T11:19:32-03:00
created: 2026-12-16T11:19:32-03:00
author: tijereta
agents: [Tijereta]
links:
  found-in: [troop-pages-that-read-an-enemy-s-parameters-do-not-compile]
---

Seen by Tijereta on 2026-12-15, doing
[`troop-pages-that-read-an-enemy-s-parameters-do-not-compile`](troop-pages-that-read-an-enemy-s-parameters-do-not-compile.md),
at the-advocate `7904adf8` on `tijereta-fixes`.

`ConditionalBranch_B` kinds 4 (the actor targets enemy N) and 5 (the actor
uses command N) are RPG Maker 2003's. A 2003 game compiles them to
`OP_IF` with `COND_BATTLE_TARGET` and `COND_BATTLE_COMMAND`, which ask
`ba_acting_is` in `runtime/battle_events.s`; `ba_acting_set` fills
`ba_acting` from each ally's action and the `actor_command_id` table. The
compiler's tests check the bytes, but **no ROM runs the two paths**: the
test game is a 2000 game, where both compile to the `else`. The
`actor_command_id` table and the runtime's lookup are exercised by nothing.

**What a fix asks**: a 2003 cartridge among the test game's, or a case in
a 2003 port's suite, with a troop page that branches on each and a fight
that chooses the actor's command and target.

## Log

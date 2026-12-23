---
name: "An actor nobody adds is never in the party"
description: "A branch on an actor who is not in the starting party nor in any ChangePartyMembers is always no, so its body is dead: dropping it on purpose, and saying so, keeps a page from being left out for a command that never runs"
type: feature
status: todo
status-changed: 2026-12-18T12:26:03-03:00
created: 2026-12-18T12:26:03-03:00
author: taro
agents: [Hornero]
links:
  found-in: [ib-two-doors-shut-by-code-that-never-runs]
---

taro, 2026-12-18, about Ib's two doors and the name screen:

> We should implement this one regardless, and we could optimize de static analysis to make sure we drop the unused page intentionally and not accidentally, but it’s not a high priority, I think…

**The rule.** `ConditionalBranch` on "is the actor in the party" has one
answer for an actor who is not in the starting party nor named by any
`ChangePartyMembers`, whose other half never runs. The converter takes the
`else` and the log says what was dropped and why, instead of stopping the
page at whatever that half holds.

**When it is not known**: a `ChangePartyMembers` that takes its actor from a
variable. One of those anywhere in the game, unless the variable's values are
known, and the rule does not apply to any actor.

**Before building it**: count in the thirteen ports which branches it
answers and which pages come in with it. Ib's two doors are the only ones
known, and they do not need it any more: their dead half is out of the port's
`data/`, and with the name screen it compiles. What is left to gain is bytes
and not depending on either.

Low priority.

## Log

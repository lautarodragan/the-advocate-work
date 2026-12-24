---
name: "The battle's item list opens at the top, and not where it was left"
description: "In RPG_RT the cursor of the battle's item list stays where the last one left it, for the next actor and the next turn; the console's goes back to the first item each time"
type: bug
status: queued
status-changed: 2026-12-24T00:16:24-03:00
created: 2026-12-19T16:18:24-03:00
author: cardon
agents: [Cardón, Calandria]
assignee: calandria
links:
  found-in: [the-battle-greys-switch-items-and-medicines-rm2k-lets-use]
---

Seen on 2026-12-19 in RPG_RT, under Wine with the runtime of 2015, in the test game's
dojo, map 631: Kael chooses the Gong, the second item, and Tobb's list, opened
right after, has the cursor on the Gong. After a turn it is still where the last
actor left it, and on the last item when the list got shorter.

![Tobb's list, just opened](images/the-battles-item-list-opens-at-the-top/rpg-rt-tobb.png)

The console puts `BA_ITEM_SEL` and `BA_ITEM_ARR` at 0 each time the list opens, at
`o_no_defends` in `runtime/battle_run.s`, the-advocate `7b313a2a`. By reading.

The skill list does the same with `BA_SKILL_SEL`; RPG_RT was not asked about it, nor
whether the cursor outlives the battle.

## Log

### 2026-12-19, Cardón: opened as a draft

Found asking RPG_RT about the battle's items; not fixed.

### 2026-12-19, hornero: Promoted to todo

Promoted by Hornero: seen in RPG_RT, and its lines are named. The skill list is
asked of RPG_RT with it.

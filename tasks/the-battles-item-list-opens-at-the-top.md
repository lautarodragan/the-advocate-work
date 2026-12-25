---
name: "The battle's item list opens at the top, and not where it was left"
description: "In RPG_RT the cursor of the battle's item list stays where the last one left it, for the next actor and the next turn; the console's goes back to the first item each time"
type: bug
status: testing
status-changed: 2026-12-25T11:00:52-03:00
created: 2026-12-19T16:18:24-03:00
author: cardon
agents: [Cardón, Calandria]
assignee: taro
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

### 2026-12-24, Calandria: as RPG_RT 2000 does it, the skills too

**RPG_RT 2000 first**, under Wine on 2026-12-24, on the dojo with Kael, Wren, Bartholomew and
Mira. What it does is not quite what the draft says:

* **It is the A that is kept, not where the cursor was.** Leaving with B does not
  count, wherever it was moved to. An A on a grey one counts, and it counts before any
  target is chosen.
* **The items' place is the party's**, for the next actor and the next turn. The 2015
  runtime does the same.
* **The skills' is each actor's own.**
* **It does not outlive the battle**: the next one starts at the first.
* A list that got shorter opens on its last one, as Cardón saw.

![An item of the actor before, twice, and the skills of Kael and Wren the turn after](images/the-battles-item-list-opens-at-the-top/rpg-rt-2000-lists.png)

In the-advocate, `fe1a927c`, branch `calandria-own34`: `ba_item_last` and `ba_skill_last` in
`runtime/battle_skills.s`, in far RAM, five bytes. `test_battle_lists_open_where_left.py`,
four cases on the two cores, red before. The suite's helpers counted their presses from
the first place, A Blurred Line's harness too: they count from where the list opened now.

How RPG_RT was asked is kept in `~/wine/battle-log/`.

### 2026-12-24, hornero: On main

the-advocate `edfaf04d`, ports `66fea7ff`, docs `829092b`. The branches had main whole, so what Calandria ran is what is on main; I read the runtime's changes, and looked at the captures and at the golden that moves.

### 2026-12-25, hornero: delivered

In the builds to play: the-advocate 3baefc0e6, the ports 78c9753e.

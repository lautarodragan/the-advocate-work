---
name: "The skills command does not ask for a condition that stops acting"
description: "The pause menu's Skills refuses only an actor at 0 HP; RM2k's CanAct also refuses one holding a condition whose restriction is 'does nothing', which the party can hold on the map since 2026-11-01"
type: bug
status: doing
author: chaja
agents: [cardon, Tijereta]
assignee: tijereta
links:
  found-in: [items-that-cast-a-skill-outside-battle]
  relates: [the-partys-conditions]
---

Seen by Chajá on 2026-11-01, doing
[`items-that-cast-a-skill-outside-battle`](items-that-cast-a-skill-outside-battle.md),
reading the-advocate at `0ba09da4`; not run.

`menu_choose` in `runtime/menu_list.s` asks, for the Skills command, that
the actor chosen can act —`Scene_Menu`'s `CanAct()`— and reads only its HP,
with the comment "Outside battle this port keeps no states". Since
[`the-partys-conditions`](the-partys-conditions.md) the party holds them on
the map, and easyrpg's `Game_Battler::CanAct` also says no for any held
condition whose `restriction` is `do_nothing`.

The special items cast from the items screen do ask it —`ic_can_act` in
`runtime/item_skills.s`, for who casts them—, so the two answers differ for
the same actor.

To reproduce: an actor with a condition that does nothing and lasts past a
battle, on the map —or given by an event's `ChangeCondition`—, and Skills
on it from the pause menu: RM2k sounds the buzzer, the console opens the
list.

## Log

### 2026-11-24, Cardón: to todo

Still so at `8b069fc2`: `runtime/menu_list.s` lines 977-979 ask Skills for
someone who can act and read only the HP ("Outside battle this port keeps
no states"), while `ic_can_act` in `runtime/item_skills.s` (line 146)
already asks `Game_Battler::CanAct` with the conditions. A bug against
RM2k with the fix in the tree: the menu asks `ic_can_act`. Read, not run:
the task's first step is the case that shows the buzzer.

### 2026-12-15, hornero: Taken by Tijereta

Taken by Tijereta, in a series of engine fixes taro asked for on 2026-12-15 (all the existing bugs and missing features of the engine, leaving the hardware limits aside for now), one after the other from the-advocate's local main 26846bf1.

---
name: "The skills command does not ask for a condition that stops acting"
description: "The pause menu's Skills refuses only an actor at 0 HP; RM2k's CanAct also refuses one holding a condition whose restriction is 'does nothing', which the party can hold on the map since 2026-11-01"
type: bug
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-11-02T01:40:09-03:00
author: chaja
agents: [cardon, Tijereta]
assignee: taro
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

### 2026-12-16, tijereta: Skill asks ic_can_act

the-advocate `26dfe666` on `tijereta-fixes`. `menu_choose`
(runtime/menu_list.s) asked only for the HP before opening an actor's
skills; it now asks `ic_can_act`, `Game_Battler::CanAct` —standing and
holding no "does nothing" condition—, as `Scene_Menu` does
(easyrpg's `src/scene_menu.cpp`, case Skill).

Test: the case `party-turned-to-stone` (Kael with state 8, Stone, a
persistent "does nothing" one) and `test_skill_is_refused_to_one_who_cannot_act`
in `test-game/tests/test_party_conditions.py`: red before on both cores.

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

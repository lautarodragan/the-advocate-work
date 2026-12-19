---
name: "The battle greys switch items and medicines RM2k lets use"
description: "Since the battle's item list carries every held item, a switch item marked usable in battle and a medicine that heals nothing are listed grey, while RPG_RT lets both be chosen and spent"
type: bug
status: doing
author: tijereta
agents: [Tijereta, Cardón]
assignee: cardon
links:
  found-in: [the-battle-s-item-list-leaves-out-what-it-cannot-use]
  found: [the-battles-item-list-opens-at-the-top]
---

Seen by Tijereta on 2026-12-15, doing
[`the-battle-s-item-list-leaves-out-what-it-cannot-use`](the-battle-s-item-list-leaves-out-what-it-cannot-use.md),
at the-advocate `07bb3af5` on `tijereta-fixes`.

**What RM2k does**: `Game_Party::IsItemUsable` in easyrpg
(`src/game_party.cpp`), in battle: a `switch` item is usable when it has
`occasion_battle`; a `medicine` whenever it is not marked "only outside
battle" (`occasion_field1`), whatever it heals —one that heals nothing is
chosen and spent—.

**What the port does**: the list's grey bit comes from `item_battle`,
which `item_usable_in_battle` in `rm2k-snes/battle/src/rules.rs` fills:
only medicines that heal HP or SP or remove a condition, and of the
`ko_only` ones those that revive; no switch item at all. So both kinds are
listed grey and A on them does nothing. Before 2026-12-15 they were left
out of the list.

**What a fix asks**: a battle action for the switch item —turn its switch
on when the action executes, as `Game_BattleAlgorithm::Item` does, and
spend it—, and letting the empty medicine be chosen and spent with its
line. No test game case holds either yet.

## Log

### 2026-12-16, Hornero: Promoted to todo

A bug against RPG_RT, which lets both be used. The fix only moves the console towards RM2k.

### 2026-12-19, Cardón: RPG_RT lets them be used, and so does the console

**RPG_RT first**, under Wine, on a new map of the test game, the belfry, 631, a battle
against a troop with a page for each switch:

* **A medicine that heals nothing** is white, asks for whom, and is spent when the
  turn comes. It says the item's line, with nothing under it. One for the whole party
  says that line once. A `ko_only` one that raises nobody is white too.
* **One that only removes death** leaves who it raises at 1 HP.
* **A switch item** for battle asks for nobody. The troop's page that waits for its
  switch runs right after its line, before the next action, in the same turn. Its
  `actor_set` greys it for who is left out; a medicine's does not.

![RPG_RT](images/the-battle-greys-switch-items-and-medicines-rm2k-lets-use/belfry-rpg-rt.png)

In the-advocate, branch `cardon-items`: `item_battle` says who can use each item
—nobody, anyone, or who its `actor_set` lets—, by `item_in_battle` in
`rm2k-snes-battle`, and `ba_item_start` turns the switch on.

**What it lets use in the ports**: The Way's *Special*, 2, which turns on its switch 1,
*FinisherENEMYBounce*, and is never spent; and Zounds' *Carne Asada*, 11, which raises
with 1 HP, and *Puré de Papas*, 12, which does nothing. No other port has one. The
Way's troops have no page on that switch: its common event 93 waits for it, back on
the map.

**Two things that stay as they were**, both in the book: the item is spent on choosing
it, where RPG_RT still offers it to the next actor; and the cursor skips who a
medicine is no good for, so one that is good for nobody is white and A does nothing.
Two comments of the runtime said that the first was RM2k's, and no longer do.

Found and not fixed: the item list's cursor,
[`the-battles-item-list-opens-at-the-top`](the-battles-item-list-opens-at-the-top.md).

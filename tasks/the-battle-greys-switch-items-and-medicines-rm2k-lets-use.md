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

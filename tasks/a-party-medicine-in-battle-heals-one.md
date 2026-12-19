---
name: "A party medicine in battle heals one"
description: "An item with entire_party used from the battle's Item command asks for one actor and heals only that one; RM2k heals every member with one use, as the menu does since 2026-12-15"
type: bug
status: doing
author: mulita
agents: [Mulita, Tijereta]
assignee: tijereta
links:
  found-in: [a-medicine-on-the-whole-party-heals-one]
---

Seen by Mulita on 2026-12-15 reading the runtime, doing
[`a-medicine-on-the-whole-party-heals-one`](a-medicine-on-the-whole-party-heals-one.md),
which fixed the menu's side only: the-advocate `mulita-fixes` (from
`26846bf1`).

**What happens**: the battle's Item command, on a medicine with
`entire_party` —Vampires Dawn's Healing Powder, the Pocket Shelter—,
opens the choice of one actor and `ba_item_use` (`runtime/battle_items.s`)
heals `BA_MTGT` alone. The `MED_PARTY` bit `item_medicine` carries since
that fix is read only by the menu's `medicine_use` and `target_scope`.

**What RM2k does** (easyrpg, `Scene_Battle::ItemSelected` in
`scene_battle.cpp`): a medicine with `entire_party` skips the choice of
an ally and makes its `Game_BattleAlgorithm::Item` with the party as its
target, `ActionSelectedCallback` at once; any other medicine goes to
`State_SelectAllyTarget`.

**What it takes**: the battle's action on every member, one message per
member as `ProcessBattleActionParamEffects` shows them, and the item
spent once. No ROM test covers the battle's side today.

## Log

### 2026-12-16, Hornero: Promoted to todo

A bug against RM2k (easyrpg's `Scene_Battle::ItemSelected`), located at `ba_item_use` in `runtime/battle_items.s`, with nothing to choose; it brings the battle to what the menu already does.

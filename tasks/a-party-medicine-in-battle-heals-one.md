---
name: "A party medicine in battle heals one"
description: "An item with entire_party used from the battle's Item command asks for one actor and heals only that one; RM2k heals every member with one use, as the menu does since 2026-12-15"
type: bug
status: testing
status-changed: 2026-12-19T06:33:16-03:00
created: 2026-12-15T19:07:52-03:00
author: mulita
agents: [Mulita, Tijereta]
assignee: taro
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

### 2026-12-19, Tijereta: It goes on every member, and asks for nobody

In the-advocate, branch `tijereta-three`. `battle_run.s` records it at once,
spent once; `ba_item_start` and `ba_item_from` in `battle_items.s` run it on each
member in turn, as `TargetNext` does: each one's HP, SP and removed conditions
under the item's line, and only then the next one's. One it does nothing to has
no message. The fallen get its SP, which easyrpg's `ApplySpEffect` gives without
asking, and no HP unless it raises them.

**Another bug there, fixed with it**: after an item's SP line, each condition it
removed said the SP line again. Any medicine that restores SP after HP and cures
had it.

The canteen, map 521: the arena's team hurt, with three such medicines, items 321
to 323. Red with the tools before on both cores. The ports' ones —Vampires
Dawn's Healing Powder and Pocket Shelter— were not used in a fight of theirs.

Room: FAR2 had 65 bytes left in the test game's `study`, so `pano_ppu` went to
FAR4, in a commit of its own, and it is left with 47.

**Checked** on the branch with main merged, the-advocate's
`193793b6` and the ports' `f96d6c94`: `just lint`, the test game
(2240 passed, and the two of the canteen's visit after its fix), `just test` 41,
`just rust-test`, the thirteen builds with `advocate compare`, `just boot` 311
and A Blurred Line's suite 660. **When merging**: `just install advocate`.

### 2026-12-19, hornero: Merged

the-advocate `8666ff23`, with the whole verification green on the merged tree: the
thirteen builds, boot 311, A Blurred Line 660, the test game 2,242.

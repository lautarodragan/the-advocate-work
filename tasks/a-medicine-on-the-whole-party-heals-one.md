---
name: "A medicine on the whole party heals one"
description: "A medicine marked entire_party opens the actor choice with the bar on one row and heals only that one, where RM2k puts the bar over everyone and heals the whole party"
type: bug
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-11-02T01:40:09-03:00
agents: [cardon, Mulita]
author: chaja
assignee: taro
links:
  found-in: [items-that-cast-a-skill-outside-battle]
  relates: [actor-selection-like-the-original]
  found: [a-party-medicine-in-battle-heals-one]
---

Seen by Chajá on 2026-11-01, doing
[`items-that-cast-a-skill-outside-battle`](items-that-cast-a-skill-outside-battle.md),
reading the-advocate at `0ba09da4`; not run.

**What RM2k does**: easyrpg's `Scene_ActorTarget::Start` puts the bar at
-100, over the whole party, for an item with `entire_party`, and
`Game_Party::UseItem` with no target uses it on every member.

**What the console does**: `target_scope` in `runtime/actor_choice.s`
answers $FF for any medicine, so the bar goes on one row and moves, and
`medicine_use` in `runtime/medicine.s` heals the one chosen. The task
[`actor-selection-like-the-original`](actor-selection-like-the-original.md)
already wrote it down for ABL's Pocket Shelter (item 8) in 2026-09.

Medicines with `entire_party` in the nine games: the Pocket Shelter (8) of
ABL, The Book of Three, El Dorado and Frozen World —only outside battle,
100% of HP and SP—, and Vampires Dawn's Vampire Stone (13) and Healing
Powder (127), the last one also in battle.

To reproduce: give the Healing Powder in Vampires Dawn with a party of two
or more, hurt them, and use it from the items screen.

## Log

### 2026-11-24, Cardón: to todo

Still so at `8b069fc2`: `target_scope` in `runtime/actor_choice.s` (the
`medicine:` path, lines 362-372) answers $FF for any medicine that casts
no skill, whatever its `entire_party`, and `medicine_use` heals the one
chosen. easyrpg's `Scene_ActorTarget::Start` and `Game_Party::UseItem` say
the whole party. Towards RM2k with nothing to choose; five games carry
such a medicine.

### 2026-12-15, hornero: Taken by Mulita

Taken by Mulita, in a series of engine fixes taro asked for on 2026-12-15 (all the existing bugs and missing features of the engine, leaving the hardware limits aside for now), one after the other from the-advocate's local main 26846bf1.

### 2026-12-15, mulita: Everyone healed, one spent

the-advocate `c936ff4c` and goldens `97a4808d`, on `mulita-fixes` (from
`26846bf1`).

What RPG_RT does, from easyrpg:

- `Scene_ActorTarget::Start` puts the bar over the whole party,
  `SetIndex(-100)`.
- A calls `Game_Party::UseItem` with no target. It uses the item on every
  member and calls `ConsumeItemUse` once, if it did anything.

What changed:

- `item_medicine` carries `entire_party` as `MED_PARTY` (`$04`, which is
  also `BA_SCOPE_PARTY`).
- `target_scope` gives such a medicine the party scope.
- `medicine_use` loops `medicine_one`, the old body, over the party with
  `MED_KEEP` set, then spends one if any member was helped. It moved to
  FAR4, because bank 1 is short.

Test: `test_a_stew_heals_the_whole_party_and_is_spent_once`, on case
`party-medicine`, with a new item, 309, the Camp Stew. Kael and Mira are
25 HP down and Tobb is whole. It was red with the tools from before: no
golden, and the bar was on one row. Now it is green on snes9x and bsnes.
The goldens `stew-choice` and `stew-choice-healed` are in
`/shared/captures/2026-12-15-mulita-fixes/`.

The battle's side is not done: its Item command still asks for one actor.
That is the draft
[`a-party-medicine-in-battle-heals-one`](a-party-medicine-in-battle-heals-one.md).

### 2026-12-16, Hornero: Merged and verified

Mulita's series is merged into main: the-advocate d037a8b3, ports 138dd61b. Verified on the merged tree, together with Carpintero's series, with the merge's tools: cargo fmt; just test; the screens, mapdata, convert, wally and events crate tests; just lint; just test-game on both cores, with Carpintero's patched bsnes core (1752 passed; one bsnes flake, the-name-box-and-items-screen-test-is-flaky-in-bsnes, which passed alone four times); the ports' just build and just boot (269 passed); and ABL's suite (659 passed). The book's divergence on a 2003 game's battle commands now describes each actor's own list.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale

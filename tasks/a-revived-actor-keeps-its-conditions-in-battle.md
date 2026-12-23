---
name: "A revived actor keeps its conditions in battle"
description: "An actor that falls in battle keeps its places until the battle ends, where the death's purge runs; raised in the same battle by a Phoenix Down it gets up still poisoned, where RM2k's death had already taken the poison"
type: bug
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-11-02T01:52:21-03:00
assignee: taro
agents: [cardon, chaja]
author: mulita
links:
  found-in: [a-medicine-does-not-cure-a-condition]
  relates: [the-revived-conditions-test-missed-command-once-in-bsnes]
---

Seen by Mulita on 2026-11-01, reading `runtime/battle_states.s` and
`runtime/battle_items.s` on the-advocate `mulita-medicine` (from
`0ba09da4`) while doing
[`a-medicine-does-not-cure-a-condition`](a-medicine-does-not-cure-a-condition.md).
Not reproduced on the console.

**What it is**: in RM2k, dying is `AddState(kDeathID)`, and `State::Add`
drops every condition ten points of priority below death's: a fallen actor
holds nothing else. The port's battle does not purge when an actor falls
—`act_st_battle_end` does it on the party when the battle ends, see its
comment in `runtime/party_states.s`—, so the fallen keep their places in
`ba_states`. A medicine that revives in battle (`ba_item_use`'s `fallen`
path, `MED_RAISES`) gives the HP back and leaves the places as they were:
the actor gets up with the Poison it fell with, and its next turns take HP,
which in RM2k they would not.

**To reproduce**: in A Blurred Line, an actor poisoned by `ChangeCondition`
falls in battle and another gives it a Phoenix Down (item 5) in the same
battle: it should stand with no condition.

**Where it would go**: the purge `ba_st_add` runs after a condition is
given, at the revival in `ba_item_use` —or, closer to RM2k, when an actor's
HP reach zero—. FAR2 has little room in Sunset over Imdahl: `just space`.

## Log

### 2026-11-24, Cardón: to todo

Still so by reading at `8b069fc2`: `act_st_battle_end`
(`runtime/party_states.s` line 502) purges the party at the battle's end,
and `ba_item_use`'s `fallen` path (`runtime/battle_items.s`, `MED_RAISES`)
revives without a purge; `27727355` (cure lists) did not touch it. RM2k's
`State::Add(kDeathID)` purges at the fall. Towards RM2k with nothing to
choose; reproducing it is the first step (the draft's steps). It is in
ABL's Known issues. Watch FAR2 in Sunset over Imdahl with `just space`.

### 2026-11-29, Chajá: reproduced in the test game, and purged at the fall

From the-advocate `e9c2f5fe`, branch `chaja-conditions`.

#### Reproduced

Not in A Blurred Line but in the test game, where a new engine case goes:
the tester's new "Battle" group, case `revived-conditions` —Ivo, poisoned
and at 5 of his 50 HP, and Una, against the Thorn, whose only action is
Sting, 30 HP on the whole party; turn 1 fells Ivo, turn 2 Una gives him a
Phoenix—. `test-game/tests/test_revived_conditions.py` reads his places in
`ba_states`. Red in both cores with the runtime as it was: fallen, Ivo
held `[2]`, and raised, still `[2]`.

#### The fix: at the fall, as RM2k

easyrpg's `Game_Battler::ChangeHp` adds the dead state when the HP reach
zero, and `State::Add` drops everything ten points below the significant
state, which for a dead one is death whatever its priority
(`GetSignificantState`). So the purge goes at the fall, not at the
revival: `ba_st_purge` is `ba_st_add`'s purge taken out, with death's
priority as the significant one for a combatant at zero HP, and
`ba_st_fallen` runs it and the parameters where a hit (`ba_attack`), a
damaging skill (`ba_skill_hp`), a skill's death (`ba_st_skill`) and a troop
page's `ChangeMonsterCondition` (`ba_st_change`) leave one at zero. Not on
`ChangeMonsterHP`'s lethal path: nothing raises an enemy, so what a fallen
enemy holds is not seen. `act_st_battle_end` keeps its purge as a net.
The test is green in both cores.

#### Space

56 bytes more of `FAR2`. `just space` in every port with the-advocate
`chaja-conditions` (this task's change and the flash's, in `FAR3`): FAR2
left is Desert Nightmare 102 B, Sunset over Imdahl 1,909 B and Vampires
Dawn 1,909 B, ABL 2,069 B, the rest above 2,000 B.

#### What ran, to testing

Branches `chaja-conditions` in the-advocate, the ports and the book, with
`main` merged. Both tasks' changes together, with the-advocate's
`.local-tools` (`advocate`): the test game's `just test` 239 passed and 6
skipped, the-advocate's `just test` 31 passed, ABL's `just tests` 1625
passed and 2 skipped, the ports' `just boot` 211 passed; no golden moved.
`abl.sfc` `96e755aa082ac901` (sha256, before merging `main`). Nothing to
reinstall when merging: only the runtime and the test game changed, no
Rust.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale

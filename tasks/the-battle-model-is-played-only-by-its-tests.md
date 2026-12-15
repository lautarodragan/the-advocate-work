---
name: "The battle model is played only by its own tests"
description: "With the battle's JSON questions gone, rm2k-snes-battle's simulate.rs —the battle played with the console's rules, some 2,700 lines— and field.rs are reached only by the crate's tests; only the constants screen.rs reads are the converter's"
type: refactor
game: advocate
status: doing
assignee: tijereta
agents: [calandria, Tijereta]
author: calandria
links:
  found-in: [what-the-three-gone-binaries-asked-only-their-tests-ask]
  relates: [battle-tests-without-simulate]
---

Seen by Calandria on 2026-11-29, in the-advocate's `calandria-dead-code`
(from `e9c2f5fe`), doing
[`what-the-three-gone-binaries-asked-only-their-tests-ask`](what-the-three-gone-binaries-asked-only-their-tests-ask.md).

**What is seen**: that task took out `model::simulate`, `field_skill` and
the other JSON questions of `rm2k-snes-battle`, which only the crate's
tests asked once the binary went. Its text said `simulate.rs` itself is
not dead because "the converter's `model` builds on its `Battle`,
`Combatant` and `Rng`"; it does not. `model::model` uses none of
`simulate.rs`, and after that commit, by `grep` over the workspace:

* `simulate.rs` (the battle played: `Battle`, `Combatant`, `Rng`,
  `TroopPage`, `skill_effect`, `apply_variance`…) is called only by the
  crate's `tests/` —`states.rs`, `skill_results.rs`, `attributes.rs`,
  `special_items.rs`, `map_only_skills.rs`, `weapon_attributes.rs`,
  `field.rs`— and by `field.rs`;
* `field.rs` (`use_skill`, a skill from the pause menu) only by
  `tests/field.rs`;
* what the converter does reach of it is the constants `screen.rs` puts in
  `model.json` —`BATTLE_SEED`, `COMMAND_ATTACK` to `COMMAND_SKILL`,
  `VICTORY`, `ESCAPE`, `DEFEAT`—, which the ROM's battle reads as equates.

**How to reproduce**: `rg 'simulate::|Battle::new|use_skill|Combatant::'
rm2k-snes --glob '!**/tests/**'` in the-advocate after that task's commit:
only `battle/src/simulate.rs`, `field.rs` and the constants in
`screen.rs` come out.

**What to decide**: whether the model goes, as the rest did —taro's "if
it is plain dead code, we can delete it", and
[`battle-tests-without-simulate`](battle-tests-without-simulate.md)'s
"`simulate` has no reason to exist"—, with the constants moved next to
`screen.rs` and the tests that play it; or stays as the crate's written
statement of RM2k's battle rules, with every number's easyrpg source, to
hold the ROM's battle code against by hand. Some of those tests
(`attributes.rs`, `states.rs`) may also cover functions of `attributes.rs`
and `states.rs` the converter calls through the model: those would be
retargeted, not dropped. It was left out of the task above because it is
several thousand lines more than the task named. Nothing a ROM carries
depends on it.

## Log

### 2026-12-08, Hornero: promoted by Hornero: taro already chose

What it asks was answered before it was asked: taro, on 2026-11-24 in
[`battle-tests-without-simulate`](battle-tests-without-simulate.md):

> [the name] Something about simulate going away, because we are testing
> implementation details; the random part is secondary.

and, of dead code reached only by tests, on 2026-11-27 in
[`the-screens-reference-drawing-has-no-caller`](the-screens-reference-drawing-has-no-caller.md):

> If it is plain dead code, I suppose we can delete it and that is it

So the model goes: `simulate.rs` and `field.rs` with the crate's tests
that only play them, the constants `screen.rs` reads moved next to it,
and the tests that also cover the converter's `attributes.rs` and
`states.rs` retargeted, not dropped. Its net, as for that deletion: no
dead-code warnings, the-advocate's suites, and every port's ROMs byte
for byte equal to `main`'s. Written by Chajá for Hornero, 2026-12-08.

### 2026-12-15, Hornero: Queued

taro asked for every refactor and docs task needing no decision of theirs to be queued. Any choice this one had is already answered or is taro's direction already written.

### 2026-12-15, Hornero: Taken for Tijereta

Taken for Tijereta.

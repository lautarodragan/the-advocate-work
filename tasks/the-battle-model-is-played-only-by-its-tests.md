---
name: "The battle model is played only by its own tests"
description: "With the battle's JSON questions gone, rm2k-snes-battle's simulate.rs —the battle played with the console's rules, some 2,700 lines— and field.rs are reached only by the crate's tests; only the constants screen.rs reads are the converter's"
type: refactor
game: advocate
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-11-29T06:50:39-03:00
assignee: taro
agents: [calandria, Tijereta]
author: calandria
links:
  found-in: [what-the-three-gone-binaries-asked-only-their-tests-ask]
  relates: [battle-tests-without-simulate]
  found: [the-escape-chance-averages-only-the-living]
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

### 2026-12-15, Tijereta: Dead, shown, and deleted

Started from the-advocate `80dda272` and the book `3733ee2`, on branches
`tijereta-battle-model`.

#### That it is dead

* `git log -S 'simulate::' -- rm2k-snes` ends at `e67a802f` (Calandria,
  2026-11-29): the last caller outside the crate's tests, `model::simulate`
  and `model::field_skill`, went there; its message already said
  `simulate.rs` and `field.rs` were left only for this task. `git log -S
  'field::use_skill'` ends at the same commit.
* After it, `rg 'simulate::|field::'` over the workspace outside
  `rm2k-snes/battle/tests/` finds only `field.rs` itself and the nine
  constants `screen.rs` reads for `model.json`.
* No crate other than the battle's names `simulate` or `field`, and
  nothing in the ports or the test game imports the crate's Rust (their
  harness is Python).

#### What went with them

Found by deleting the two files and checking, for every `pub` item of the
crate, who outside its own file and outside `tests/` names it:

* `rules.rs`: `floor_div`, `equipped_params`, `needs_target`,
  `skills_of`, `weapon_sp_of`, `weapon_critical_bonus`, `actor_critical`,
  `medicine_applies`, `item_usable_by`, and the `PARAM_MAX` re-export.
  The converter's `emit.rs` builds its critical table from
  `critical_percent` and `actor_critical_own`, which stay.
* `attributes.rs`: `Received` and its shifts, `apply`,
  `received_by_actor`, `received_by_enemy`, `actor_rank`, `armor`,
  `weapon_attributes`, and the unit tests of `apply` and the shifts. What
  `emit.rs` reads stays: `rate_of`, `physical`, `actor_own_rank`,
  `enemy_rank`, `RANK_NEUTRAL`.
* `states.rs`: `armor_keeps`, `actor_odds`, `enemy_odds`, `actor_all`,
  `enemy_all`. What `emit.rs` reads stays: `rate`, `actor_rank`,
  `enemy_rank`, `ACTOR_RANK`, `of_skill`.
* `db.rs`'s `SCOPE_SELF` and `SCOPE_PARTY` are now named by nobody; they
  stay, on purpose, as the other three of the five scopes do: they are the
  database's numbering, not the model's.

The constants `screen.rs` emits into `model.json` —`BATTLE_SEED`,
`VICTORY`, `ESCAPE`, `DEFEAT`, `COMMAND_ATTACK` to `COMMAND_SKILL`— are
declared in `screen.rs` now, with their docs; `COMMAND_NONE` and
`DAMAGE_MAX` were only the model's (the runtime has its own `BA_NONE` and
`BA_DAMAGE_MAX`).

#### The tests

* Gone, because they only played the model: `tests/field.rs`,
  `tests/skill_results.rs`, the battle-playing tests of
  `weapon_attributes.rs`, `map_only_skills.rs` and `special_items.rs`
  (the battle refusing an order, an item's turn).
* Retargeted: `tests/states.rs` and `tests/attributes.rs` test now what
  the converter calls —the ranks, the default ranks, the rates, the
  attribute's kind, `of_skill`, and that an actor's own rank leaves its
  armor out—. The `weapons_allow`, `usable_in_battle` and
  `item_skill_in_battle` tests stay; `weapon_attributes.rs` reads the
  actor's equipment with `initial_equipment` instead of a `Combatant`.

#### The comments

The runtime cited the model in some twenty-five comments as "the
contract" or "where the rule is explained"; each now cites the easyrpg
function the model cited, or the live function of the crate
(`actions_of_enemy`, `critical_percent`, `item_usable_in_battle`), checked
against `~/ref/easyrpg-player`. Comments only: no instruction moved.

### 2026-12-15, Tijereta: No ROM changes: every cartridge compared

Tools built with `just install-local .local-tools advocate` in a detached
worktree at `80dda272` (before) and in `tijereta-battle-model` at
`09d04c14` (after, both commits); each built the test game's 14
cartridges (`SOUNDFONT` FluidR3_GM, the same on both sides) and ABL's
`release` from the same ports worktree.

`advocate compare` before against after: `release`, `debug`, `lint`,
`msu`, `msu-rom`, `msu-versions`, `no-ink`, `no-speed-keys`, `nobody`,
`nobody-dressed`, `plain-window`, `storm`, `study` and `vblank` of the
test game, and ABL's `release`: all **equal byte for byte but for the id
and the header's checksum**, and every `.msu` equal (ABL's up to its
tail, the id's letters).

#### The book and the ports

* Book, `tijereta-battle-model`: `tools.md` and five divergences —
  conditions, attributes, items in battle, a skill's result lines, the
  menu's heals— no longer point at the model as current; the measurements
  made against it stay, dated. Relative links of the touched pages
  checked: none broken.
* Ports, `tijereta-battle-model`: one docstring of ABL's harness,
  `experience.py`, cited `Battle::experience`; it cites `troop_exp` now.

#### Found and not fixed

[`the-escape-chance-averages-only-the-living`](the-escape-chance-averages-only-the-living.md):
`ba_average` counts only the living, which was the model's rule too;
easyrpg's `GetAverageAgility` counts every battler.

### 2026-12-15, Tijereta: The merged tree's suites, green; to testing

`main` merged into the three branches —the-advocate `cdd69a50`, ports
`96d8a542`, book `57ac6e8`—: the-advocate `tijereta-battle-model` at
`8d425097`, ports at `2fb8f59d`, book at `905b17b`. Nothing new on `main`
names what went (`rg` over `rm2k-snes/` and `runtime/`). Tools reinstalled
locally on the merged tree (`just install-local .local-tools advocate`),
and run with them:

* `just test`: 31 passed.
* `just crate-test battle` and `just crate-test mapdata`: green.
* `just lint` (rustfmt, clippy with `-D warnings`, Goombario over the
  test game's 14 cartridges): green.
* `just test-game`, both cores (snes9x and bsnes): 1735 passed, 55
  skipped, 1 xfailed.
* ABL's `just tests`, with the merged tools on the PATH: 659 passed, 2
  skipped. `abl.sfc` (`release`) sha256 starts `874de6290859de70`.

**What no suite covers, said in so many words**: nothing runs the deleted
code any more, by design; the retargeted tests in `tests/states.rs` and
`tests/attributes.rs` cover the readers the converter calls, and that the
tables they feed did not change is the ROM comparison above, not a test.

To merge: the three `tijereta-battle-model` branches; reinstall
`advocate` (the battle crate and a comment of `mapdata`'s `emit.rs`; the
runtime's changes are comments only).

### 2026-12-15, hornero: Merged and verified

Merged into main with Calandria's, Carpintero's and Tijereta's batches together (the-advocate 6abd879c, ports f11ed804, docs 905b17b) and verified on the merged tree: just test, lint, rust tests with DITTO_CORPUS, the test game on both cores with the frame-skip bsnes (1740 passed), the ports' boot (269 passed) and ABL's suite (659 passed). The patched bsnes is now the machine's global core.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale

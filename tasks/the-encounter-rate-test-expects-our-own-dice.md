---
name: "The encounter rate test expects our own dice"
description: "test_encounter_rates.py holds the ROM, step by step, to events.Encounters —a Python copy of the console's encounter count, with its generator—, down to the random state and whether an encounter came up: the same nature as simulate, for the random encounters"
type: refactor
game: advocate
status: done
status-changed: 2026-12-06T00:17:28-03:00
created: 2026-11-27T19:35:16-03:00
assignee: taro
agents: [cardon, Mulita]
author: cardon
links:
  found-in: [battle-tests-without-simulate]
  found: [tests-that-still-expect-the-encounters-dice]
---

Seen by Cardón on 2026-11-27, classifying the battle tests, at the-advocate
`ab885b29` and the ports `dd440b5`; left out of
[`battle-tests-without-simulate`](battle-tests-without-simulate.md) on
purpose, as the assignment said.

**What it does**: ABL's `tests/rpgmaker/test_encounter_rates.py` walks the
hero over grass worth 100 and a forest worth 250 on map 5, and after each
step compares what the ROM keeps —`ENC_ACC`, the accumulated rate;
`ENC_IDX`, the table's row; `ENC_RNG`, the encounters' random state; and
`ENC_ASKS`, whether one came up— with `events.Encounters` in
`tests/harness/events.py`, fed the same rates and **the same seed**. That
class is the console's encounter count written again in Python, with its
xorshift: its docstring says whoever changes it has to change `runtime/`
in the same commit "otherwise the model and the console stop being the
same program". `test_encounter_steps.py` reads `Encounters.set_steps` for
the thresholds, and `tooling/test_encounters.py` holds the converter's
integer rewrite of `UpdateEncounterSteps` to it, without a ROM.

**What RM2k says** (easyrpg's `Game_Player::UpdateEncounterSteps`): the
accumulated rate and the row it climbs are deterministic —the terrains'
rates added up, `accumulated / steps` against the table—; whether an
encounter comes up on a step is a roll, `pmod / steps * rate / 100`. So the
first two can be exact, and `ENC_RNG` and `ENC_ASKS` are our dice: a
change of generator turns the test red with nothing wrong, as the battle
tests did.

## Comments

### 2026-11-27, Cardón: a question for taro

Should it follow the battle tests? Options:

* **(a)** exact accumulated rate and row, from RM2k's rule (the rates of
  the terrains stepped on, and the table the converter writes, which
  `tooling/test_encounters.py` already holds to easyrpg's float); the
  encounter itself only "it can happen", with a bounded seed loop on the
  ROM like the battle's critical, and `ENC_RNG` no longer compared. The
  forest's ×2.5 then shows only in the row, not in how often encounters
  come. **Recommended**: it is the battle's answer 2 (a), applied here.
* **(b)** as (a), plus the encounter rate measured over many steps —the
  forest's 2.5 times the grass's within a bound—: a few hundred steps,
  some seconds of suite.
* **(c)** leave it: `events.Encounters` is a Python spec in the harness,
  not a model of ours in Rust, and the test is the only one that sees the
  console's generator step by step.

## Log

### 2026-11-27, Hornero: promoted to `todo`, option (a)

Promoted by Hornero: taro already decided this for the battle the same
day —2 (a) of
[`battle-tests-without-simulate`](battle-tests-without-simulate.md):
rates only as "it can happen", with a bounded seed loop on the ROM every
run— and the reason, tests that do not depend on our dice, holds the
same here. So (a); taro can still ask for (b).

### 2026-12-04, Hornero: taken for Mulita

At taro's request, option (a), as promoted.

### 2026-12-04, Mulita: option (a)

On the-advocate `mulita-tests` (from `28a430d7`) and the ports
`mulita-tests` (from `300d21d1`), with the global tools.

**The test is the test game's now**: `test_encounter_rates.py` left ABL
for `test-game/tests/` on 2026-11-30, on the quarry's rubble, with its own
copy of the model. So the change is there:

* after each step, the ROM's `ENC_ACC` and `ENC_IDX` against RM2k's rule
  written in the test —the rates stepped on since the last encounter, and
  the row by `accumulated // steps` against easyrpg's table—; a step that
  brings an encounter leaves both at zero, and one whose chance, easyrpg's
  float, is past one has to bring one. `ENC_RNG` is not read;
* whether an encounter comes, only "it can happen":
  `battle.until_it_happens`, which now takes what to seed —`write=`—,
  writes `ENC_RNG` 1, 2, 3… (up to 10) and walks until one comes on the
  rubble with steps after it. Passes in snes9x and bsnes;
* the model class, its integer `enc_factor`/`enc_chance` and the import
  of `next_random` go from the file.

**ABL's `events.Encounters`** —the class and its generator,
`next_random`— had one user left, `tooling/test_encounters.py`, and goes.
What stays of it is what is not a roll: `encounter_zones`, a new
`encounter_candidates` (`GetEncountersAt`, which the half-open rectangle
test asks), and the converter's integer rewrite (`enc_base`,
`enc_rate_thresholds`, `enc_factor`, `enc_chance`), which the tooling test
still holds to easyrpg's float. In that file:

* the sea's and the one step's tests check the chance, without stepping a
  model: zero for a rate of 0 on every row, "always" from the first
  step's row with one step;
* `test_off_they_roll_no_dice` goes: it was about our generator's stream;
  that 0 steps turns them off is the test game's drummer, on the ROM;
* `test_step_eight_of_the_suites_case` goes: the case it guarded,
  `encounter`, left ABL for the test game's field on 2026-11-29.

`test_encounter_steps.py` is no longer in ABL either: it is the test
game's `test_encounters.py`, with its own `enc_base` and table and no
generator. But its field battle is frozen on the step our seed gives,
like ABL's harness's troop seeds: both are the draft
[`tests-that-still-expect-the-encounters-dice`](tests-that-still-expect-the-encounters-dice.md).

The comments of `runtime/encounters.s` and of the event compiler that
named `events.Encounters` no longer do, in their own commit (comments
only; it touches `rm2k-snes/events/src/compile.rs`).

What it no longer catches: how often encounters come, and the step a
given seed brings one on.

### 2026-12-04, Mulita: to `testing`

Branches `mulita-tests` in the-advocate and in the ports. Nothing to
install when merging: the only change outside `test-game/` and the ports'
tests is comments, in `runtime/encounters.s` and
`rm2k-snes/events/src/compile.rs`. ABL's whole suite green; the test
game's whole suite once with every change, at the end.

**2026-12-06, taro**: declared done on the review of 2026-12-05 by Aguará, against the-advocate 206750ce and the ports 31bc8e74: what the log says holds on main, and its tests ran.

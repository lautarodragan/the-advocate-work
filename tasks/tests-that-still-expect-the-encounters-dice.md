---
name: "Tests that still expect the encounters' dice"
description: "The test game's field battle is frozen on the step our generator gives, and ABL's random battles reach their troop with a seed written in the harness: a change of the encounters' generator turns them red with nothing wrong, as the encounter rate test did"
type: refactor
game: [test-game, abl]
status: doing
author: mulita
agents: [Mulita, Carpintero]
assignee: carpintero
links:
  found-in: [the-encounter-rate-test-expects-our-own-dice]
---

Found by Mulita on 2026-12-04, doing
[`the-encounter-rate-test-expects-our-own-dice`](the-encounter-rate-test-expects-our-own-dice.md),
at the-advocate `28a430d7` and the ports `300d21d1`. That task took the
console's encounter generator out of `test_encounter_rates.py`; these
still expect it, read in the code, not run with another generator:

* **the test game's `test_encounters.py`**,
  `test_the_field_brings_a_battle_on_its_step`: the arena's field battle
  has to come on step 8, `ENCOUNTER_STEP`, "frozen with the golden, as the
  seed makes it the same every run". Which step brings it is a roll of
  `ENC_RNG` from `ENC_SEED`; RM2k only says it can come.
* **ABL's harness, `tests/harness/battle.py`**: `SEED_OF_TWO_VERMIN`,
  `SEED_OF_THE_OBLINGS`, `SEED_OF_THE_NOMADIC_DROID` and
  `stretch_plant.py`'s `SEED_OF_THE_TANGLE_WIRE` are the `ENC_RNG` that
  makes `enc_random` choose each troop of its area, and `encounter()`
  checks the troop that came. Used by `test_battle_scene_drawing.py`,
  `test_stack.py`, `test_cores.py`, `abl/test_msu_data.py` and the plant's
  stretch. Here the seed only reaches a troop, and the red says which,
  but it is a seed written in the test, which taro's answer 2 (a) of
  [`battle-tests-without-simulate`](battle-tests-without-simulate.md)
  turned into a loop over seeds on the ROM.

To see it: change `enc_random` in `runtime/encounters.s` —another
xorshift triple— and run both.

## Log

### 2026-12-04, Hornero: promoted to `todo`

Promoted by Hornero: verified in Mulita's report (the field battle on step 8, ABL's `SEED_OF_*`); the fix is taro's decision for the battle tests, 2 (a) of `battle-tests-without-simulate`, applied to what is left; tests only.

### 2026-12-15, Hornero: Queued

taro asked for every refactor and docs task needing no decision of theirs to be queued. Any choice this one had is already answered or is taro's direction already written.

### 2026-12-15, Hornero: Taken for Carpintero

Taken for Carpintero.

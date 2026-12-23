---
name: "Tests that still expect the encounters' dice"
description: "The test game's field battle is frozen on the step our generator gives, and ABL's random battles reach their troop with a seed written in the harness: a change of the encounters' generator turns them red with nothing wrong, as the encounter rate test did"
type: refactor
game: [test-game, abl]
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-04T17:42:00-03:00
author: mulita
agents: [Mulita, Carpintero]
assignee: taro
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

### 2026-12-15, Carpintero: the troop by its number, the step by RM2k's bound

On `carpintero-suites`, not committed yet while the other dice are tried.

**ABL's harness**: the `SEED_OF_*` are gone. `battle.seed_of(sess, troop)` tries `ENC_RNG` at 1, 2, 3… from a snapshot —`BA_TROOP` written to `$FFFF` before each request, read up to 10 frames after, where `encounter_test` writes it— and leaves the console as it was; `encounter(sess, troop)` uses it, and the callers name only the troop: `test_stack.py`, `stretch_plant.the_tangle_wire`, `test_battle_scene_drawing.at`, `test_cores.py`'s battle and Game Over, and `test_scene_each_troop…`, whose swapped ROMs still come as 109. `test_msu_data.py` wrote a seed of its own, 1, also on the world's east, where it gave troop 247: it now asks for `TWO_VERMIN` and for `WORLD_TROOP = 247`, the one its `msu-world-*` goldens show. Probed with our generator: seeds 1, 9, 42 and 1 give the four troops as written, and 247 is seed 1's on (66,71,29).

**The test game**: `test_the_field_brings_a_battle_on_its_step` is now `test_the_field_brings_a_battle`, with no step frozen: it asks for 1 to 13 steps, where RM2k's table makes it certain on the arena (row 160 at 1280 = 13 steps of 100, the chance of 1/8 times 8, in `encounter_step`'s arithmetic), and keeps the golden, which does not show the step. And `walk_into_a_battle` turns back after 40 frames without changing cell, counting cells walked: `test_two_encounters.py` walked down for its second battle from wherever the first one stopped the hero, with as little as nine rows of room.

Run: the six ABL files that use encounters (`test_battle_scene_drawing.py`, `test_cores.py`, `test_stack.py`, `test_msu_data.py`, `test_ag7_and_the_plant.py`, `test_display_accesses.py`), 40 passed.

### 2026-12-15, Carpintero: committed and verified; to testing

the-advocate `980f859a` and the ports `1fedb6be`, on `carpintero-suites`, merged with main at `79a4ebb9` and `5ae55013`.

**Shown with other dice**: `enc_random`'s first shift at 5 instead of 7, built with the branch's tools, then reverted. The old tests red —`test_encounters.py`'s field battle "came on step 9, and it came on 8 when its golden was frozen", and `test_two_encounters.py`'s "no battle came in 3000 frames walking down", on both cores; ABL's old harness six reds in the six files that use an encounter—; the new ones green —the test game's encounter files with `test_game_over.py` and `test_encounter_rates.py`, 30 passed; ABL's six files, 40 passed—.

On the merged tree, with our generator: the test game whole, both cores, and ABL's `just tests`, green (numbers in [`a-missing-external-dependency-fails-its-test`](a-missing-external-dependency-fails-its-test.md)). No golden changed.

What it does not cover: `seed_of` tries up to 200 seeds, the longest list here being sixteen troops; a generator that never gives a troop of the list in 200 rolls would be red saying which troops it gave instead.

### 2026-12-15, hornero: Merged and verified

Merged into main with Calandria's, Carpintero's and Tijereta's batches together (the-advocate 6abd879c, ports f11ed804, docs 905b17b) and verified on the merged tree: just test, lint, rust tests with DITTO_CORPUS, the test game on both cores with the frame-skip bsnes (1740 passed), the ports' boot (269 passed) and ABL's suite (659 passed). The patched bsnes is now the machine's global core.

### 2026-12-16, Hornero: Merged and verified

Carpintero's series is merged into main: the-advocate d037a8b3, ports 138dd61b. Verified on the merged tree with the merge's tools: cargo fmt; just test; the screens, mapdata, convert, wally and events crate tests; just lint; just test-game on both cores, run with Carpintero's patched bsnes core (1752 passed; one bsnes flake, the-name-box-and-items-screen-test-is-flaky-in-bsnes, which passed alone four times); the ports' just build and just boot (269 passed); and ABL's suite (659 passed).

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale

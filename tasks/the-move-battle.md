---
name: "The move: battle"
description: "ABL's battle tests move to the test game's arena, with test-encounter-every-step and test-special's --test-encounters 8 as maps' own encounter steps; then test-special is empty and goes"
type: test
game: test-game
status: doing
assignee: chaja
agents: [chaja]
author: hornero
links:
  part-of: [abl-s-test-cartridges-become-test-game-cases]
---

**What moves**: the battle group of the classification, on top of [`battle-tests-without-simulate`](battle-tests-without-simulate.md); `test-encounter-every-step` (a map whose encounter steps are 1) and `test-special`'s `--test-encounters 8` (the arena's field with 8); the engine paths of `test_ag7_and_the_plant`, `test_animation_frames` and `test_battle_scene_drawing` (ABL's troops stay, C). When the others' moves are in, `test-special` is empty and goes —Hornero says when—.

taro, on 2026-11-29, for the whole move:

> Continuá con toda la mudanza en el orden y paralelismo que puedas, hasta que solo queden los `release` de los juegos que no son el test game.

The rule is the parent's —[`abl-s-test-cartridges-become-test-game-cases`](abl-s-test-cartridges-become-test-game-cases.md), Carpintero's classification in its comments—: a case in the test game is a real situation reached by playing, not a test page; ABL's case, test and goldens go in the same change; B and C tests stay in ABL.

## Log

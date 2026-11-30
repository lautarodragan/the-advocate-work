---
name: "The move: the menu, the shop, the title and saving"
description: "ABL's pause menu, shop, title and saving tests move to the test game, with test-title-4bpp, test-special's --text-padding (a database past 255 items), the empty party, a custom menu and a game-over picture"
type: test
game: test-game
status: doing
assignee: calandria
agents: [calandria]
author: hornero
links:
  part-of: [abl-s-test-cartridges-become-test-game-cases]
---

**What moves**: the pause menu and shop group and the title and saving group of the classification; `test-title-4bpp` (a title picture that does not fit at 8 bits); `test-special`'s `--text-padding 200` (a database with more than 255 items, written by a script); `test-special`'s empty party (`party-empty`, `party-empty-enters`: a start with nobody); and `CM_MENUS > 0` and `GAME_OVER_TILES > 0` of [`the-test-game-lacks-content-abl-s-runtime-branches-need`](the-test-game-lacks-content-abl-s-runtime-branches-need.md).

taro, on 2026-11-29, for the whole move:

> Continuá con toda la mudanza en el orden y paralelismo que puedas, hasta que solo queden los `release` de los juegos que no son el test game.

The rule is the parent's —[`abl-s-test-cartridges-become-test-game-cases`](abl-s-test-cartridges-become-test-game-cases.md), Carpintero's classification in its comments—: a case in the test game is a real situation reached by playing, not a test page; ABL's case, test and goldens go in the same change; B and C tests stay in ABL.

## Log

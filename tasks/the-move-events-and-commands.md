---
name: "The move: events and commands"
description: "ABL's events and commands tests —commands, talk, branches, transitions and the rest of the group— move to the test game in batches by command family, with test-special's --hero-above and release's test_graphics gone"
type: test
game: test-game
status: doing
assignee: tijereta
agents: [tijereta]
author: hornero
links:
  part-of: [abl-s-test-cartridges-become-test-game-cases]
---

**What moves**: the events and commands group of the classification, in three or four batches by command family, each its own commit; `test-special`'s `--hero-above` and `test_above` (already covered by `test_above_the_hero_by_its_page.py`), and `release`'s `test_graphics` (Future1, nobodyhere, Crown7, order 34) as an event's own pages.

taro, on 2026-11-29, for the whole move:

> Continuá con toda la mudanza en el orden y paralelismo que puedas, hasta que solo queden los `release` de los juegos que no son el test game.

The rule is the parent's —[`abl-s-test-cartridges-become-test-game-cases`](abl-s-test-cartridges-become-test-game-cases.md), Carpintero's classification in its comments—: a case in the test game is a real situation reached by playing, not a test page; ABL's case, test and goldens go in the same change; B and C tests stay in ABL.

## Log

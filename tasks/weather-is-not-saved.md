---
name: "The weather is not saved"
description: "A game saved under the rain or a sandstorm loads dry, where RM2k's saved game carries the weather and its strength; a page that asked for it once does not ask again"
type: bug
status: testing
status-changed: 2026-12-23T02:46:51-03:00
created: 2026-12-22T23:27:21-03:00
author: hornero
agents: [Hornero, Carpintero]
assignee: taro
links:
  relates: [weather]
---

`save_table` (`runtime/`, "What gets saved") has no `FAR_WEATHER`, and
[`weather`](weather.md) says so in passing: the weather does not travel in the save. RM2k's does: liblcf's
`SaveScreen` has `weather` and `weather_strength`, chunks 0x30 and 0x31, next to the tint and the flash.

The Longing Ribbon's map 7 asks for its rain once, in the scene on arrival, so a game saved there loads
without it. taro's save on that map, from 2026-12-22, loads with `FAR_WEATHER` at zero; whether they had the
rain on when saving is not known, since the debug screen can turn it off.

What has to go in is the kind and the strength; `weather_set` starts the drops. The debug screen's forced-off
weather is to be put back before saving, as `dbg_unforce` does with the tint and the timer. It changes the
save's format, and the old saves stop loading.

## Log

### 2026-12-22, hornero: Found while loading taro's save

Read, in the runtime and in liblcf, not yet played on RM2k. Towards RM2k and with nothing to choose: `todo`.
It waits for the batch.

### 2026-12-23, Carpintero: the type and the strength go in the save

In the-advocate, branch `carpintero-weather-save`, from `94e742b0` and apart from `carpintero-ended-routes`.

`save_table` has a line more, the type and the strength, after the panorama's: two bytes, so the saves from before
do not load. `load_game` asks `weather_set` for what the save brought, as a `WeatherEffects` would, and it starts the
drops or the sandstorm. `dbg_unforce` and `dbg_force` give the forced-off weather back for the copy and take it away
again after it.

Tests, each seen red with the runtime from before:

* `test_weather_in_the_save.py`, new: the outfitter's rain saved with the pause menu and loaded, on both cores. And a
  dry game that loads dry, which is a guard and was already right;
* `test_debug_screen.py`: the rain forced off, saved and loaded, on both cores;
* `test_zounds_sandstorm.py`, in the ports: a game saved on 113, in the sandstorm. It is there and not in the test
  game because no page of the test game asks for a sandstorm.

### 2026-12-23, Carpintero: to testing

On `carpintero-weather-save`, no golden moved:

* the test game, whole, with `FluidR3_GM.sf2`: 2589 passed, 8 skipped, 1 xfailed; `just lint`: green;
* ABL's suite: 659 passed and 1 red, `test_the_music_travels_in_the_save`, which finds the song counting from the
  end of the save; it counts the weather's two bytes now, and its file passes;
* the ports, all built, `just boot`: 345 passed.

Bank 1 loses 4 bytes: 860 left in Vampires Dawn. With the ended routes, 853 by adding the two: not measured on the
merged tree.

To install when merging: `just install advocate`, for the runtime's checkout; no crate changes. The ports' branch has
to go in together with the runtime's: ABL's test asks for a symbol only the new one has. The book's branch of the same
name takes the dry load off The Longing Ribbon's known issues.

What no test covers: The Longing Ribbon's own map saved under its rain, and that RPG_RT itself, played, brings the
weather back, which is read in liblcf. A weather forced off with a sandstorm underneath neither.

### 2026-12-23, hornero: In main

the-advocate `4c2b6398`, ports `4ab30121`, with the rest of the night's branches. Run on the merged tree: the
test game, 2633; ABL's suite, 660; just test, rust-test and lint; and the ports' boot, 599 of 601, whose two reds, one
chapter of Ib's walk on both cores, were fixed and all of Ib's 200 run again.

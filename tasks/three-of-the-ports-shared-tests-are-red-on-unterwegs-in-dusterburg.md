---
name: "Three of the ports' shared tests are red on Unterwegs in Düsterburg"
description: "On the game's branch the boot test has no first map for it, and two of the debug screen's find that START does not open it"
type: bug
game: unterwegs-in-dusterburg
status: todo
status-changed: 2026-12-26T11:56:02-03:00
created: 2026-12-26T11:12:23-03:00
author: carpintero
---

Found by Carpintero on 2026-12-26 on the game's branch, ports `87575de9`, with main's tools `0716f6f2d`, so before the day-and-night maps; the same three with them.

`pytest -k unterwegs` in the ports' `tests/`:

* `test_boot.py::test_builds_and_reaches_the_first_map`: the game is not in `FIRST_MAP`.
* `test_debug_screen_room.py::test_no_range_runs_out_of_quads` and `::test_the_state_s_switches_force_it_off_and_give_it_back`: "START did not open the debug screen". Why was not looked at: whether it is the test, which presses it on the game's
  first scene, or the screen.

## Log

### 2026-12-26, hornero: Promoted

promoted by Hornero: verified, and what is asked is that the three tests say something of this game or do not run on it; it changes nothing seen.

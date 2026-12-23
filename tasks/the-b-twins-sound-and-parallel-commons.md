---
name: "The B twins: sound effects and parallel commons"
description: "Test game twins for the engine paths ABL found on maps no leg reaches: a long effect replayed by a parallel page, a parallel common's PlaySound, parallel commons that allow and forbid saving, one resumed at its cursor, and a map with ten or more parallels"
type: test
game: test-game
status: done
status-changed: 2026-12-06T00:17:28-03:00
created: 2026-11-30T19:12:07-03:00
assignee: taro
agents: [huron]
author: hornero
links:
  part-of: [abl-s-release-test-pages-leave]
---

ABL's `test_rain.py` (all of it: its map-1 part is reached and stays, rewritten without its page), `test_map_permissions.py`, `test_parallel_commons.py` and `test_parallels.py`. The situations each needs are in the parent's log, "The B twins: none
of them deleted" (Carpintero, 2026-11-30).

## Log

### 2026-11-30, Hurón: the belfry and the street

From the-advocate `9014c749`, the ports `4f3e841a` and the docs
`4a64f25`, on branches `huron-b`; nothing of the-advocate's Rust or
runtime touched, the global tools.

#### Where each path went

| ABL's | Its page | The test game's | Reached by |
|---|---|---|---|
| `test_rain.py`, map 1: a long effect played again before it ends | `lightning` | stays in ABL, from `Session.arrive` to (1, 22, 56) with Talan; and `test_parallel_effects.py`: the belfry's bell (174 frames) every 121 ticks | the guide's "Belfry" |
| `test_rain.py`, map 20: a parallel common event's effect in a map's package | `party-11-in-20` | `test_parallel_effects.py`: common 36 `Drizzle`'s `Chime1` on the street, switch 1960 turned on right before the guide's `Teleport` | the guide's "Street, drizzling" |
| `test_parallel_commons.py`: 2 without a switch forbids saving, 8 allows it after a page forbids it, turning the switch off forbids it again | `in-5`, `without-save` | `test_parallel_commons.py`: commons 33 (no switch, forbids while 1957 is on) and 34 (on 1958, allows), stepped through by the tester's `saving-by-commons`, steps in variable 2391 | the tester's "Events" |
| `test_parallel_commons.py`: 1 turns its switch off, freezes at its cursor, resumes | `in-5` | `test_parallel_commons.py`: common 35 `Errand`, on 1959, which the belfry's messenger turns on | the guide's "Belfry" |
| `test_map_permissions.py`: entering a map that forbids saving, a common allows it on the next frame | `in-surl` | `test_map_permissions.py`: the vault with 34 on | the guide's "Vault, saving allowed" |
| `test_parallels.py`: the frame with ten or more parallels while walking | `in-11` | `test_parallels.py`: the street, 14 doors with a parallel page each reading its place and the hero's | the guide's "Street" |

Numbers used: switches 1957-1960, variables 2391-2394, maps 62 and 63,
common events 33-36.

The street's frame: 180 laps in 180 frames walking right with the camera
scrolling. Its pages repeated twice, still 180; three times, 90 —the flat
30 fps the test is for—, so the test sees the drop. Measured with
throwaway builds, not committed.

#### What stays in ABL, and why

* `in-5`: `test_panorama_golden.py` and `test_jump_passes_through.py`.
* `in-11`: `test_stack.py` (Carpintero's D checks).
* `lightning`: `test_msu_effects.py` —ABL's, the rain with MSU-1 on map
  1—, which is not mine; it can take `arrive` the same way.

Gone: `in-surl`, `without-save`, `party-11-in-20`, and ABL's
`test_map_permissions.py`, `test_parallel_commons.py`,
`test_parallels.py`.

#### Not shown red

The paths' fixes are old —the voices and the commons' packages
2026-10-20, the pure commons 2026-09-27, the list of parallels
2026-09-13—; putting the old code back was not tried.

#### The book

The divergence "pure parallel common events run only when what they read
changes" named ABL's `test_parallel_commons.py` as what enforces it: it
names the test game's now. And the test game's page in "Project
progress" has a paragraph for this.

#### The kiosk's flaky test

[`the-kiosk-s-route-effect-test-is-flaky-in-bsnes`](the-kiosk-s-route-effect-test-is-flaky-in-bsnes.md):
cheap, fixed in its own commit; its log says how.

### 2026-11-30, Hurón: merging main, and what the suites found

#### ABL

After merging the ports' main (`6b6077e7`), nothing asked for `in-11` nor
`lightning` any more —Carpintero's D checks and `test_msu_effects.py`
start from the real game now—: both went. `party-11-in-20` came back:
`test_walk_golden.py`'s `test_hero` walks map 20 too, by a formatted name
(`"party-11-in-%d"`) the grep for the case's name did not find; it is the
walking twins' task's.

#### The test game

* **A segfault in bsnes**, twice in a row at the same place before the
  merge, in the kiosk's speaker test, inside `Emulator::Audio::process`;
  each half of the files before it passed with it, and after merging main
  it no longer showed. Chajá had seen it too: what I found —gdb's
  backtrace, the bisect, an unload that made it worse— is in
  [`the-test-game-s-msu-effects-break-bsnes-late-in-the-suite`](the-test-game-s-msu-effects-break-bsnes-late-in-the-suite.md).
  The harness is as it was.
* **`test_speed_keys.py`'s route on the yard** lost a frame at its first
  step: a turn of two frames where main had one. The commons cost it —the
  table has five parallel common events to look at every turn, and 33,
  with no switch, runs on the frame after something it reads changes—;
  without 33 snes9x was back to one frame and bsnes not, so the yard's
  route start sits at the edge of the frame. The test now counts that
  route's steps in turns, which is what the step moves by; the pad's step
  on the clearing stays in frames, where a turn is a frame.
* `test_terrain_damage.py` is red with the global tools on main's
  `f207d425` itself, without anything of mine: Chajá's branch touched the
  converter (`scan.rs`). Run with `just install-local .local-tools
  advocate`.

### 2026-11-30, Hurón: done, to testing

Branches `huron-b`: the-advocate `a4a0cd7c` (with main `f207d425`
merged), the ports `9f8c872e` (with main `dde29b8b`), the docs `6975b02`
(main had not moved).

Verified, each at its branch's head:

* the test game whole, `just test-game` with `just install-local
  .local-tools advocate` (for Chajá's converter change on main): 1489
  passed, 49 skipped, 1 xfailed;
* ABL's `just tests`, global tools: 712 passed, 2 skipped; `abl.sfc`
  `01702803eb1be47b…` (sha256).

No goldens: none moved, none new. Nothing of the-advocate's Rust or
runtime changed: to install when merging, nothing of mine.

What the suites do not cover: the bell's and the drizzle's tests read the
voices' state in RAM, not the audio; the tests were not shown red with
the old code (see above).

**2026-12-06, taro**: declared done on the review of 2026-12-05 by Calandria, against the-advocate 206750ce and the ports 31bc8e74: what the log says holds on main, and its tests ran.

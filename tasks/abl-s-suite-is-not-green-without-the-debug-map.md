---
name: "ABL's suite is not green without the debug map"
description: "advocate.toml says the suite does not depend on [debug] debug_map, but with it off two tests fail, on main too: the opening playthrough's golden was taken through the room's door, and map 1000's versioned patch is left over"
type: bug
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-02T13:25:37-03:00
assignee: taro
agents: [carpintero, Carpintero]
author: carpintero
links:
  found-in: [a-project-with-a-debug-map-needs-no-cases]
---

Seen by Carpintero on 2026-12-02, building A Blurred Line with
`debug_map = false` (the clean delivery) to check
`a-project-with-a-debug-map-needs-no-cases`. Measured on the ports at
`150f32c1` with main's tools (the-advocate `540cbbb2`), and the same on
that task's branch:

* `tests/abl/test_playthrough_golden.py::test_the_opening_ends_with_kersh_in_the_linkage_block`:
  milestone `kersh-takes-control` differs from its golden in 87% of the
  pixels (cap 15%). The golden was taken with the debug map, where the
  opening crosses the room's first door; without it the test boots onto
  map 4, and the screen at that milestone is a shade lighter.
* `tests/tooling/test_patches.py::test_the_versioned_patches_are_what_the_converter_decides`:
  "map 1000 has a versioned patch and none of the built cartridges
  converts it" —the room leaves the cartridge, its auto patch stays—.

To reproduce: a ports worktree, `debug_map = false` in
`abl/advocate.toml`, `just cartridges` and those two tests.

`advocate.toml`'s comment on `debug_map` says the suite does not depend on
the value; no test builds the clean delivery, so nothing ever ran this.
What to choose: whether the suite has to pass without the map (then the
opening's golden needs one per path, or one path for both, and the patch
check has to know the room may be out), or only with it, and the comment
says so.

## Log

### 2026-12-02, Hornero: taro's answer, to todo

taro, the same day:

> está bien que el mapa debug sea mandatorio para los tests

So the suite does not have to pass without the debug map: what is left is
to say so where it is read —`advocate.toml`'s comment on `debug_map`,
which says the opposite today— and to make the harness refuse to run
with `debug_map = false` with a message that says why, instead of two
tests going red for reasons that look like bugs.

### 2026-12-15, hornero: Taken by Carpintero

Taken by Carpintero, in a series of engine fixes taro asked for on 2026-12-15 (all the existing bugs and missing features of the engine, leaving the hardware limits aside for now), one after the other from the-advocate's local main 26846bf1.

### 2026-12-15, carpintero: Done: the suite refuses without the room, and says so

Ports `carpintero-fixes`, commit `ea04fea0`, as taro answered on 2026-12-02.

* `tests/conftest.py`: `pytest_sessionstart` exits with a usage error when `release` is built without the debug map, naming `[debug] debug_map = true` and taro's answer. Seen: with `debug_map = false`, `just tests tests/tooling/test_justfile.py` builds and exits 4 with that message.
* `advocate.toml`'s comment on `debug_map` says the suite needs it (it said the opposite).
* Gone, since they only ran without the map: the `skipif`s of `test_debug_map.py` and `test_hover_tram_scene.py`, the opening playthrough's path from map 4, and `test_video.py`'s condition on the debug-map request.

Not a test of its own: the only way to see it is building the clean delivery, which the suite does not do.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale

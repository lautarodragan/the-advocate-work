---
name: "The book cites, in the present, A Blurred Line tests that left"
description: "Seven book pages say a test of ABL's suite covers something, and that test file no longer exists: it moved to the test game or was deleted with its test page"
type: docs
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-05T23:36:05-03:00
author: calandria
assignee: taro
agents: [Tijereta]
---

Seen by Calandria on 2026-12-05, reviewing the test-page tasks on the book
`133a5ea`, the ports `31bc8e74`, the-advocate `206750ce`. Each of these
lines says, in the present, that a file of A Blurred Line's suite tests
something, and no `test_*.py` of that name exists in the ports or in
the-advocate:

* `src/internals/the-msu-file.md:400`: "the debug screen's tests run with
  the `.msu` next to the ROM —`test_debug_screen_golden.py` in the ABL
  port and …". It left ABL on 2026-11-30 for the test game's
  `test-game/tests/test_debug_screen.py`
  ([`the-pages-the-camp`](the-pages-the-camp.md)).
* `src/divergences/what-special-items-from-the-menu-do-not-model.md:46`:
  "the caster told by the mean of five heals in
  `tests/rpgmaker/test_menu_special_items.py` of A Blurred Line". It left
  the same day; the caster is told apart by
  `test_medicines.py::test_the_caster_is_the_highest_level_who_may_use_it`
  in the test game, by a heal with no variance, not by a mean.
* `src/divergences/what-the-inn-s-gold-window-does-not-model.md:60`:
  "A Blurred Line's `tests/rpgmaker/test_inn.py` and `test_inn_golden.py`
  cover it, the goldens compared with the 2015 RPG_RT under Wine". Neither
  is in ABL any more ([`the-b-twins-terrain-numbers-and-the-inn`](the-b-twins-terrain-numbers-and-the-inn.md));
  the test game's `test_inn.py` has the greeting's goldens.
* `src/divergences/the-eight-frames-of-a-message-closing.md:13`: "the
  tests in `tests/abl/test_stones.py` in the ABL port … enforce it".
  `test_stones.py` went with map 11's pages
  ([`abl-s-release-test-pages-leave`](abl-s-release-test-pages-leave.md),
  the ports' `8594bfe1`); whether another test enforces that the A which
  closes a message is consumed was not looked for.
* `src/internals/events.md:165` names `tests/rpgmaker/test_jumps.py` of
  the ABL port: it is the test game's `test_jumps.py` since
  [`the-test-game-takes-the-harness-and-the-first-ten-tests`](the-test-game-takes-the-harness-and-the-first-ten-tests.md).
  An `internals/` page, which has to be current.
* `src/ports/abl/decisions/the-camera-offset-after-the-gate-is-the-games.md:33`
  names `tests/rpgmaker/test_camera.py`: it is the test game's
  `test_camera.py` now.
* `src/divergences/what-walking-by-a-movement-type-does-not-model.md:50`
  names `tests/abl/test_walkers.py`, deleted in the ports' `8594bfe1`; the
  test game has `test_walkers.py`.

How it was found: every `test_*.py` the book names, against the files of
that name in both repos; the ones only named in the past —"until
2026-11-30"— are fine and left out.

## Log

### 2026-12-05, Hornero: promoted to todo

Seven pages speak in the present of tests that moved; they point to the test game's cases. It holds up closing the-pages-the-camp and abl-s-release-test-pages-leave.

### 2026-12-15, Hornero: Queued

taro asked for every refactor and docs task needing no decision of theirs to be queued. Any choice this one had is already answered or is taro's direction already written.

### 2026-12-15, Hornero: Taken for Tijereta

The documentation batch, with Tijereta.

### 2026-12-15, Tijereta: Six pages point at what covers them today

The book's `ee2c0dc`, on `tijereta-docs-batch`. Each file checked by name against both repos (the-advocate `a0e4df2f`, the ports `3169a69c`), and each ABL file named in the past with the day its commit in the ports removed it:

- `what-special-items-from-the-menu-do-not-model.md`: the caster is told apart by the test game's `test_the_caster_is_the_highest_level_who_may_use_it`, over the Still Draught, whose heal has no variance; `test_menu_special_items.py` left on 2026-11-30 (`00068439`).
- `what-the-inn-s-gold-window-does-not-model.md`: the test game's `test_inn.py` covers the greeting with the gold window, the window after a battle and the three prices; ABL's two files left on 2026-11-30 (`5a1ff028`).
- `the-eight-frames-of-a-message-closing.md`: **no test covers the A that closes a message today**, as `wait_button`'s comment in the runtime already says; `test_stones.py` went in `8594bfe1`. Searched for: `wait_button`, "the A that closes" and "consum" in the test game's and ABL's tests; the hits (`test_boxes_in_a_row.py`, `test_chained_boxes.py`) are about the next box, not about the event in front.
- `what-walking-by-a-movement-type-does-not-model.md`: **the pacers' walk and their stop while a page runs are covered by no test today** (`test_walkers.py` went in `8594bfe1`); the page now says so, and names the test game's `test_flight.py` for the slots of the walkers in sight. The test game's `test_walkers.py` is about turning to talk, not about walking by a type.
- `internals/events.md` and ABL's camera decision: the test game's `test_jumps.py` and `test_camera.py` (`abad94c6`, 2026-11-22).

The seventh line, `internals/the-msu-file.md`'s debug screen tests, had already been fixed: it names the test game's `test_debug_screen.py`. Relative links of the touched pages checked with a script, and `mdbook build` passes.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale

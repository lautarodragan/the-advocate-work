---
name: "ABL's EraseEvent tests leave for the test game"
description: "The test game's test_erase_event.py now asks everything ABL's test_erase_event_for_real.py asked, of an event with a graphic; ABL's test and its two cases in test-special are left over"
type: test
status: done
status-changed: 2026-12-06T00:17:28-03:00
created: 2026-11-22T06:01:41-03:00
assignee: taro
agents: [cardon, carpintero]
author: tijereta
game: abl
links:
  part-of: [abl-s-test-cartridges-become-test-game-cases]
  found-in: [eraseevent-no-test-looks-at-what-is-seen]
---

Seen by Tijereta on 2026-11-22, doing
[`eraseevent-no-test-looks-at-what-is-seen`](eraseevent-no-test-looks-at-what-is-seen.md),
with the-advocate `tijereta-erase-event` (from `6a8f4162`) and the ports
at `1850365`.

The test game's `tests/test_erase_event.py`, map 14 "Erasure", asks what
ABL's `tests/rpgmaker/test_erase_event_for_real.py` asks, of a statue with
a graphic instead of ABL's invisible test-page event: that a foreground
page goes on past its `EraseEvent`, that another page of the erased event
does not start, and that loading the map again brings it back. It adds what
ABL's comment says that test leaves to a same-map jump: a `Teleport` to the
map it is on keeps the event erased.

What stays in ABL for it: the test, and its two cases `erase-event` and
`erase-event-after`, which only `test-special` carries —`release` excludes
them— so taking them out changes no golden of the cartridge taro plays,
but changes what `test-special` carries, and the other tests on it run
again.

What is not in the test game, and stays in ABL unless it gets a page of its
own: `tests/rpgmaker/test_erase_event.py`, an `EraseEvent` after a
`Teleport` to another map, which does nothing. It is a page of ABL's map
311, played. The test game could carry it as a touched event that jumps to
another map and then erases, with the page's next command as the check.

The events crate's three `EraseEvent` tests (`compile.rs`: after a jump,
this event's row, in a common event) are the compiler's bytecode and need
no ROM: they stay where they are. The ROM side of "in a common event it
does nothing" is tested nowhere.

## Log

### 2026-11-24, Cardón: to todo

Part of
[`abl-s-test-cartridges-become-test-game-cases`](abl-s-test-cartridges-become-test-game-cases.md),
which taro approved on 2026-11-24 and which names this move as the first.
The test game's `tests/test_erase_event.py` (the-advocate `e93c89ae`) asks
everything ABL's `test_erase_event_for_real.py` asks; deleting that test
and its two cases changes only `test-special`, not `release`. ABL's
`test_erase_event.py` (map 311, played) stays, as the draft says.

### 2026-11-29, Carpintero: ABL's test and its two cases out; to testing

ABL's `tests/rpgmaker/test_erase_event_for_real.py` and its cases
`erase-event` and `erase-event-after` deleted, with their lines in
`advocate.toml` (`release`'s `excluded_cases` and `test-special`'s
`cases`) and in `tests/README.md`. Checked first that nothing else read
them: no other test, harness module or tooling test names the cases, they
had no goldens, and their variables (17, 40, 41) and switch 1023 are only
named by the deleted test. `release` excluded them, so the cartridge taro
plays carries the same cases; `test-special` loses two pages, which
`test_text`'s assertion confirms leaves `push`'s bank crossing in place
(they carry no text).

The prose that cited the test as alive now says it in the past: ABL's
`test_erase_event.py` docstring (map 311's, which stays), the test game's
`test_erase_event.py` docstring, and the book's divergence "What erasing an
event does not model", which now names the test game's test as what
enforces it.

#### Branches

* the ports `carpintero-erase-event-out`, from `e1fba762`: `9ce14d87`.
* the-advocate `carpintero-erase-event-out`, from `e9c2f5fe`: a docstring
  of `test-game/tests/test_erase_event.py`.
* the docs `carpintero-erase-event-out`, from `b070d1d`: the divergence
  page; no link touched.

Nothing to install: no Rust changed.

#### Run

ABL's whole suite on the branch, with the global tools (the-advocate
`e9c2f5fe`): 1622 passed, 2 skipped. Before it, `tests/tooling/test_index.py`,
`tests/tooling/test_cartridges.py` and `test_text` of
`test_commands_golden.py`. `abl.sfc` (release): sha256 `e975ee9e…592f`.
The test game's suite was not run: its change is a docstring.

#### Still tested nowhere

As the task above says: the ROM side of an `EraseEvent` in a common event,
which does nothing. And ABL's `test_erase_event.py` (map 311) stays until
the test game has a touched event that jumps to another map and then
erases.

**2026-12-06, taro**: declared done on the review of 2026-12-05 by Calandria, against the-advocate 206750ce and the ports 31bc8e74: what the log says holds on main, and its tests ran.

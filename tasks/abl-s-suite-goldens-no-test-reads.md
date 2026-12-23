---
name: "ABL's suite goldens that no test reads"
description: "Six PNGs in ABL's tests/golden/suite/ are compared by no test: menu.png and menu-cursor-0.png, left by the 2026-11-30 menu moves, and four bsnes-*.png from 2026-09; and golden/suite has no guard like the playthrough's"
type: test
game: abl
status: todo
status-changed: 2026-12-05T23:39:58-03:00
created: 2026-12-05T23:36:05-03:00
author: calandria
---

Seen by Calandria on 2026-12-05, reviewing the move's tasks, on the ports
at `31bc8e74`.

**What was seen**: these files of `abl/tests/golden/suite/` are named by
no test, harness module or tooling test of `abl/tests/`:

* `menu.png` —its test, `("menu", 52, ("b:40",))`, left in `31dcb7ad`
  (the pause menu and End Game to the test game)—;
* `menu-cursor-0.png` —kept by `31dcb7ad` because
  `test_experience_drawing.py` read it with `frozen("menu-cursor-0")`;
  that test left in `2a051939` and the golden stayed—;
* `bsnes-73-right-60.png`, `bsnes-close-400.png`, `bsnes-close-60.png`,
  `bsnes-event.png` —their test became ROM against ROM in the-advocate's
  `2447237e` (2026-09-16), and they were only renamed since
  (`0541873a`)—.

Unlike `golden/playthrough/`, which
`tests/tooling/test_playthrough_goldens.py` guards (a stretch no test
names is red), `golden/suite/` has no guard: a golden whose test is
deleted stays, comparing nothing.

**How to see it**: for each PNG of `golden/suite/`, look for its name,
or the name less its last `-` part followed by a `%`, as a string in
`abl/tests/**/*.py`; the six above are the ones left once the
parametrized families (`%d-%s` of `test_walk_golden.py`,
`panorama-%d-arrival`, `delcentric-pump-%d-%s`,
`scene-world-troop-%d-without-1`) are accounted for, and `git log -S` on
each name says when its last reader left.

## Log

### 2026-12-05, Hornero: promoted to todo

Goldens no test reads are deleted, and golden/suite/ gets the guard golden/playthrough/ has, so it does not happen again.

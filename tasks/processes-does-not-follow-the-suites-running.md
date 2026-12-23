---
name: "PROCESSES does not follow the suites already running"
description: "ABL's `just tests` and the ports' `just boot` start 8 pytest workers whatever else runs; with two suites at once, 4 each ended sooner and spent 40% less CPU than 8 each"
type: test
status: draft
status-changed: 2026-12-06T00:17:52-03:00
created: 2026-12-06T00:17:52-03:00
author: huron
links:
  found-in: [how-much-of-a-test-is-the-emulator-drawing]
  relates: [the-suites-take-considerably-less]
---

Left by Chajá on 2026-11-22 in
[`how-much-of-a-test-is-the-emulator-drawing`](how-much-of-a-test-is-the-emulator-drawing.md)
("`PROCESSES`", in its log) as "not implemented: it is a machine knob,
and how agents count each other is Hornero's to decide", with no task of
its own; found without one by Hurón on 2026-12-05, reviewing that task
at the ports `31bc8e74`.

**What is seen**: `machine.just` at the root of the ports sets
`processes := env_var_or_default("PROCESSES", "8")`, fixed, for ABL's
`just tests` and the root's `just boot`. Chajá's measurements (not
repeated here): ABL alone, 8 workers 234 s wall and 1,155 s CPU, 12
workers 216 s and 1,690 s; two ABL suites at once, 8 workers each 368 s
and 2,097 s each, 4 workers each 340 s and 1,255 s each. Several agents
run suites at once most days.

Chajá's rule from those numbers: the workers of every suite running add
up to the cores —for instance a default of `max(2, 8 - <pytest workers
already running>)`—.

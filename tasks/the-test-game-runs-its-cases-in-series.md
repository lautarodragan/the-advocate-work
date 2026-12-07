---
name: "The test game runs its cases in series"
description: "`just test-game` runs pytest in one process, so its wall time is its CPU time; ABL's suite and the ports' boot run on xdist workers"
type: test
status: todo
author: huron
links:
  found-in: [how-much-of-a-test-is-the-emulator-drawing]
---

Left by Chajá on 2026-11-22 in
[`how-much-of-a-test-is-the-emulator-drawing`](how-much-of-a-test-is-the-emulator-drawing.md)
("What is left, with its numbers") with no task of its own; found
without one by Hurón on 2026-12-05, reviewing that task at the-advocate
`206750ce`.

**What is seen**: the `test` recipe of `test-game/justfile` (line 80)
runs `pytest tests {{args}}`, with no `-n`: one process. On 2026-11-22
it was 226 cases, 108 s of wall for 108 s of CPU; on 2026-12-05 it is
1570 passed, 52 skipped and 1 xfailed, and CI runs it too. With xdist,
as ABL's `just tests` and the ports' `just boot` do (`PROCESSES` in the
ports' `machine.just`), its wall time would go towards its slowest
case's; its CPU would not drop. Not measured at today's size.

## Log

### 2026-12-06, Hornero: promoted to todo

The longest suite, half an hour, on one core. First git blame: if serial is on purpose (bsnes's cothreads, the shared build), it says why there and this closes; if not, xdist as ABL's.

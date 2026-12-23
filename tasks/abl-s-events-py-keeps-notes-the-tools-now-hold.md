---
name: "ABL's events.py keeps notes the tools now hold"
description: "abl/tests/harness/events.py keeps, beside the names the tests read, long whys of the engine's numbers and opcodes that it says stay only until the runtime's citations point at the crate; since the-runtime-cites-events-py-a-file-of-abl-s-harness they do, and some of those notes are out of date"
type: refactor
status: draft
status-changed: 2026-12-15T03:44:07-03:00
created: 2026-12-15T03:44:07-03:00
author: tijereta
assignee: hornero
links:
  found-in: [the-runtime-cites-events-py-a-file-of-abl-s-harness]
---

Seen by Tijereta on 2026-12-15, in the ports at `3169a69c`, while doing
[`the-runtime-cites-events-py-a-file-of-abl-s-harness`](the-runtime-cites-events-py-a-file-of-abl-s-harness.md)
(the-advocate's `tijereta-docs-batch`, `7e063e35`).

`abl/tests/harness/events.py`'s docstring says the notes "the runtime and
`mapdata.inc` cite as 'see X in events.py'" stay there "until those
citations point at the crate, … with its copy there". After that branch
no line of the-advocate cites events.py in the present —`grep -rn
"events\.py" runtime rm2k-snes` there gives only `compile.rs`'s `git show
1487129f^:…` and lines in the past—, so the notes kept for that reason
have no reader left: the rain's model, the fade's 68, `VAR_REFRESH`,
`OP_ITEM`, `OP_WEATHER`, the variables' slots, `VAR_CHARACTER` and
`VAR_ACTOR`, `ChangeScreenTransitions` and the like.

Some are also out of date against the compiler they were copied to:
events.py says `VAR_CHARACTER`'s kinds 4 and 5 do not compile, and they do
since 2026-10-11 (`VAR_CHARACTER` in rm2k-snes-events' `compile.rs`); it
says the variable slot is eight bits, and it is a word since 2026-12-07.

**What to do**: take out of events.py the notes whose copy lives in the
tools, keeping what ABL's tests read —the names, `key_value`, the
encounters' model— and what protects code still there; and its docstring
says so. Nothing seen or heard changes; ABL's `just tests` is the check.

**To reproduce**: read events.py's docstring and the comments without a
line of code under them, against `grep -rn "events\.py"` in the-advocate.

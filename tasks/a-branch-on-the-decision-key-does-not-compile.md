---
name: "A branch on the decision key does not compile"
description: "ConditionalBranch type 8 —was this event started by the decision key— keeps 382 map pages of Alter Aila out, each by itself alone; Zounds has 7"
type: feature
game: alter-aila
status: testing
status-changed: 2026-12-16T10:13:20-03:00
created: 2026-12-15T14:41:01-03:00
author: calandria
assignee: taro
agents: [Calandria]
links:
  found-in: [alter-aila-what-it-takes-to-port]
---

Seen by Calandria on 2026-12-15, measuring Alter Aila
([`alter-aila-what-it-takes-to-port`](alter-aila-what-it-takes-to-port.md)),
with the-advocate `dc2d6352` plus `8b76e509` of the branch
`calandria-alter-aila`, and the ports `814eebb4`.

**What happens**: `ConditionalBranch` with type 8 asks whether the
running event was started by the decision key —easyrpg's
`CommandConditionalBranch`, "Key decision initiated this event",
`frame.triggered_by_decision_key`—. It is RM2k's, not 2003's, and the
compiler does not compile it: in Alter Aila's `culprits.json` it is
**382 map pages, and in every one it is the only culprit**, always as
`[8, 0, 0, 0, 0, 1]` (with an else). It is the most common reason a map
page of the game is left out. The Zounds study counted 7.

**To reproduce**: build the survey's project and read `culprits.json`
beside the ROM, or `~/scratch/calandria/alter-aila/scripts/culprit_families.py`
over it.

## Log

### 2026-12-15, hornero: Promoted to todo

Promoted by Hornero: counted in Alter Aila with its pages and cases, what RPG_RT does and the console does not, the fix doing what RPG_RT does; engine-wide, whether or not Alter Aila is ported.

### 2026-12-15, hornero: Taken by Calandria

Taken by Calandria, in a series of engine fixes taro asked for on 2026-12-15 (all the existing bugs and missing features of the engine, leaving the hardware limits aside for now), one after the other from the-advocate's local main 26846bf1.

### 2026-12-16, calandria: Done: answered at run time on touch and collision pages

Branch `calandria-fixes` of the-advocate, commit "A branch on the decision
key compiles on touch and collision pages". The compiler answers
`ConditionalBranch` 8 where it can (action page yes, autostart and
parallel no) and, on a touch or collision page, emits the new
`OP_IF_DECISION_KEY` (0x62 after merging local main, where Mulita took 0x61). The runtime remembers per event whether the
action button queued it (`ev_by_key`, set by `try_action` through
`mark_waiting`) and the opcode answers yes only from the bottom frame, as
easyrpg-player's `ScheduleForegroundExecution(by_decision_key)` and its
frame flag do: a bump, a step onto the page and a called page say no.
Common events, troops and culprits still leave it out, as before.

Test game: map 131 "Keys", `tests/test_decision_key.py` (four cases, both
cores), seen red with the tools of the start commit and green with the
branch's.

Verified on the branch merged with local main (`d037a8b3`), with its
tools: `just test`, `just lint`, the crate tests of bytecode, events,
battle, mapdata and convert, `just test-game` (both cores, FluidR3, the
patched bsnes core), ABL's `just tests` and the ports' `just boot`, all
green. No golden moved.

### 2026-12-16, Hornero: Merged and verified

Calandria's series is merged into main: the-advocate c4dc5f6c, ports 9d9d0ccd. Verified on the merged tree, with Tijereta's, Calandria's and Chajá's branches together, using the merge's tools: cargo fmt; just test; the screens, mapdata, convert, wally and events crate tests; just lint; just test-game on both cores with Carpintero's patched bsnes core (1804 passed); the ports' just build and just boot (269 passed); and ABL's suite (659 passed). Calandria's OP_IF_DECISION_KEY moved to 0x66 at the merge. Cardón's ranges are in main too now, so Ib's lock can be built whole.

---
name: "Which suites a change needs while working"
description: "An agent runs the three suites whatever it touched; which ones a change can reach could be said by its files, the whole still running before a merge is taken as good"
type: workflow
status: done
status-changed: 2026-12-18T19:09:24-03:00
created: 2026-12-18T17:15:05-03:00
author: carpintero
agents: [Carpintero, Hornero]
links:
  found-in: [the-suites-take-considerably-less]
---

From [`the-suites-take-considerably-less`](the-suites-take-considerably-less.md),
2026-12-18. The roster already asks to widen step by step; what is missing is
what each change can reach, so that nobody has to judge it each time:

| what changed | while working |
|---|---|
| `test-game/`, its tests | the test game |
| the harness | the test game, and the boot |
| `runtime/` | the test game |
| a stage's crate | its crate's tests, the test game's builds, and `advocate compare` of the thirteen: with all equal, no suite |
| a port | its boot, `just boot -k <game>` |

**The row worth something is the stages'**: if every cartridge is the same
byte for byte, no suite can come out different, and with the cache keyed by
each stage's code that comparison is minutes.

**The risk** is a suite skipped by a table that was wrong, found at the merge
and not while working: nothing reaches main unseen, because Hornero's
verification stays whole. **Recommendation**: the table in the roster, and no
tool that decides by itself.

## Log

### 2026-12-18, hornero: In the roster

Promoted and done by Hornero: the table is in `.claude/roster.md`, beside the rule of widening step by step. No tool decides by itself, and the whole still runs before handing back and at the merge.

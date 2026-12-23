---
name: "No test draws the timer beside the counter, or at the bottom"
description: "Since the timer writes OAM itself and leaves oam_slot, high_ptr and high_acc for whoever comes next, the counter's objects depend on that hand-over; no golden puts the two on screen together, nor the timer at the bottom under a top message window"
type: test
game: test-game
status: todo
status-changed: 2026-12-05T23:41:23-03:00
created: 2026-12-05T23:36:09-03:00
author: carpintero
links:
  found-in: [the-on-screen-timer-is-expensive-to-draw]
---

Seen by Carpintero on 2026-12-05, reviewing
[`the-on-screen-timer-is-expensive-to-draw`](the-on-screen-timer-is-expensive-to-draw.md)
at the-advocate `206750ce`.

**What is not covered**: `timer_oam` (`runtime/timer.s`) no longer goes
through `emit_object`; it writes its eight or ten objects and leaves
`oam_slot`, `oam_high`'s first two bytes and `high_ptr` as `emit_object`
would have, with the colon's two bits pending in `high_acc`. The
counter, `counter_oam`, comes right after it in `build_oam`
(`runtime/oam.s`) and carries on the small table from there. The task's
log says it: "none puts the timer and the counter on screen together (the
same-OAM check above did, once)", a scratch script on snes9x.

The test game's `test_timer.py` shows the timer alone, at the top; no
test finds `timer` and `counter` both on, and none opens a message window
at the top so the timer goes to the bottom (`MSG_PLACE`, `LINES - 20`).
`test_counter.py` never turns the timer on.

How to see it: `grep -n timer test-game/tests/test_counter.py` gives
nothing; `grep -ln MSG_PLACE test-game/tests` gives only
`test_message_window.py`, which shows no timer.

## Log

### 2026-12-05, Hornero: promoted to todo

A path no test executes, on a change already merged: a test-game case for each position.

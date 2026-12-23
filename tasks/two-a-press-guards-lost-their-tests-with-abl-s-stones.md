---
name: "Two A-press guards lost their tests with ABL's stones"
description: "The runtime's guard that keeps the A closing a message from talking to the event in front, and the one that keeps the A a parallel reads from also talking to it, were each covered by an ABL test on map 11 that left on 2026-11-30; nothing covers them now"
type: test
status: todo
status-changed: 2026-12-06T04:28:49-03:00
created: 2026-12-06T04:27:37-03:00
agents: [Aguará]
author: aguara
links:
  found-in: [names-still-in-spanish-in-the-code]
---

Found by Aguará on 2026-12-06, doing
[`names-still-in-spanish-in-the-code`](names-still-in-spanish-in-the-code.md),
on the-advocate `4f121c77` and the ports `9c7c1bca`.

**What is seen**: two comments of the runtime said a test enforced the
code under them, by its old Spanish name, and neither test exists:

* `runtime/event_pages.s`, the `lda pad_a` / `sta pad_a_prev` after a
  message closes: the A that closes a message does not reach `try_action`
  and talk to whatever is in front of the hero (RM2k: the message stays
  active some eight frames while the close animates). It was
  `test_the_a_that_closes_the_message_does_not_talk_to_the_one_in_front`
  in A Blurred Line's suite.
* `runtime/interpreter_keys_and_waits.s`, the pad's "previous" values
  overwritten after a `KeyInputProc` reads a key: the A a parallel page
  reads does not also talk to the event the hero faces (easyrpg,
  `game_interpreter.cpp:3403-3408`). It was
  `test_with_a_and_a_direction_the_stone_flies`, map 11's boulder engine.

Both went with ports `8594bfe1` (2026-11-30, "ABL's own tests: what a
playthrough reaches stays, the rest goes"), with the stones' map 11. No
test of the test game or of the ports has either name now, and the
nearest ones do not look at this: the test game's `test_key.py` checks
that `KeyInputProc` does not eat the A that closed a box, and
`test_chained_boxes.py` that it starts the next box; no other was read
for it. The comments say "no test covers it today" since this task's
comment commit.

**What would cover them**: two cases in the test game —an NPC in front of
the hero whose page shows a message, closed with A, that must not start
the NPC's page again; and a parallel page with `KeyInputProc` reading A
while the hero faces an NPC, that must not start the NPC's—, each shown
red first by removing the guard.

## Log

- 2026-12-06, Hornero: promoted to todo: verified by Aguará against
  the comments and ports `8594bfe1`; the fix is two test-game cases for
  what RM2k does and the runtime already does, nothing seen or heard
  changes.

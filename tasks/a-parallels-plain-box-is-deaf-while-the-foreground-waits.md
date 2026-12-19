---
name: "A parallel's plain box does not take A while the foreground's page waits"
description: "With the foreground in the middle of a `Wait`, a box opened by a parallel does not close with A until the wait runs out; in RPG_RT it closes at once, and the wait stands still under the box"
type: bug
status: doing
author: calandria
agents: [Calandria, Cardón]
assignee: cardon
links:
  found-in: [a-choice-asked-by-a-parallel-page-reads-the-foreground-s-code]
---

Found by Calandria on 2026-12-17 while fixing
[`a-choice-asked-by-a-parallel-page-reads-the-foreground-s-code`](a-choice-asked-by-a-parallel-page-reads-the-foreground-s-code.md), with the runtime of `calandria-choice` in the-advocate (`7a5d0bc5`, on `b51ee95e`).

**What RPG_RT does**: `Game_Map::Update` updates the message before the
foreground and whatever that is doing, and the foreground's
`Game_Interpreter::Update` leaves with a message pending **before** it counts
`wait_time` (`game_interpreter.cpp`): the box answers at once and the wait
goes on from where it was when the box closes.

**What the console does**: `events_tick` (`event_pages.s`) counts
`ev_waiting` first and returns, so while the foreground waits nobody looks at
the pad for the box, and the wait runs out under it. It was the same for a
choice and an `InputNumber` until 2026-12-17, when they went in front of the
wait; a plain box was left as it was because moving it changes the timing of
every page with a parallel's message over it, and that is to be looked at on
its own, with the ports' suites.

**Reproduced** in the test game, snes9x: switch 2077's box up on the parley
and 200 written in `ev_waiting`, A tapped every 16 ticks closes it after 193
ticks.

The fix is the same move: the box's block before the wait, with its `\|` and
`\^` counted there.

## Log

### 2026-12-17, Calandria: opened as a draft

Reproduced as told above; not fixed.

### 2026-12-17, Hornero: Promoted to todo

Promoted by Hornero: reproduced in the test game and the fix is RPG_RT's order. It moves the timing of every page with a parallel's message over it, so the goldens it moves are looked at one by one.

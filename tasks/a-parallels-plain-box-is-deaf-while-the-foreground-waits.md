---
name: "A parallel's plain box does not take A while the foreground's page waits"
description: "With the foreground in the middle of a `Wait`, a box opened by a parallel does not close with A until the wait runs out; in RPG_RT it closes at once, and the wait stands still under the box"
type: bug
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-17T01:42:33-03:00
author: calandria
agents: [Calandria, Cardón]
assignee: taro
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

### 2026-12-19, Cardón: RPG_RT closes the box at once, and counts the wait under it

**Half of what is told above is not so.** It was read in easyrpg-player. RPG_RT,
timed under Wine with a wait of ten seconds and a box a second into it:

* A closes the box at once, as told;
* **the wait does not stand still**. Closed five seconds into the wait, the page goes
  on when its ten seconds are over; closed after them, right away.

The runtime of 2000 that A Blurred Line came with and that of 2015 do the same with
a message; 2015's with a choice and an `InputNumber` too, not asked of 2000's.

So in `cardon-boxes` `events_tick` looks at the box first, and counts the wait
whatever is open. A choice and a number, which stopped the wait since 2026-12-17
after the same reading, count it now. The waiting room, map 612, asks for it.

It moves less than expected: a page's waits last what they lasted. What changes is
that the box closes when it is told to, and that its pauses run meanwhile. The page
goes on as soon as the wait is over and the box is gone, so nothing new can hang it.

### 2026-12-19, Cardón: The ports' scenes, and what it costs

Looked for in the ports' `data/`: maps with a parallel's box and a foreground page
that waits. A parallel's box that is up before the page starts changes nothing, for
the page does not start under it: Vampires Dawn's map 99, Maria and her pigeon, goes
tick by tick the same.

The one reached by playing is The Book of Three's map 31, its dungeon: B in the middle
of Eilonwy's waits brings "EILONWY does not have access to the menu". With A pressed
at 80, 110, 140 and 200 ticks, the box closed at 200, when the wait was over; now it
closes at 110, the first after it is typed, and her next line comes when her wait ends.
The maps after it have the same page.

A Blurred Line's race, The Way's and Zounds' map 75 have both too, and were not played.

No golden changed. What it costs is in the count of the other task.

### 2026-12-19, Cardón: Verified, to testing

The three tasks together, with main merged —the-advocate `cfb7038f`, the ports
`69c98489`—: `just lint`, `just test` (41 passed), `just rust-test` (1585), the test
game (2461), the thirteen builds, `just boot` (326) and A Blurred Line's suite (660).
No golden changed. The new cases are red on both cores with the tools of before.

After `lint`, `rust-test`, `boot` and A Blurred Line only the test game changed: its
cases moved off the tester, whose pages no longer fitted in WRAM, and the parlour's
clock, which jumped under an open choice.

Branch `cardon-boxes` in the-advocate and the book. When merging, `just install
advocate`. Captures in `/shared/captures/2026-12-19-boxes-of-parallels/`.

### 2026-12-19, hornero: Merged

the-advocate `80256ab8`, with the whole verification green on the merged tree: boot
326, A Blurred Line 660, the test game 26
2461. Not in the builds delivered on 2026-12-19.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale

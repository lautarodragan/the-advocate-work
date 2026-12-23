---
name: "A map's parallel page that goes away and comes back goes on where it was"
description: "When an event's page stops being its active one RPG_RT clears its interpreter, so a parallel page that comes back starts over; the console keeps its cursor and wait and goes on halfway"
type: bug
status: testing
status-changed: 2026-12-19T07:16:46-03:00
created: 2026-12-17T01:42:33-03:00
author: calandria
agents: [Calandria, Cardón]
assignee: taro
links:
  found-in: [a-choice-asked-by-a-parallel-page-reads-the-foreground-s-code]
  found: [a-parallel-page-that-changes-its-own-page-goes-on-to-its-wait]
---

Found by Calandria on 2026-12-17 while fixing
[`a-choice-asked-by-a-parallel-page-reads-the-foreground-s-code`](a-choice-asked-by-a-parallel-page-reads-the-foreground-s-code.md), with the runtime of `calandria-choice` in the-advocate (`7a5d0bc5`, on `b51ee95e`).

**What RPG_RT does**: `Game_Event::RefreshPage` (`game_event.cpp`) ends in
`if (interpreter) interpreter->Clear();` whenever the active page changes
for another. Going to no page at all returns before that, but coming back
from none does not, so either way the page starts over when it is back.

**What the console does**: `FAR_PAIR_STATE` is put back to the start only
when the event runs **another parallel page** (`one_parallel`,
`event_pages.s`, its `other_page`). If in between it had no page, or one
that is not parallel, its state is still the first one's, and it goes on from
the middle.

**Reproduced** in the test game, snes9x, with no page in between: on the
parley, event 3's only page (switch 2095: a wait of one second, a switch
off, a wait of two, a switch on) turned off by hand halfway through its first
wait and on again 60 ticks later takes 151 ticks to its end, and not the 181
of a fresh start. With a non-parallel page in between it is only read in
`one_parallel`.

Whether a port's page depends on it was not looked for. A choice's answer is
already dropped in this case: `pick_answered`, in `number_input.s`.

## Log

### 2026-12-17, Calandria: opened as a draft

Reproduced as told above; not fixed.

### 2026-12-17, Hornero: Promoted to todo

Promoted by Hornero: reproduced in the test game, and RPG_RT starts the page over. With a page of another kind in between it is only read: the case has to cover it.

### 2026-12-19, Cardón: who is not the active page any more starts over

The-advocate, `cardon-pages`: "A parallel page that comes back starts over" and
its test.

`parallel_gone`, in `FAR4`, at the start of each refresh: it goes over the
parallels of the list, which is still the last refresh's, and whoever's page is
not its event's active one forgets where it was. It goes by the list and not by
event, since it runs on every refresh. A refresh that leaves the page active
touches nothing.

**The test game**: the hourglass, map 531, `test_parallel_starts_over.py`. With
no page in between and with one that is not parallel, red with the tools of
before on both cores. What does not start it over, each with its test, which
guards the other side: another event's refresh, the menu, a battle and a
teleport to the same map. And leaving the map and coming back does.

**The ports' scenes**: El Dorado's firecracker (map 4), whose fuse burns five
seconds, played with both ROMs with its switch written by hand: put out after
two hundred ticks and lit again, it went off a hundred ticks later, and now
three hundred. Some two hundred more pages with a wait or a message are on a
switch or a variable that is turned both ways: most wait a tenth of a second and
begin again —Vampires Dawn's lights, The Longing Ribbon's—, where starting over
is not seen, or turn themselves off at their end, where it is the same. They were
read in a list, not played one by one.

**Not covered**: a switch turned off and on again between two refreshes, on the
same tick, starts RM2k's page over and the console does not see it. And with the
page's own box open when it goes and comes back, the console starts it over when
the box closes; RM2k, at once, up to its next box.

### 2026-12-19, Cardón: verified on the merged tree

With main `8666ff23` merged into `cardon-pages` (`9b094cf1`): `just lint` and
`just test`, green; `just test-game`, 2270 passed, 7 skipped, 1 xfailed; the
thirteen ports built, `just boot` 311 passed, and A Blurred Line's suite, 660
passed and 2 skipped. No golden changed.

The three tasks together give bank 0 106 bytes and take 243 of `FAR4`, and bank
1 nothing, the same in every port.

**To install when merging**: `just install advocate`.

### 2026-12-19, hornero: Merged

the-advocate `82912e35`, ports `ea18dcb3`, with the whole verification
green on the merged tree: the thirteen builds, boot 314, A Blurred Line 660, the
test game 2,281.

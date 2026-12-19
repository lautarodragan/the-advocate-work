---
name: "A map's parallel page that goes away and comes back goes on where it was"
description: "When an event's page stops being its active one RPG_RT clears its interpreter, so a parallel page that comes back starts over; the console keeps its cursor and wait and goes on halfway"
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

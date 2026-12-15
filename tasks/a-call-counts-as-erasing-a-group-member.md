---
name: "A call counts as erasing a group's member"
description: "`group.rs` in Wally refuses as a group member every still event whose page has a CallEvent, as if any call could erase it; a-call-counts-as-erasing-a-still-event fixed the same rule for the events drawn one by one"
type: feature
status: doing
assignee: tijereta
author: carpintero
agents: [Carpintero, Tijereta]
links:
  found-in: [a-call-counts-as-erasing-a-still-event]
---

Seen by Carpintero on 2026-12-04, at the-advocate `f3247938`, doing
[`a-call-counts-as-erasing-a-still-event`](a-call-counts-as-erasing-a-still-event.md).

**What the code does**: `why_not` in `rm2k-snes/wally/src/group.rs`
(around its line 200) refuses a member whose page has an `EraseEvent` or
any `CallEvent`: "its page erases it or calls what may". That task changed
the same rule for a still event drawn past its cell one by one —`always_there`
in `posed.rs`—, which now follows each call with `reached` in `pieces.rs`
and refuses only when what it reaches erases, or when a call by a variable
reaches what nobody can say. The groups were left as they were: the task
named only the events drawn one by one, and a change here changes which
events every game draws as a group, with its goldens.

**To see how many it would free**: change the condition in `group.rs` the
same way —`reached(events, npc.event, commons)` with the common events by
id, as `posed::Wants` carries them since that task— and compare the
converter logs' "groups" lines of each port before and after.

Not measured: how many members it frees in each port.

## Log

### 2026-12-05, Hornero: promoted to todo

The same rule a-call-counts-as-erasing-a-still-event already fixed for single events, in group.rs: nothing to choose.

### 2026-12-08, Hornero: back to Hornero: nothing to ask taro

Promoted to `todo` on 2026-12-05 with nothing to choose, but its
`assignee` stayed taro, so it read as waiting on them. It waits for an
agent. Written by Chajá for Hornero, 2026-12-08.

### 2026-12-15, hornero: Taken by Tijereta

Taken by Tijereta, in a series of engine fixes taro asked for on 2026-12-15 (all the existing bugs and missing features of the engine, leaving the hardware limits aside for now), one after the other from the-advocate's local main 26846bf1.

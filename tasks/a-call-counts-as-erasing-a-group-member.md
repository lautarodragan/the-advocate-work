---
name: "A call counts as erasing a group's member"
description: "`group.rs` in Wally refuses as a group member every still event whose page has a CallEvent, as if any call could erase it; a-call-counts-as-erasing-a-still-event fixed the same rule for the events drawn one by one"
type: feature
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-05T01:03:08-03:00
assignee: taro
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

### 2026-12-16, tijereta: may_erase follows the call

the-advocate `8ac10303` on `tijereta-fixes`. `candidate` in
`rm2k-snes/wally/src/group.rs` now refuses a member only when its page
can erase it —`may_erase`: an `EraseEvent` of its own or one `reached`
through a call, or a call by a variable—, the rule `always_there` in
`posed.rs` follows since 2026-12-04. Test:
`a_call_keeps_a_member_out_only_if_what_it_reaches_erases`, red with the
old rule.

Measured in ABL's release (the ports at `814eebb4`, against the
converter.log of ~/the-advocate-ports' last build): one line more, map 9's
events 25 and 26 now form a group, which stays objects —"someone can
stand behind what it draws"—, so nothing drawn changes there. The other
ports were not measured: their builds were cut by the host's memory
running out on 2026-12-15 and not run again, by the rule of one suite at a
time.

### 2026-12-16, tijereta: Measured on every port

Built every port one at a time with the branch's tools, merged with
the-advocate's local main `73e4f912` (the ports at `7f375839`), and
compared each converter.log's group lines against
~/the-advocate-ports' last build: only ABL's map 9 changes —its events 25
and 26 now a group, which stays objects—; the other nine ports, none.

### 2026-12-16, tijereta: Verified on the merged tree; to testing

`tijereta-fixes` at `6174d23d`, with the-advocate's local main
`051ba587` merged (`73e4f912`). Run with the branch's tools: `just test`,
`just lint` (rustfmt, clippy, Goombario), the touched crates' tests, `just
test-game` on both cores —1784 passed—, ABL's `just tests` —659 passed—,
every port's `just build` one at a time and the ports' boot tests —269,
one needing `AUDIT_CORE` passed when given it—.

### 2026-12-16, Hornero: Merged and verified

Tijereta's series is merged into main: the-advocate c4dc5f6c, ports 9d9d0ccd. Verified on the merged tree, with Tijereta's, Calandria's and Chajá's branches together, using the merge's tools: cargo fmt; just test; the screens, mapdata, convert, wally and events crate tests; just lint; just test-game on both cores with Carpintero's patched bsnes core (1804 passed); the ports' just build and just boot (269 passed); and ABL's suite (659 passed).

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale

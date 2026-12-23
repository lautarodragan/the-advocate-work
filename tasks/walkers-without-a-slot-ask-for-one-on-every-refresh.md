---
name: "Walkers without a slot ask for one on every refresh"
description: "In a town of villagers walking by a type, the ones left without a move route slot ask for one again on every page refresh, counting the free slots over the whole table and then looking for their own: 0.29 frames of Shannar's 1.28-frame refresh"
type: optimization
game: vampires-dawn
status: done
status-changed: 2026-12-06T23:32:00-03:00
created: 2026-12-06T18:19:14-03:00
assignee: taro
author: cardon
agents: [Cardón]
links:
  found-in: [vampires-dawn-klennar-and-asgars-schloss-lag]
  relates: [a-refresh-costs-frames-on-maps-of-many-pages]
---

Seen by Cardón on 2026-12-06, measuring
[`vampires-dawn-klennar-and-asgars-schloss-lag`](vampires-dawn-klennar-and-asgars-schloss-lag.md),
with the-advocate `ecc54b43` and the ports `bbfb62b3`, Vampires Dawn's
`release` with `decorative_events = false`, on Mesen2's core with a
sampling profiler.

**What was seen**: Shannar, map 15, has 47 villagers walking at random at
frequency 8. `walk_may_take` (`runtime/walk_by_type.s`) gives a slot to
one only while `WALK_RESERVE` others stay free, so 8 walk and the rest
stand. On every refresh `apply_pages` goes over the ones without a slot
again: `event_slot` looks for the event's slot over the table, and
`walk_may_take` counts the free ones over the whole table, to answer no
again.

| on a refresh of map 15 | calls | frames |
|---|---|---|
| `walk_may_take` | 21 | 0.15 |
| `event_slot` | 29 | 0.14 |
| the whole refresh | 1 | 1.28 |

**Estimated gain**: up to 0.29 frames a refresh on Shannar and on
Shannar danach (150), which has the same villagers. It matters where
refreshes are frequent —Regen's heavy state, until
[`a-common-event-s-variable-write-refreshes-pages-no-one-looks-at`](a-common-event-s-variable-write-refreshes-pages-no-one-looks-at.md)—;
on a calm Shannar a refresh is rare.

**Where it breaks**: a walker whose page changed has to ask again, and
one has to get a slot the frame another frees it, as today.

**To reproduce**: `refresh` set to 1 on every tick from the harness on
map 15.

## Log

- 2026-12-06, Hornero: promoted to `todo` when merging: measured, only cycles: nothing seen changes, and the task says where it breaks.

- 2026-12-06, Hornero: taken for Cardón, one of a chain of Vampires Dawn's lag cuts done one after the other, at taro's word (see `vampires-dawn-klennar-and-asgars-schloss-lag`).

### 2026-12-06, Cardón: the free slots are known without counting

the-advocate `310882ef`, branch `cardon-vd-cuts`. Slots are handed out
lowest first by `free_slot`, which raises `route_ev_cap`, and none goes
back to free until the next map —`reclaim_slot` gives one to another event,
it does not free it—, so the free ones are `ROUTE_EV_MAX - route_ev_cap`
and `walk_may_take` compares the cap instead of walking the table. Who gets
a slot and when is the same; "one has to get a slot the frame another frees
it" never happened within a map, since nothing frees one. `event_slot` is
still asked for each of them: it walks only up to the cap.

Measured with `just profile vampires-dawn`, a refresh asked on every tick
on 15 at (17,10): work 2.22 → 2.08 frames per tick, frames per tick 2.97 →
2.69 (`walk_may_take` was 0.15 frames a refresh, 21 calls). 27 bytes back
in bank 1, Vampires Dawn's tightest (89 → 116).

### 2026-12-06, Cardón: to testing

What ran, on the stack of the six cuts (the-advocate `17fe9bb1`, ports
`ead1047d`, with `.local-tools/bin` of that worktree on the PATH): `just
test`; `SOUNDFONT=…/FluidR3_GM.sf2 just test-game`, 1581 passed; `just
lint` with the same SoundFont, Goombario clean; ABL's `just tests`, 664
passed; the ports' `just build` —every game links— and `just boot`, 241
passed. No golden moved. For taro to play:
`/shared/builds/vampires-dawn-cuts/` (sha1 `ba11cb82`), from the branch.
To install when merging: `advocate` (the event compiler and the runtime).

The test game's and the ports' walkers (`test_walkers.py`) ran; no test fills the slots to the reserve.

### 2026-12-06, Hornero: done

Closed on taro's test: they played Vampires Dawn from main (the-advocate
`ed71788a`) on the FX Pak up to Asgar's castle, with and without rain, and
report it playable, with no lag that bothers and only the shadows as an
ugly visual bug. In Mesen2 Schauerwald's lag counter stayed at zero; the
thunder costs about one frame.

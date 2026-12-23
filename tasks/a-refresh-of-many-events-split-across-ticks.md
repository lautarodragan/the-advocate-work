---
name: "A refresh of many events split across ticks"
description: "taro's idea: on a map where a refresh still has too many events to look at after the per-switch table, look at them in batches, one batch per tick. Up to a tick late for some events, against RM2k's one refresh a frame: a divergence, small, to measure after the table"
type: improvement
status: todo
status-changed: 2026-12-06T20:48:47-03:00
created: 2026-12-06T18:33:12-03:00
author: taro
agents: [Hornero, Cardón]
links:
  relates: [a-refresh-costs-frames-on-maps-of-many-pages, a-common-event-s-variable-write-refreshes-pages-no-one-looks-at, vampires-dawn-klennar-and-asgars-schloss-lag]
---

taro, on 2026-12-06, in the chat, after the research of
[`vampires-dawn-klennar-and-asgars-schloss-lag`](vampires-dawn-klennar-and-asgars-schloss-lag.md):

> en el caso de las páginas que no podríamos ignorar incluso con todas
> esas optimizaciones: podríamos evaluarlas con menos frecuencia?
> dividirlas en tandas, si un mapa tiene más de X. si son dos tandas,
> entonces una iría en ticks pares y otra en impares. no creo que rompa
> nada ni se note a simple vista.

**Comes after** [`a-refresh-costs-frames-on-maps-of-many-pages`](a-refresh-costs-frames-on-maps-of-many-pages.md)
—the table from each switch and variable to the events whose pages look
at it, already decided—: with it a flip looks only at the events that
care, which is exact and diverges in nothing. What is left for batches is
a flip that many events look at (a time-of-day switch on a big town) and
the maps whose refresh still costs more than the tick has. Measure that
first, with the profiler
([`the-mesen2-profiler-could-sample-every-routine`](the-mesen2-profiler-could-sample-every-routine.md)).

**What RM2k does**: one refresh a frame, at the start of
`Game_Map::Update`, for every event, after anything asked for it
(`SetNeedRefresh`). So a page already changes one frame after the write;
in batches, the events of the second batch change one tick later still.

**Where it could show** (Hornero's reading, to check when doing it):

* two events meant to swap at once —one is erased as another appears—
  show one tick with both or neither, if they fall in different batches;
* an autostart or parallel page starts a tick later, and an event that
  reads, the same tick, a switch the other's new page was to set reads the
  old one;
* the hero touching or pressing on an event in the tick between.

Ways to keep those out: the events with an autostart or parallel page,
and those on screen, in the first batch; the rest in the next ones. A
split that is never needed —few events— costs nothing.

If done, it is a divergence of its own in the book.

## Log

- 2026-12-06, Hornero: opened in `todo` at taro's word, after the
  per-switch table.

- 2026-12-06, Hornero: taken for Cardón, one of a chain of Vampires Dawn's lag cuts done one after the other, at taro's word (see `vampires-dawn-klennar-and-asgars-schloss-lag`).

### 2026-12-06, Cardón: what a refresh costs after the cuts

With the cuts of branch `cardon-vd-cuts` of the-advocate (`17fe9bb1`),
measured with `just profile vampires-dawn`, Vampires Dawn as it ships, a
refresh asked on every tick against the same state without:

| map | refresh, frames | work per tick, calm | with a refresh every tick |
|---|---|---|---|
| 28, Asgars Schloss | 1.40 | 0.58 | 2.00, 2.32 frames per tick |
| 15, Shannar at (17,10) | 0.99 | 0.91 | 1.90, 2.13 frames per tick |

So a refresh still does not fit in a tick on either: the tick it happens
on costs a second frame. But no state measured refreshes on every tick any
more: Regen's heavy state, which did, asks for none since its variable
write stopped asking (`a-common-event-s-variable-write-refreshes-pages-no-one-looks-at`).
A refresh is now a switch or a variable a page looks at, once: a frame
lost once, not a map at half speed. Batches were not done, and this goes
back to `todo` as the task itself says: after
[`a-refresh-costs-frames-on-maps-of-many-pages`](a-refresh-costs-frames-on-maps-of-many-pages.md),
whose per-switch table takes most of a refresh's walk away exactly, and
measured again after it. Where a refresh's 1.40 frames go on 28 now:
`pick_pages` about 0.87 (`read_page_head` 0.40 for 145 pages,
`conditions_ok` 0.20), `read_page` 0.22.

### 2026-12-06, Cardón: back to todo

Back to `todo`, as said above: after the per-switch table. Nothing of it is in the branch.

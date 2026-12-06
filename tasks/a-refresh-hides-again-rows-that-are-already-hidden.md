---
name: "A refresh hides again rows that are already hidden"
description: "Every page refresh hides, one linear row search each, the events that have no page or were erased, even when nothing changed for them: about ten a refresh on Vampires Dawn's map 28, 0.34–0.37 frames of a refresh's 1.4"
type: optimization
game: vampires-dawn
status: doing
assignee: Cardón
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

**What was seen**: `apply_pages` (`runtime/event_pages.s`) calls
`page_unapplied` and `hide_npc` on every refresh for each event that was
erased (`FLAG_ERASED`) and for each one whose page follows a graphic and
has no page now (`$FFFD`, `hide16`), whether or not it was already hidden
by the refresh before. `hide_npc` finds the row with `event_npc`, a
linear search over the NPC table: 9.5 lines each on map 28. RM2k's
`Game_Event::RefreshPage` returns at once for an event whose page did
not change.

| map | calls a refresh | frames a refresh | of a refresh's |
|---|---|---|---|
| 28, Asgars Schloss | 9.6–10 | 0.34–0.37 | 1.34–1.40 |
| 15, Shannar | 2 | 0.10 | 1.28 |

**Estimated gain**: most of those frames, since `applied_page` already
says, per event, whether it had no page set up. Alone it does not take map
28 in Regen's heavy state below two frames per tick (2.17 frames of work).

**Where it breaks**: something other than a refresh may show the row
again —a route that dresses it, `npc_poses_forget` and `pages_again`—,
and a row that is not hidden again has to be one that nothing showed.

**To reproduce**: `refresh` set to 1 on every tick from the harness on
map 28, or switch 34 on and variable 5 at 0.

## Log

- 2026-12-06, Hornero: promoted to `todo` when merging: measured, only cycles: nothing seen changes, and the task says where it breaks.

- 2026-12-06, Hornero: taken for Cardón, one of a chain of Vampires Dawn's lag cuts done one after the other, at taro's word (see `vampires-dawn-klennar-and-asgars-schloss-lag`).

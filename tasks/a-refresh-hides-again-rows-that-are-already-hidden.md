---
name: "A refresh hides again rows that are already hidden"
description: "Every page refresh hides, one linear row search each, the events that have no page or were erased, even when nothing changed for them: about ten a refresh on Vampires Dawn's map 28, 0.34–0.37 frames of a refresh's 1.4"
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

### 2026-12-06, Cardón: hidden once, until something shows it

the-advocate `3b774ba8`, on branch `cardon-vd-cuts`, after the variable
write's cut. `applied_page` notes `APPLIED_HIDDEN` for an event the refresh
hid —erased, or with no page and a graphic that follows it—, and the next
refresh does not look for its row again (`page_hidden`, which replaces
`page_unapplied`). What shows the row in between says so: a new page goes
through `page_graphic`, a route's `change_graphic` calls `page_shown`, and
after `npc_poses_forget` (`pages_again`) the hidden rows are hidden again as
before. The erased event's slot is still taken from it on every refresh.
The block of `applied_page`'s routines moved from FAR3 to FAR4 with it:
Desert Nightmare's FAR3 had 15 bytes left, and did not link.

Measured with `just profile vampires-dawn`, a refresh asked on every tick,
Vampires Dawn as it ships (`decorative_events` on):

| | work per tick before | after | frames per tick |
|---|---|---|---|
| 28 | 2.39 | 2.11 | 2.99, both |
| 15 at (17,10) | 2.29 | 2.22 | 2.99 → 2.97 |

`hide_npc` on 28 was 0.29 frames a refresh, ten calls. No other state
measured refreshes after the variable write's cut.

### 2026-12-06, Cardón: to testing

What ran, on the stack of the six cuts (the-advocate `17fe9bb1`, ports
`ead1047d`, with `.local-tools/bin` of that worktree on the PATH): `just
test`; `SOUNDFONT=…/FluidR3_GM.sf2 just test-game`, 1581 passed; `just
lint` with the same SoundFont, Goombario clean; ABL's `just tests`, 664
passed; the ports' `just build` —every game links— and `just boot`, 241
passed. No golden moved. For taro to play:
`/shared/builds/vampires-dawn-cuts/` (sha1 `ba11cb82`), from the branch.
To install when merging: `advocate` (the event compiler and the runtime).

No test covers a route's `ChangeGraphic` showing an erased or page-less event's row and a refresh after it: that path is `page_shown`, read, not run.

### 2026-12-06, Hornero: done

Closed on taro's test: they played Vampires Dawn from main (the-advocate
`ed71788a`) on the FX Pak up to Asgar's castle, with and without rain, and
report it playable, with no lag that bothers and only the shadows as an
ugly visual bug. In Mesen2 Schauerwald's lag counter stayed at zero; the
thunder costs about one frame.

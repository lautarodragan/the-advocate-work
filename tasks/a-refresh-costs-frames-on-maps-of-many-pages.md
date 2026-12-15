---
name: "A refresh costs frames on maps of many pages"
description: "Choosing the active pages still walks every page of the map at ~1.85 lines each: a switch that flips on The Frozen World's maps 2 and 3 (~420 pages) costs ~3 frames"
type: refactor
status: doing
agents: [cardon, Calandria]
author: aguara
assignee: calandria
links:
  found-in: [frozen-world-the-battle-maps-lag]
  relates: [abl-lazer-teeth-s-rock-lags, a-common-event-s-variable-write-refreshes-pages-no-one-looks-at, a-refresh-hides-again-rows-that-are-already-hidden, walkers-without-a-slot-ask-for-one-on-every-refresh, a-refresh-of-many-events-split-across-ticks]
---

Seen by Aguará on 2026-10-17, measuring
[`frozen-world-the-battle-maps-lag`](frozen-world-the-battle-maps-lag.md),
with the-advocate `a15a9111`, in snes9x with a line profiler.

**What was seen**: since that task a refresh only happens when a switch or
a variable a page looks at really changes, and it only sets up the events
whose page changed; but every refresh still walks every page of the map to
choose the active ones. With a refresh forced on every frame:

    map                         pages   pick_pages   apply_pages   frames/tick
    The Frozen World map 3        413      766           73            4.00
    The Frozen World map 2        425      771          155            4.03
    The Frozen World map 1        165      318          145            3.00
    The Frozen World map 14        50      105           45            1.18

So each switch flip there freezes the picture ~3 frames: placing a plate on
map 2, or the switches a turn of the fight turns on map 1. What a page
costs is its conditions —`conditions_ok`, two `switch_on`, the item and
the variable read from the table each time— and the walk itself; and
nothing tells the refresh which events' pages look at what changed, so it
looks at all of them.

**To reproduce**: `refresh` set to 1 on every tick from the harness, on
those maps.

## Comments

### 2026-11-24, Cardón: a question for taro

Still so: the measures stand (3 frames a switch flip on The Frozen World's
maps 2 and 3, one frame on ABL's map 11, where it is one of the drafts
behind the Lazer Teeth's stones in ABL's Known issues). No way out is
written, and any has a cost: the converter emitting, per switch and
variable, which events' pages look at it, so a refresh walks only those
—ROM per map and a new table—; or cheaper conditions per page.

**To decide**: whether it is worth that table. **Recommendation**: yes, as
a todo whose first step is the design and its ROM measured with `just
space` on all games: a hitch on every switch flip is felt while playing.

### 2026-11-28, taro: a comment

> Your recommendation sounds good to me.

### 2026-11-28, Hornero: to todo

taro took the recommendation: to `todo`. Its first step is the design of the per-switch and per-variable table, with its ROM measured with `just space` on every game, before any code. Not started.

## Log

### 2026-11-17, Aguará: seen again

Seen again by Aguará on 2026-11-17, in
[`abl-lazer-teeth-s-rock-lags`](abl-lazer-teeth-s-rock-lags.md): on ABL's
map 11 (84 events) a refresh is ~155 lines, and with the frame already
~200 lines full there it loses one frame each time —a lamp's switch, the
PC's, and variable 4 at each round of the stones' engine—.

### 2026-12-06, Cardón: seen again, on Vampires Dawn

Measured in
[`vampires-dawn-klennar-and-asgars-schloss-lag`](vampires-dawn-klennar-and-asgars-schloss-lag.md),
the-advocate `ecc54b43`, on Mesen2 with a sampling profiler: a refresh
costs 1.34–1.40 frames on map 28 (328 events, 385 pages) and 1.28 on map
15 (104 events, 128 pages). `pick_pages` is 0.67 and 0.48 of it: its own
walk over every page 0.33 and 0.26, `read_page_head` 0.26 (89 calls) and
0.22 (78), `conditions_ok` 0.14 and 0.09. `apply_pages`' own walk over
every event is another 0.19–0.20. The rest of `apply_pages` went to two
drafts of their own,
[`a-refresh-hides-again-rows-that-are-already-hidden`](a-refresh-hides-again-rows-that-are-already-hidden.md)
and
[`walkers-without-a-slot-ask-for-one-on-every-refresh`](walkers-without-a-slot-ask-for-one-on-every-refresh.md),
and what asks for the refresh every frame there to
[`a-common-event-s-variable-write-refreshes-pages-no-one-looks-at`](a-common-event-s-variable-write-refreshes-pages-no-one-looks-at.md).

### 2026-12-15, Hornero: Queued

taro asked for every refactor and docs task needing no decision of theirs to be queued. Any choice this one had is already answered or is taro's direction already written.

### 2026-12-15, Hornero: Taken for Calandria

Taken for Calandria.

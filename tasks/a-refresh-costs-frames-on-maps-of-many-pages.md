---
name: "A refresh costs frames on maps of many pages"
description: "Choosing the active pages still walks every page of the map at ~1.85 lines each: a switch that flips on The Frozen World's maps 2 and 3 (~420 pages) costs ~3 frames"
type: refactor
status: todo
status-changed: 2026-12-15T06:55:17-03:00
created: 2026-10-17T04:16:44-03:00
agents: [cardon, Calandria]
author: aguara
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

### 2026-12-15, Calandria: a question for taro

The table is designed and measured (the log's last entry): it costs only
data-bank room, no game loses a bank, and Vampires Dawn, whose cartridge is
full, makes room by moving nine pieces (24 KB) more into the .msu it
already requires. With it, a switch flip on The Frozen World's maps 2 and 3
should go from ~3 frames to less than one. The runtime half is not written.

**To decide**: on which maps the table goes.

1. **Every map**: one path for all of them; the costs above.
2. **Maps of 100 pages or more**: at most a third of the room (Vampires
   Dawn ~12.8 KB, The Frozen World ~4.6 KB, ABL ~2 KB); a map without it
   keeps today's full walk on every refresh.
3. **None**: the table is not worth its room; the task is closed.

**Recommendation**: 1. The room is there in every game, the .msu is
Vampires Dawn's anyway, and a single path is what the suite already
covers; small maps gain little, but they lose nothing.

### 2026-12-16, taro: an answer: (1)

> (1)

### 2026-12-16, Hornero: (1), every map

The table goes on every map. It stays in `todo` with nobody on it; what is left is the runtime half and the converter's table, as the log's design has them. Not started.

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

### 2026-12-15, Calandria: the design, and what the table costs on every game

The first step taro asked for: the design, and the table's ROM measured
on every game before any runtime code. The converter half is written and
built on every port —branch `calandria-frame-costs-edit` of the-advocate,
`watch_bytes` in `rm2k-snes/mapdata/src/record.rs`, not merged: a table
nothing reads is ROM for nothing—.

**The table**, one per map, behind the twins in its `ev_pos` (the map's
record has no free pointer): the switches the refresh's pages look at,
ascending; the variable slots, ascending; for each one, the list of the
events whose pages name it; and for each of those events, its first page
and how many it has. Only the pages the refresh looks at count —events
whose +13 has bit 5, 6 or 7, those with a route, a graphic that follows
the page or an autostart/parallel—, the same set `pick_with_filter`
walks; the timer's slot is left out.

**What the runtime would do with it**:

1. `set_switch` and `var_settle` look the switch or slot up in the map's
   table (a binary search, ~10 steps at most) and mark its events dirty in
   a bitmap of `EV_MAX` bits (15 B of far RAM). One that no page the
   refresh looks at names asks for no refresh at all.
2. The refresh, when only those asked for it, re-picks only the dirty
   events, each from its first page for its count —the body of
   `pick_with_filter`, entered per event—, and `apply_pages` applies only
   those; the parallel list is rebuilt from `pick_by_ev`, which already has
   every event's page, without reading pages. The short pass inside a
   command, `pick_autostart`, the same.
3. Everything else keeps the full refresh: the party, items, the timer,
   an erase, entering the map, `npc_poses_forget`, a battle's skills —
   what sets `refresh` today without going through a switch or a
   variable—.

**What it would save**, counted from each game's `data/` (every event a
key names, so an upper bound): a switch flip on The Frozen World's map 2
re-picks at most 55 of its 425 pages (the median key, 24); map 3, 24 of
413; map 1, 29 of 165; Vampires Dawn's map 28, at most 36 of 385 (median
2); ABL's map 11, at most 8 of 103. With `pick_pages` at ~1.8 lines a
page, map 2's ~770 lines become ~100 at worst, and `apply_pages`' walk of
every event goes too: the ~3 frames a flip become less than one.

**What the table costs**, measured with each game's `just build` and
`just space` against the same tree without it (the-advocate `81c7bf02`,
ports `8cbbbdba`): it is all data, so no code bank and no RAM moves; what
goes is room in the data banks.

    game                 gaps lost    free banks   what else
    ABL                    14,464 B   0 -> 0       43,662 B of gaps left
    Book of Three           3,396 B   68
    Desert Nightmare        9,955 B   27
    Dooms2                  1,800 B   73
    El Dorado               2,580 B   93
    The Frozen World       11,289 B   49
    Sunset over Imdahl      3,281 B   35
    The Way                 2,760 B   65           1,490 B of gaps left
    Vampires Dawn             319 B   0 -> 0       9 pieces, 23,893 B, pushed
                                                   from the cartridge to the .msu
    Zounds                  6,021 B   50

No game loses a bank. Vampires Dawn, whose cartridge is full, makes room
by sending nine more pieces to the .msu, which it already requires.

**Where it breaks**: a switch that many events' pages name —a map's
"intro done"— dirties them all, and that refresh costs what it costs
today, plus the lookup. And the table only helps the refreshes a switch or
a variable asks for; the party's, an item's, the timer's and a map's
first stay whole.

Counted from `data/`, the table could be kept to the maps that need it:
for maps of 100 pages or more it would be, at most, ABL 2.0 KB, The
Frozen World 4.6 KB, Vampires Dawn 12.8 KB, Zounds 3.5 KB, The Way 1.9 KB,
Desert Nightmare 1.8 KB, and nothing in Dooms2 and Sunset; at 200 pages,
Vampires Dawn 2.9 KB. A map without it would keep today's whole walk.

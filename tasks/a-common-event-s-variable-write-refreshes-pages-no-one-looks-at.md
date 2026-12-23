---
name: "A common event's variable write refreshes pages no one looks at"
description: "Common events are compiled without a map, so every variable they write asks for the page refresh: Vampires Dawn's Regen writes variable 7, which no page of the game looks at, every frame, and Asgars Schloss runs at 2.91 frames per tick instead of 1.00"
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
  relates: [a-refresh-costs-frames-on-maps-of-many-pages, a-parallel-common-events-write-refreshes-pages-a-frame-late, a-refresh-of-many-events-split-across-ticks]
---

Seen by Cardón on 2026-12-06, measuring
[`vampires-dawn-klennar-and-asgars-schloss-lag`](vampires-dawn-klennar-and-asgars-schloss-lag.md),
with the-advocate `ecc54b43` and the ports `bbfb62b3`, Vampires Dawn's
`release` with `decorative_events = false`, on Mesen2's core with a
sampling profiler.

**What was seen**: common event 14, `Regen`, parallel on switch 34, with
variable 5 outside 1–4 runs to its end every frame and writes a random
10–30 to variable 7. No page condition of any of the game's maps looks at
variable 7, but the write carries `VAR_REFRESH`: `refresh` in
`rm2k-snes/events/src/compile.rs` answers yes for any variable when there
is no map, and common events are compiled without one. So the pages are
refreshed every frame —1.34–1.39 frames each on map 28, 1.28 on Shannar,
map 15—. easyrpg's `Game_Map::SetNeedRefreshForVarChange` asks the loaded
map's cache, which only holds the variables its pages look at, and does
not refresh for it.

| map, Regen's heavy state | frames per tick | with variable 7 not asking |
|---|---|---|
| 28, Asgars Schloss | 2.91 | **1.00** |
| 15, Shannar | 2.99 | 2.01 (Shannar's own cost) |
| 6, Klennar | 1.96 | 1.20 |
| 9, Klennar | 1.53 | 1.19 |

The second column is measured, on a throwaway build whose `refresh`
answers no for variable 7 when there is no map; it is the gain, not the
fix. Over the game's 440 maps the page conditions look at 293 distinct
variables, and 5, 6 and 7 are not among them.

**Where it breaks**: a variable some map's page does look at still has
to refresh from a common event —on that map—; a write after a common
event's `Teleport` lands on another map. Which variables are looked at is
per map, so a rule for the whole game refreshes on maps that do not look,
and one per map is a question the console asks at run time.

**To reproduce**: in `vampires-dawn/`, switch 34 on and variable 5 at 0,
then any map: `refresh` goes up every frame.

## Log

- 2026-12-06, Hornero: promoted to `todo` when merging: measured (map 28 in Regen's heavy state from 2.91 to 1.00 frames a tick), nothing seen changes, and it goes towards RM2k, which does not refresh for it. The first cut is the set of variables any map's page looks at, for the whole game: it over-refreshes on maps that do not look, never under; per map can come after, if measured to matter.

- 2026-12-06, Hornero: taken for Cardón, one of a chain of Vampires Dawn's lag cuts done one after the other, at taro's word (see `vampires-dawn-klennar-and-asgars-schloss-lag`).

### 2026-12-06, Cardón: the game's answer, when the map is not known

On branch `cardon-vd-cuts` of the-advocate, from `ecc54b43`. `Indices`
gains `watched`, the variables some page condition of **any** of the
game's maps looks at (`indices::watched`, over `every_map`), and `refresh`
in the compiler asks it when the write does not know its map —a common
event, or a page after a `Teleport`—: a variable some map looks at still
asks for the refresh, one no map looks at does not. The map's own answer
still comes first while the map is known. It over-refreshes on maps that do
not look, never under, as Hornero set. Two tests in `compile.rs`: the
game's answer after a jump, and the set itself. The tests' `Indices` keeps
`None`, "not known", which refreshes as before.

Measured with `just profile vampires-dawn` (ports `cardon-vd-cuts`), 300
ticks each, Vampires Dawn's `release` as it ships —`decorative_events` on,
unlike the research, which had it off—:

| state | before | after |
|---|---|---|
| 28, Regen's heavy state | 2.91 frames/tick, work 2.49 | **1.00**, work 0.87 |
| 15 at (17,10), Regen's heavy state | 2.97, work 2.28 | 1.99, work 1.10 (Shannar's own) |
| 6, Regen's heavy state | 1.96, work 1.38 | 1.20, work 0.80 |
| 9, Regen's heavy state | 1.23, work 0.97 | 1.19, work 0.77 |

The calm states, the strong rain and a refresh asked every tick give the
same numbers before and after, as they should: nothing there writes a
variable without its map.

### 2026-12-06, Cardón: to testing

What ran, on the stack of the six cuts (the-advocate `17fe9bb1`, ports
`ead1047d`, with `.local-tools/bin` of that worktree on the PATH): `just
test`; `SOUNDFONT=…/FluidR3_GM.sf2 just test-game`, 1581 passed; `just
lint` with the same SoundFont, Goombario clean; ABL's `just tests`, 664
passed; the ports' `just build` —every game links— and `just boot`, 241
passed. No golden moved. For taro to play:
`/shared/builds/vampires-dawn-cuts/` (sha1 `ba11cb82`), from the branch.
To install when merging: `advocate` (the event compiler and the runtime).

No test of the suites covers Regen's state itself: the two new tests in `compile.rs` look at the bit, and the profiler at the frames. Every game's bytecode changes where a common event writes a variable no map looks at.

### 2026-12-06, Hornero: done

Closed on taro's test: they played Vampires Dawn from main (the-advocate
`ed71788a`) on the FX Pak up to Asgar's castle, with and without rain, and
report it playable, with no lag that bothers and only the shadows as an
ugly visual bug. In Mesen2 Schauerwald's lag counter stayed at zero; the
thunder costs about one frame.

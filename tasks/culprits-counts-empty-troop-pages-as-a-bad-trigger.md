---
name: "Culprits counts empty troop pages as a bad trigger"
description: "A troop page with no condition and no command is counted under 'a trigger the ROM cannot look at', which says The Frozen World compiles 0 of 80 troop pages and The Book of Three leaves out 95 for a trigger; nothing is lost, an RM2k page without a condition never runs"
type: bug
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-10-14T20:30:28-03:00
author: calandria
assignee: taro
agents: [Carpintero]
---

Seen by Calandria on 2026-10-14, with the-advocate `14e200fc` and the ports
`f775b66`
([research](https://lautarodragan.github.io/the-advocate-docs/progress/book-of-three-and-frozen-world.html)).

**What is seen**: `just culprits` prints, for The Frozen World, "troops: 80
pages, 0 compile, 80 with a trigger the ROM cannot look at", and for The Book
of Three 95 of 746. All 175 are pages with **none** of the seven condition
flags set and **no command** other than the closing one: the default page
every troop carries. `trigger()` in `rm2k-snes/events/src/troops.rs` returns
`None` for "looks at nothing" (a page that, in RM2k, never runs:
`AreConditionsMet` is false at once), and `culprits.rs` counts that `None`
under the same name as the real refusals (a fatigue condition, a number out
of range).

Nothing is lost. The effect is on the report: it said, in the survey and in
the Frozen World's page of the book, that the game's troops "do not
compile", when the game has no troop script at all (its combat is on maps 1
and 2).

**How to see it**: in `data/db/troops.json` of either game, a page whose
`condition.flags` are all false and whose `event_commands` has no entry with
a code other than 0.

**Elsewhere**: El Dorado is reported with the same "0 of 80" and may be the
same; not checked.

## Defined

On 2026-10-16, by Carpintero.

Still open at the-advocate `f4709d0b` (`culprits.rs` counts every `None`
of `trigger()` under one name). The report is what the survey and the
book read to decide what to port next, so a wrong count misleads. **Done**:
`just culprits` counts the pages that look at nothing apart —or leaves
them out—, The Frozen World and The Book of Three stop reporting them as
refusals, the book's sentence about Frozen World's troops is fixed, and a
unit test in `culprits.rs` holds it. **First step**: tell `trigger()`'s
"looks at nothing" from its refusals —another variant or a flag— and
check El Dorado.

## Log

### 2026-12-15, hornero: Taken by Carpintero

Taken by Carpintero, in a series of engine fixes taro asked for on 2026-12-15 (all the existing bugs and missing features of the engine, leaving the hardware limits aside for now), one after the other from the-advocate's local main 26846bf1.

### 2026-12-15, carpintero: Fixed: a never_run total, apart from the refusals

the-advocate `carpintero-fixes` `591d23fb`, ports `494bae37` (`culprits.py`), book `e6d14d7`.

* `troops::never_runs(page)`: none of the ten condition flags set, 2003's included, as `AreConditionsMet` in easyrpg-player asks ("Pages without trigger are never run"). Such a page is not chased; `report` counts it under a new `never_run` total and leaves it out of `commands` and `pages`. A page on a 2003 condition alone is still a refusal: in a 2003 game it runs.
* Test in `rm2k-snes/events/tests/culprits.rs` over the small game's troop 1 (one empty page, one on the fatigue): red before (`bad_trigger` 2, no `never_run`), green after (1 and 1).
* Measured with `just culprits`: El Dorado and The Frozen World, troops "80 pages, 0 compile, 0 with a trigger the ROM cannot look at, 0 stop at the page as a whole, 80 never run". El Dorado is the same case: all 80 are default pages. The Book of Three was not built; its dump has 95 pages with no condition and no command, which is what the report counted under the bad trigger before.
* Book: El Dorado's and The Frozen World's pages say what the 0 of 80 is, and the progress page marks cause 13 fixed.

The other games' dumps, for whoever reads a report: Vampires Dawn 336 of 362 troop pages are such pages, Desert Nightmare 100 of 100, Dooms 2 78 of 82, Zounds 28 of 105, The Way 12 of 60, Sunset 1 of 1.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale

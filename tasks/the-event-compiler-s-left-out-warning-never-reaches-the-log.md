---
name: "The event compiler's left-out warning never reaches the log"
description: "rm2k-snes-events writes \"map N: WARNING, event E is left out\" on standard error; since A2 of the stages' task it reaches converter.log, but only when the compiler runs: an answer from the cache brings no warning, and each event is told three times, after everything else"
type: bug
game: advocate
status: done
status-changed: 2026-12-04T20:46:30-03:00
created: 2026-11-24T01:28:23-03:00
assignee: taro
author: calandria
agents: [cardon, aguara]
links:
  found-in: [the-stages-speak-json-nobody-types]
  relates: [variables-are-capped-at-256-slots]
---

Seen by Calandria on 2026-11-24, reading the-advocate `0d9f187c` for the
design of
[`the-stages-speak-json-nobody-types`](the-stages-speak-json-nobody-types.md).

**What**: `rm2k-snes/events/src/pages.rs` 482 (`cab6995d`, 2026-10-19)
prints `  map {id}: WARNING, event {e} is left out: {why}` with `eprintln!`
when an event is left out whole and `left_out_why` says to warn. The
other "map N: WARNING" lines are the converter's own `println!`s, which is
where the drafts for left-out events grep (`grep "map 83: WARNING"
build/release/converter.log`). The loss itself is recorded: it also goes to
`degradations.json` as `event-left-out`.

Until step A2 of the stages' task the converter ran the compiler as a process through
`stage::run_uncached`, which reads its stderr only when it fails: on
success the line went nowhere.

Since A2 —the-advocate `cardon-a2`— the compiler is
a function in the converter's process, and the `eprintln!` lands on the
converter's stderr, which `rm2k-snes-cartridges` appends to
`converter.log`. Measured at ports `4c23c9e`, `NO_CACHE=1 just cartridges
--force` in the nine games, against the tools before the step:

* **Vampires Dawn: 672 new lines** at the end of `converter.log`, **224
  events in 89 maps, each one three times** —the compiler walks each map's
  pages once in `scan` and twice in `compile`—, all "a page's condition
  names variable N, which has no slot in far RAM" (the loss of
  [`variables-are-capped-at-256-slots`](variables-are-capped-at-256-slots.md),
  known and in its port's page);
* the other eight games: none.

**What is still wrong**:

* **an answer from the cache brings no warning**: the stage's answer is
  `events.json` alone, and the line is printed only while the compiler
  runs. So whether `converter.log` names the left-out events depends on
  whether that build found the compiler's answer in the cache, which is
  the usual case for a second cartridge of the same request or a build
  after one with the same converter;
* **they come after everything else** —stderr is appended after stdout—,
  not next to the map's other warnings;
* **each event three times**.

To see it: build Vampires Dawn twice with the same tools, the first with
`NO_CACHE=1`, and compare `grep -c 'WARNING, event' build/release/converter.log`
after each: 672, then 0.

## Log

### 2026-11-24, Cardón: to todo

Still so at the-advocate `8b069fc2`: the `eprintln!` at
`rm2k-snes/events/src/pages.rs` 483. The fix is not in doubt —the warning
travels in the compiler's answer, so the cache keeps it, and the converter
prints it once beside the map's other warnings— and changes no ROM.

### 2026-12-04, Hornero: queued

For Aguará, after `the-maps-pictures-are-converted-one-after-another` is merged: the same converter and stages. At taro's request.

### 2026-12-04, Hornero: taken for Aguará

What it waited for, Aguará's maps prepared in parallel, is merged.

### 2026-12-04, Aguará: the warning travels in the answer

On the-advocate branch `aguara-stages`, `75ad7b4c`.

`map_pages` no longer prints. The compilation's answer carries, per map,
`CompiledMap::left_out`: `(event, why)` of each event left out whole that
the log warns about —`pages::warned_left_out`, over the same
`left_out_why`—, skipped when empty, so only Vampires Dawn's answers gain
anything. The converter says each one, `  map N: WARNING, event E is
left out: why` —the same text—, in the map's section, beside the route
graphics dropped and the teleports out of the ROM. So it comes from
whichever answer the converter got, the cache's too, and once. The scan
walks the pages too, but says nothing now.

`rm2k_project::log`'s doc says it as a rule: a stage whose answer the
cache keeps does not write into the log. The music stage, the one other
that writes there, is called uncached.

#### The test

`an_event_left_out_with_a_warning_says_so_in_the_answer`, in the events'
`tests/small_game.rs`: the small game's `EV0008` asks for the timer and a
variable, which is left out without a warning, so its map's `left_out` is
empty; copied with that page asking for variable 9999 past three hundred
more the request names, it is `[(8, "a page's condition names variable
9999, which has no slot in far RAM")]`. Shown red with the field always
empty: `left: []`.

#### What changed in `converter.log`

Only Vampires Dawn's, the one game with such events. Built with the
cache, after the baseline built with it too:

| | before (`28645254`) | after |
|---|---:|---:|
| `WARNING, event` lines | 693, at the end | 231, each in its map's section |
| distinct | 231 | 231, the same set |
| lines in the log | 9151 | 8689 |

All 231 are "a page's condition names variable N, which has no slot in
far RAM", the loss of
[`variables-are-capped-at-256-slots`](variables-are-capped-at-256-slots.md).
The 693 of the baseline are its compiler's answers having been made in
that build; with them from the cache it said none. After merging main,
with the merged tools: the cold `just build` says the 231, and `just build
--force` right after, every stage's answer from the cache —the compiler's
two included—, says the same 231.

#### The ROMs, byte for byte

The three tasks' commits were measured together, against a baseline built
in the same ports worktree with `just install-local` at `28645254`, all
with the shared cache —the new binary makes every stage answer anew—:
the eight games' `release` (`just build` at the ports' root), ABL's
`release` and the test game's ten cartridges (`test-game/justfile build`):
every `.sfc` and `.msu`, 38 files, identical. `abl.sfc`, sha256
`3c0b2e76f151624c106d63e2b13f0a67fa6459e908569258708afc5b9ee230fd`, the
same as main's.

#### What was run

With my `advocate` (`just install-local .local-tools advocate`), on the
branch merged with main at `0d34127f` (`7b2963f9`): `just test` (31
passed), `just lint-rust`, `SOUNDFONT=…/FluidR3_GM.sf2 just test-game`
(1559 passed, 52 skipped, 1 xfailed), ABL's `just tests` (664 passed, 2
skipped), the ports' `just build` and `just boot` (232 passed). No golden
moved. `abl.sfc` there still
`3c0b2e76f151624c106d63e2b13f0a67fa6459e908569258708afc5b9ee230fd`.
Merged again with main at `211c8f42` (`20b7208b`, Calandria's timer and
Carpintero's incbin, no conflict, none of these files): `just lint-rust`,
`just crate-test events` and `just test` there, not the suites.

To install when merging: `just install advocate`.
